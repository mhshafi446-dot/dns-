# Architecture

## Goal

Provide adult-domain filtering for ordinary web browsing across devices connected to one home LAN. The selected first-version resolver candidate is **AdGuard Home**. Its built-in Parental Control feature is intended to perform the adult-domain filtering; the repository does not maintain an unreviewed explicit-domain inventory.

GitHub is used for source control, review, validation, and release notes. **GitHub Pages and GitHub Actions are not DNS servers.** The resolver must run on a supported, always-on device reachable by the home network.

## Intended request path

```text
Phone / laptop / tablet / smart device
                 |
                 | DNS lookup for a website domain
                 v
        Home router DHCP / IPv6 DNS
                 |
                 v
     AdGuard Home on an always-on LAN host
                 |
                 +--> built-in Parental Control check
                 |       |
                 |       +--> blocked: filtered DNS response
                 |       |
                 |       +--> allowed: continue resolution
                 |
                 v
          Configured upstream DNS
                 |
                 v
        DNS answer returned to client
```

The diagram is the intended design, not a deployed network. Adult-content filtering is a domain-level decision at DNS time; it does not inspect web page contents or search terms.

## Why AdGuard Home

AdGuard Home is an open-source, self-hosted DNS server with network-wide filtering. Its documentation describes Parental Control as a feature that checks DNS requests for adult-site domains. The FAQ says to enable Parental Control under **Settings → General settings**.

References:
- [AdGuard Home source repository](https://github.com/AdguardTeam/AdGuardHome)
- [AdGuard Home FAQ](https://adguard-dns.io/kb/adguard-home/faq/)

## Whole-home coverage requirements

1. Run AdGuard Home on a supported, always-on LAN host.
2. Give that host a stable LAN address (preferably a router DHCP reservation).
3. Restrict its DNS listener and administration interface to the private LAN.
4. Enable domain filtering and Parental Control in AdGuard Home.
5. Configure the router's DHCP service to advertise the resolver as DNS for IPv4 clients, only after the test stage passes.
6. Check IPv6 router advertisements / DHCPv6 DNS separately. IPv6 clients must not silently use a different unfiltered resolver.
7. Check guest Wi-Fi and any separate LANs individually.
8. Test ordinary allowed domains and known test cases for parental filtering on more than one device.

A public secondary DNS address can allow clients to resolve domains without using the filter. Do not add an unfiltered fallback if the objective is consistent filtering. Instead, plan service availability and recovery for the resolver itself.

## Hardware and placement

The router is recorded as a DBC GS3101 XPON ONU (HW V2.0, SW V2.7.3), but third-party firmware/package support is not proven. Do not install AdGuard Home directly on this router unless exact board and firmware compatibility is documented.

A separate low-power device may be a better always-on host. The development desktop is not selected as the DNS host because it may be turned off or disconnected. The final host is undecided.

## Filtering scope and limitations

- The filter receives domain lookups, not the full URL, page text, or browser search phrase.
- A domain-level block may affect all pages and services on that domain.
- Category filters can have false positives and false negatives.
- Some apps use independent encrypted DNS, VPNs, cached results, or other network paths; those may not use the home resolver.
- Both IPv4 and IPv6 DNS must be checked for each network.
- DNS filtering does not inspect dark-web or hidden-service traffic. This project does not configure or provide access to those services.

## Stages

### Stage 1 — policy and repository
- Adult-content category selected and declared in `config/policy.json`.
- AdGuard Home selected as the resolver candidate.
- CI validates the policy and shell scripts.

### Stage 2 — host and router feasibility
- Confirm whether the router itself supports the resolver, or choose separate supported always-on hardware.
- Confirm stable addressing, memory/storage, supported OS, IPv4 DHCP DNS, IPv6 DNS behavior, and recovery method.

### Stage 3 — isolated resolver test
- Install AdGuard Home only on a supported test host.
- Enable Parental Control in its General settings.
- Test allowed domains, adult-category test cases provided by the filter, false positives, and resolver availability.
- Keep the household router's existing DNS/DHCP settings unchanged during this stage.

### Stage 4 — controlled whole-home rollout
- Back up current router settings.
- Configure IPv4 DHCP DNS and IPv6 DNS only after a successful isolated test.
- Verify each client receives and uses the intended resolver.
- Keep a documented rollback path and restore the original settings if name resolution fails.

## Non-goals

- This repository does not provide a public recursive DNS service.
- It does not tunnel or proxy internet traffic.
- It does not configure access to dark-web or hidden services.
- It does not guarantee that all applications use the configured resolver.
- It does not install firmware or change router configuration automatically.
