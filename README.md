# Homelab-Infrastructure
# My homelab setup 

## Hardware
- Dell Optiplex
- Raspberry pi
- Unifi Express 7
- Unifi Unified Cloud Gateway
- U7 Pro
- 2x U7 Lite
- Admin PC

## Infrastructure
### Site-to-Site VPN
- Wireguard
### Local DNS
- Raspberry Pi running Pihole
### Reverse Proxy Manager
- nginx reverse proxy manager
### Cloud hosting
- immich photo backup
### intranet homepage
- fum page for my family to view

┌───────────────────────────────┐        ┌───────────────────────────────┐
│            SITE A             │        │            SITE B             │
└───────────────────────────────┘        └───────────────────────────────┘

        ┌──────────────┐                            ┌───────────────┐
        │    LAN A     │──────────────────────────▶│    LAN B       │
        │   Trusted    │◀──────────────────────────│   Trusted      │
        └──────┬───────┘        WireGuard Tunnel    └──────┬────────┘
               │                                           │
               │                                           │
        ┌──────▼───────┐                           ┌──────▼───────┐
        │   Work A     │                           │   Work B     │
        │ Semi‑trusted │                           │ Semi‑trusted │
        └──────┬───────┘                           └──────┬───────┘
               │                                           │
               │                                           │
        ┌──────▼───────┐                           ┌──────▼───────┐
        │   Guest A    │                           │   Guest B    │
        │  Untrusted   │                           │  Untrusted   │
        └──────┬───────┘                           └──────┬───────┘
               │                                           │
               │                                           │
        ┌──────▼───────┐                           ┌──────▼───────┐
        │    IoT A     │                           │    IoT B     │
        │  Untrusted   │                           │  Untrusted   │
        └──────────────┘                           └──────────────┘
