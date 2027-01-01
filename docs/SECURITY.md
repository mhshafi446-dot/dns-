# Security and privacy notes

## Keep administration private

- Expose the resolver's DNS listener only to the home LAN.
- Do not forward DNS port 53 from the public internet to the resolver.
- Do not expose the administration dashboard to the internet.
- Use a unique administrator password and keep software updated.
- Never commit passwords, API keys, router credentials, private keys, or exported configuration containing secrets.

## Minimise data collection

- Query logging is disabled in the starter policy.
- Do not publish raw DNS query logs, client identifiers, public WAN addresses, or router backups.
- If temporary diagnostics are required, collect the minimum data, redact it, and delete it when troubleshooting is complete.

## Understand bypass limitations

DNS filtering is not a complete content-control or network-security system. A device may use:
- a manually configured DNS server;
- DNS-over-HTTPS (DoH) or DNS-over-TLS (DoT);
- an application or VPN with its own name-resolution path;
- cached answers or a hosts file;
- IPv6 DNS settings that differ from IPv4.

Router-level enforcement can vary by firmware and can disrupt legitimate services if configured incorrectly. Do not attempt to block encrypted DNS or alter firewall rules until the router's supported controls and the impact on household devices are understood.

## Safe change process

1. Record the current working DNS and DHCP settings.
2. Confirm an official recovery route.
3. Test on one device or an isolated network first.
4. Change one setting at a time and verify both IPv4 and IPv6 behavior.
5. Roll back immediately if ordinary name resolution fails.

The project scripts are read-only helpers. They do not configure interfaces, edit resolver settings, install packages, change firewall rules, or flash firmware.
