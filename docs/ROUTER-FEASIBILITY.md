# Router feasibility checklist

**Status: Not verified. No installation or configuration changes are authorised by this project.**

## Target device recorded so far

- Brand shown in the router interface: DBC
- Model: GS3101 XPON ONU
- Hardware revision: V2.0
- Firmware shown: V2.7.3

A similar GS3101 name in another vendor's OpenWrt sources does **not** prove that this exact DBC board is compatible. Do not assume that it can run OpenWrt, install third-party packages, or execute AdGuard Home.

## Evidence needed before choosing an installation method

Collect information from the router's read-only status pages or official documentation:

1. Exact manufacturer and board identifier (not just the retail model).
2. SoC/chipset and CPU architecture.
3. RAM and available persistent storage.
4. Firmware build identifier and official firmware download/support page.
5. Whether the firmware provides a supported package manager or documented extension mechanism.
6. Whether LAN DHCP settings permit a custom DNS address.
7. How IPv6 DNS is advertised to clients (for example, router advertisements/RDNSS or DHCPv6).
8. Whether the router exposes a supported way to configure upstream DNS and local DNS forwarding.
9. Whether the router has a documented way to reserve a stable LAN address for a separate DNS host.

Do not run shell commands on the router unless its vendor explicitly documents a supported administrative shell and the command is read-only.

## Decision gates

- **Gate A — identity:** exact board and firmware are independently confirmed.
- **Gate B — runtime:** CPU architecture, RAM, and storage meet the chosen resolver's requirements.
- **Gate C — supported installation:** the vendor or firmware project documents a safe installation path for this exact device.
- **Gate D — whole-home integration:** DHCP IPv4 DNS, IPv6 DNS advertisements, guest networks, and rollback are understood.
- **Gate E — recovery:** an official recovery procedure and correct stock firmware are available.

A gate that cannot be evidenced remains blocked. Do not flash generic firmware, unlock hidden menus, install packages, or change DHCP/firewall settings to test a guess.

## Read-only local inspection

On the development computer, run:

```sh
bash scripts/router-readonly.sh
```

This inspects the computer's local network routes and interfaces. It does not log in to, scan, or modify the router. Review the output before sharing it publicly because it may contain local network details.

## If the router is unsuitable

The fallback is a separate, low-power LAN device with a supported operating system that can remain powered on. The DNS host needs a stable LAN address and should be connected reliably to the router. The development desktop is for administration only; it is not the intended always-on DNS host.

Do not select hardware until runtime requirements, power use, uptime, and network connectivity are considered.
