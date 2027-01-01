# Whole-home LAN rollout plan

**Status: design only. Do not change router settings until the host and recovery path are confirmed.**

## Goal

Make devices connected to the home router use one local DNS filtering service for ordinary website lookups. The selected resolver candidate is AdGuard Home, running on a supported, always-on LAN host.

## Required topology

```text
Home phones / computers / TVs / tablets
                  |
        Wi-Fi or Ethernet LAN
                  |
              Home router
          DHCP / IPv4 DNS / IPv6 DNS
                  |
                  v
       AdGuard Home LAN address
         (always-on DNS host)
                  |
          built-in adult-domain
             filter check
                  |
             upstream DNS
                  |
               Internet
```

## Before installation

- Confirm the host can run a currently supported AdGuard Home build.
- Confirm the host will remain powered on and connected to the router.
- Plan a stable LAN address for the host (a DHCP reservation is usually preferable).
- Keep the router's existing DNS configuration unchanged while testing.
- Keep the DNS listener and management dashboard private to the LAN.
- Do not expose DNS port 53 or the management interface to the public internet.

The DBC GS3101 XPON ONU is not yet verified as a suitable host. A separate low-power device may be needed. The desktop used for development is not assumed to be always on.

## Configure the resolver during the isolated test

After AdGuard Home is installed on a supported test host:

1. Open its local administration interface from the home LAN.
2. In **Settings → General settings**, enable **Block domains using filters and hosts files** and **Parental control**.
3. Keep query logging disabled or minimise retention.
4. Check that the resolver listens on the intended LAN interface.
5. Test DNS on one client by temporarily setting only that test client to use the resolver.
6. Verify allowed domains resolve and that the built-in parental filter blocks its own documented test cases.
7. Check false positives and make exceptions only for verified legitimate domains.

The repository's `config/policy.json` is the desired project policy, not an automatic AdGuard Home configuration import.

## Router-wide rollout requirements

Only after the isolated test passes and a backup/rollback path exists:

1. Record the router's current WAN, LAN, DHCP, and DNS settings.
2. Reserve the DNS host's LAN address so it does not change unexpectedly.
3. Configure the router's IPv4 DHCP DNS advertisement to give clients the local AdGuard Home address.
4. Review IPv6 separately. If the router advertises IPv6 DNS through router advertisements or DHCPv6, that DNS path must also point to the filtering resolver or be deliberately disabled using documented router controls.
5. Check guest Wi-Fi and any additional LANs; each network may have separate DHCP and DNS settings.
6. Renew client network leases and confirm several devices are actually querying the local resolver.
7. Keep an unambiguous rollback procedure that restores the original DNS/DHCP values.

Do not add a public, unfiltered secondary DNS server if consistent filtering is required: clients may use it instead of the local resolver. Plan for the local resolver to be reliably available.

## Acceptance checklist

- [ ] Resolver host is supported and always on.
- [ ] Resolver has a stable LAN address.
- [ ] Adult-content Parental Control is enabled in AdGuard Home.
- [ ] One test device uses the resolver successfully.
- [ ] Ordinary allowed domains resolve correctly.
- [ ] Adult-category test cases are blocked by the built-in filter.
- [ ] No unacceptable false positives are present.
- [ ] IPv4 DHCP DNS coverage is confirmed.
- [ ] IPv6 DNS behavior is confirmed.
- [ ] Guest Wi-Fi and other LAN segments are reviewed.
- [ ] Rollback is documented and tested.
- [ ] No public DNS listener or public admin dashboard is exposed.

## Limits

DNS filtering applies to domain lookups. It does not inspect pages, search terms, or full URLs, and it cannot guarantee that every application uses the configured resolver. Some software uses other name-resolution or network paths. This project does not configure access to dark-web or hidden services.

## References

- [AdGuard Home project](https://github.com/AdguardTeam/AdGuardHome)
- [AdGuard Home FAQ](https://adguard-dns.io/kb/adguard-home/faq/)
