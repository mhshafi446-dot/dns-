# Architecture

## Goal

Provide private DNS filtering for devices on one home LAN, with category policies, a reviewed allowlist/blocklist, minimal logging, and documented limits on bypass resistance.

GitHub is used for source control, review, validation, and release notes. **GitHub Pages and GitHub Actions are not DNS servers.** A DNS resolver must run on an always-on device reachable by the home network.

## Intended request path

```text
Home device
    |
    | DNS request (port 53)
    v
Home router / DHCP-provided DNS address
    |
    v
Filtering resolver on a supported always-on LAN host
    |
    +--> local policy (allowlist / category rules)
    |
    +--> configured upstream recursive DNS service
```

The final placement is undecided. Router hosting is preferred only if the exact DBC GS3101 XPON ONU hardware and firmware are proven to support it. Otherwise, evaluate a separate low-power LAN host. The development desktop is not the DNS host.

## Component requirements

- **Resolver/filter:** actively maintained, documented, and compatible with the confirmed CPU architecture and operating system.
- **Policy:** explicit default behavior, category toggles, reviewed sources, and a manual exception mechanism.
- **Administration:** private LAN access with authentication; no public management interface.
- **Logging:** query logging disabled by default; retain only what is necessary for troubleshooting.
- **Network integration:** DHCP-provided IPv4 DNS and a separately verified IPv6 DNS strategy.
- **Recovery:** documented rollback to the previous router DNS/DHCP settings.

No resolver has been selected yet. Do not build a device-specific install script until hardware and firmware support are established.

## Stages

### Stage 1 — repository and feasibility
- Keep the project source-controlled.
- Validate configuration and shell scripts in CI.
- Confirm the exact router identity and its supported capabilities.
- Keep policy source lists empty until each source is reviewed.

### Stage 2 — resolver selection
Compare maintained candidates against the confirmed runtime, memory, storage, update process, privacy controls, and IPv6 support. Record the decision and evidence before adding deployment files.

### Stage 3 — isolated test
Run the resolver on a test LAN or isolated device first. Verify allowed domains, blocked test domains, failure behavior, and recovery without changing the household's main DHCP configuration.

### Stage 4 — controlled LAN rollout
Only after the earlier stages pass: document a backup, a rollback plan, a maintenance window, and the exact DHCP/IPv6 changes. Do not publish credentials, private addresses beyond what is necessary, or query logs.

## Non-goals

- This repository does not provide a public recursive DNS service.
- It does not tunnel or proxy general internet traffic.
- It does not guarantee that devices cannot bypass DNS filtering.
- It does not install firmware or change router configuration automatically.
