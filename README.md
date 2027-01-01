# Private Home DNS — Router-First Project

**Status: First-version policy selected; deployment is not yet configured.** The intended first filter is adult-domain filtering for ordinary web browsing across devices on the home LAN.

This project is intended to provide private DNS filtering for devices connected to one home router. The proposed resolver is **AdGuard Home**, a self-hosted DNS filtering service. It must run on a supported, always-on device reachable from the home LAN. GitHub stores and validates the project; **GitHub is not the DNS server**.

## First-version policy

- Adult-content domain filtering: enabled in the project policy using AdGuard Home's built-in Parental Control feature.
- Other categories (advertising, tracking, malware, and phishing): disabled for the first version.
- Custom allowlist and blocklist: available, but initially empty.
- Query logging: disabled in the project policy by default.
- No raw adult-domain inventory is bundled in this repository.

The policy file describes the intended configuration. It does **not** switch on filtering in a running resolver yet. After AdGuard Home is installed on a supported host, enable **Settings → General settings → Parental control** and verify that filtering is active. See the [AdGuard Home FAQ](https://adguard-dns.io/kb/adguard-home/faq/) and the [AdGuard Home project](https://github.com/AdguardTeam/AdGuardHome).

## Whole-home design

For every device on the home network to use the filter, the router must advertise the resolver's LAN address as DNS for IPv4 clients, and IPv6 DNS must be checked separately. The resolver needs a stable LAN address and must stay powered on. Router DHCP/DNS settings will not be changed until the exact router capabilities, backups, and rollback path are confirmed.

The current router is recorded as a DBC GS3101 XPON ONU (HW V2.0, SW V2.7.3). Compatibility with OpenWrt or third-party packages is **not established**. See [router feasibility](docs/ROUTER-FEASIBILITY.md) and the [whole-home rollout plan](docs/HOME-LAN-ROLLOUT.md).

## Important scope and limitations

This project filters ordinary DNS lookups for website domains. It does not inspect page contents, browser search text, or full URLs, and it cannot guarantee that every application uses the configured DNS resolver. Devices or software with independent encrypted name resolution, VPNs, or other network paths may not be covered. IPv4 and IPv6 behavior must both be verified.

You mentioned needing dark-web access for computer-science study. This repository does not configure, enable, or guide access to dark-web or hidden services. Such traffic is outside the scope of ordinary DNS-based website filtering; the project makes no claim to inspect or filter it.

DNS filtering also cannot distinguish every page on a shared domain. A block may affect a whole domain, and some adult sites may not be identified by a category filter. Treat the filter as a useful domain-level safeguard, not a guarantee.

## Repository layout

- `docs/ROUTER-FEASIBILITY.md`: hardware evidence checklist and decision gates.
- `docs/ARCHITECTURE.md`: resolver design and staged implementation plan.
- `docs/HOME-LAN-ROLLOUT.md`: design for routing home devices through one DNS resolver.
- `docs/SECURITY.md`: privacy boundaries and filtering limitations.
- `config/policy.json`: first-version policy; adult-content filtering selected, but not deployed.
- `scripts/validate.sh`: validates the policy JSON and shell syntax without system changes.
- `scripts/router-readonly.sh`: read-only inspection of the development computer's local routes and interfaces.
- `scripts/test-dns.sh`: manual DNS smoke test for a resolver that already exists.
- `.github/workflows/validate.yml`: GitHub Actions validation on pushes and pull requests.

## Validate the project

Requires Bash and Python 3:

```sh
bash scripts/validate.sh
```

Optional read-only local network inspection on Linux:

```sh
bash scripts/router-readonly.sh
```

After a resolver has been deployed on a supported test host, a manual DNS query can be made with `dig`:

```sh
bash scripts/test-dns.sh <DNS_SERVER_IP> example.com
```

The test script sends a DNS query to the address supplied by the operator. It does not install or configure a resolver.

## Deployment status

- AdGuard Home is the selected candidate, not yet installed.
- Adult-content filtering is selected in the policy, not yet active on the network.
- The router has not been reconfigured.
- No firmware, DHCP, IPv6, firewall, or device settings are changed by repository scripts.
- No resolver address or hardware target has been assumed.

## Next milestone

Choose a supported always-on host, test AdGuard Home on that host without changing the household's router, verify the parental-control filter, and only then prepare the router DHCP/IPv6 rollout with a rollback plan.
