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

flowchart LR
    %% SITE A
    subgraph SiteA[Site A]
        LAN_A[LAN A<br/>(Trusted)]
        Work_A[Work A<br/>(Semi-trusted)]
        Guest_A[Guest A<br/>(Untrusted)]
        IoT_A[IoT A<br/>(Untrusted)]

        LAN_A --> Work_A
        LAN_A --> Guest_A
        LAN_A --> IoT_A
    end

    %% SITE B
    subgraph SiteB[Site B]
        LAN_B[LAN B<br/>(Trusted)]
        Work_B[Work B<br/>(Semi-trusted)]
        Guest_B[Guest B<br/>(Untrusted)]
        IoT_B[IoT B<br/>(Untrusted)]

        LAN_B --> Work_B
        LAN_B --> Guest_B
        LAN_B --> IoT_B
    end

    %% WireGuard Tunnel (LAN only)
    LAN_A <--> |WireGuard Tunnel| LAN_B
