# Private Home DNS — Router-First Project

**Status: Stage 1 / hardware qualification. Not yet deployed.**

This project is intended to provide private DNS filtering for devices on one home LAN. The DNS service must run on supported network hardware, preferably the router. The desktop is for development and repository administration only; it is not a DNS host.

> **Important:** Do not flash firmware, install packages, change DHCP/DNS settings, or change firewall rules based on this starter project. The target device is a DBC GS3101 XPON ONU, HW V2.0, SW V2.7.3. A similarly named ChinaMobile GS3101 appears in OpenWrt source, but equivalence with this DBC board has not been established.

## Current known environment

| Item | Observed value |
|---|---|
| Router brand shown | DBC |
| Router model | GS3101 XPON ONU |
| Hardware / software | V2.0 / V2.7.3 |
| LAN gateway | `192.168.1.1` |
| Router web UI | HTTP at `http://192.168.1.1` |
| PC Ethernet | `192.168.1.4` on `enp2s0` |
| PC Wi-Fi | `192.168.1.3` on `wlp0s20u3` |
| IPv4 subnet | `192.168.1.0/24` |
| IPv6 | Default route observed; router link-local gateway `fe80::1` |
| PC role | Development/admin only; never the DNS host |

## Goals

- Category-based DNS filtering, an allowlist, and a custom blocklist.
- Reviewed and maintained sources, selected only after checking provenance, license, updates, and false-positive risk.
- Private administration and minimal query logging.
- DHCP/IPv6 DNS integration where the router supports it.
- Stronger DNS-bypass resistance with documented limitations.
- GitHub for source control, CI validation, source checks, and versioned releases. GitHub is **not** the DNS server.

## Stage 1 contents

- `docs/ROUTER-FEASIBILITY.md`: known facts and unresolved hardware questions.
- `docs/ARCHITECTURE.md`: target design and decision gates.
- `docs/SECURITY.md`: privacy boundaries and bypass limitations.
- `config/policy.json`: category policy template; no raw domain inventory is bundled.
- `scripts/validate.sh`: validates JSON and shell syntax without system changes.
- `scripts/router-readonly.sh`: optional read-only local gateway check.
- `scripts/test-dns.sh`: standard DNS tests once a resolver exists.
- `.github/workflows/validate.yml`: project-file validation.

## Validate the starter project

```sh
chmod +x scripts/*.sh
./scripts/validate.sh
```

Optional read-only local network check:

```sh
./scripts/router-readonly.sh
```

## Deliberately not included yet

There is no deployable router image, firmware flash command, DHCP/firewall change, or selected blocklist source yet. Those depend on confirming the exact DBC board, firmware, CPU architecture, memory/storage, package availability, and router LAN/DHCP/IPv6 controls. An install script before those checks would be unsafe and misleading.

## Next milestone

Complete the read-only router feasibility checks and inspect the router's **Manage**, **WAN**, and **Security** pages. Once a supported install path is proven, Stage 2 can add the actual router package and deployment configuration.
