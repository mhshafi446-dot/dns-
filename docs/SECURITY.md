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

## Filtering boundaries

The first version uses AdGuard Home's built-in Parental Control feature for adult-domain filtering. It is a DNS-level safeguard, not a content-inspection system.

DNS filtering sees the requested domain, not the full page URL, page contents, or words entered into a search engine. A blocked domain may host more than one kind of content, and category databases can miss domains or incorrectly classify them.

The project only covers ordinary website DNS requests sent to the home resolver. It does not inspect or configure access to dark-web or hidden services.

## Whole-network coverage limitations

A device may not use the home DNS resolver for every request. Some applications use independent encrypted name resolution, a VPN, cached responses, or other network paths. IPv6 DNS may also be advertised separately from IPv4 DNS.

The router and host must be checked before rollout. Do not assume that changing the IPv4 DHCP DNS setting alone covers every device. Verify IPv6, guest Wi-Fi, and separate LANs as well.

## Safe change process

1. Record the current working DNS and DHCP settings.
2. Confirm an official recovery route.
3. Test the resolver on one device or an isolated network first.
4. Change one setting at a time and verify both IPv4 and IPv6 behavior.
5. Roll back immediately if ordinary name resolution fails.

The project scripts are read-only helpers. They do not configure interfaces, edit resolver settings, install packages, change firewall rules, or flash firmware.
