# Private Home DNS — Router-First Project

**Status: Stage 1 foundation committed; router feasibility not yet verified. No DNS service is deployed.**

This project is intended to provide private DNS filtering for devices on one home LAN. The preferred target is the router, but only if the exact hardware and firmware are proven to support a safe, documented installation path. A separate always-on low-power LAN device is the fallback. The development desktop is for development and administration only; it is not the DNS host.

## Important safety boundary

The target has been identified as a DBC GS3101 XPON ONU, but compatibility with OpenWrt or any third-party resolver has **not** been established. Similar model names are not proof of board or firmware equivalence.

Do not flash firmware, install packages, change DHCP/DNS settings, or change firewall rules based on this repository. First complete the read-only checks in [Router feasibility](docs/ROUTER-FEASIBILITY.md), confirm an official recovery route, and document the exact hardware and firmware.

## Goals

- Category-based DNS filtering with a reviewed allowlist and blocklist.
- Sources checked for provenance, license, update history, and false-positive risk.
- Private administration and minimal query logging.
- DHCP and IPv6 DNS integration where the chosen platform supports it.
- Documented DNS-bypass limitations and a tested rollback plan.
- GitHub source control, CI validation, and versioned releases. **GitHub is not the DNS server.**

## Repository layout

- `docs/ROUTER-FEASIBILITY.md`: hardware evidence checklist and decision gates.
- `docs/ARCHITECTURE.md`: target request path and staged implementation plan.
- `docs/SECURITY.md`: privacy boundaries and DNS-bypass limitations.
- `config/policy.json`: empty category-policy template; no domain feeds are enabled.
- `scripts/validate.sh`: validates the policy JSON and shell syntax without system changes.
- `scripts/router-readonly.sh`: optional read-only inspection of the development computer's local routes and interfaces.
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

After a DNS resolver has been installed on a supported test host, a manual query can be made with `dig`:

```sh
bash scripts/test-dns.sh <DNS_SERVER_IP> example.com
```

The test script sends a DNS query to the address supplied by the operator. It does not install or configure a resolver.

## Current limitations

- No DNS resolver has been selected or deployed.
- No router firmware image or install script is included.
- The policy source lists are empty by design.
- No DHCP, IPv6, firewall, or router settings are changed by the repository scripts.
- DNS filtering cannot guarantee that every application or device uses the configured resolver.

## Next milestone

Complete the read-only router feasibility checks and identify a supported runtime. Only then select a resolver, test it on an isolated LAN, and prepare a documented deployment and rollback procedure.
