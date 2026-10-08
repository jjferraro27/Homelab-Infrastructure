```mermaid
flowchart LR
    %% SITE A
    subgraph SiteA[Site A]
        LAN_A[LAN A (Trusted)]
        Work_A[Work A (Semi-trusted)]
        Guest_A[Guest A (Untrusted)]
        IoT_A[IoT A (Untrusted)]

        LAN_A --> Work_A
        LAN_A --> Guest_A
        LAN_A --> IoT_A
    end

    %% SITE B
    subgraph SiteB[Site B]
        LAN_B[LAN B (Trusted)]
        Work_B[Work B (Semi-trusted)]
        Guest_B[Guest B (Untrusted)]
        IoT_B[IoT B (Untrusted)]

        LAN_B --> Work_B
        LAN_B --> Guest_B
        LAN_B --> IoT_B
    end

    %% WireGuard Tunnel (LAN only)
    LAN_A <--> |WireGuard Tunnel| LAN_B
