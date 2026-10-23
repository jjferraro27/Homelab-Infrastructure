# Introduction
My Home lab journey began with a simple family request: give my father an easy way to pause and restore my brother’s PlayStation 5 internet access. Our ISP-provided router lacked the controls to manage individual devices effectively, and Wi-Fi coverage was inconsistent throughout the house. Curious about how I could solve both problems, I researched network hardware vendors and repeatedly found strong reviews of Ubiquiti UniFi. That research led to my first deployment—and the beginning of a lasting interest in building and securing networks.

After deploying the gateway and access points, I saw that the network needed a more deliberate security architecture. I created a separate network for IoT devices and configured firewall rules so that only required services could communicate with specific devices on the trusted network. Because three members of my household were working from home at the time, I also placed corporate devices on an isolated network. These changes applied the principles of segmentation and least privilege to reduce unnecessary communication between device groups and limit the potential impact of a compromised system.

A friend later gave me a mini PC, which I first repurposed for file storage and then expanded into a self-hosted photo-backup solution. That experience showed me the value of running services locally and led me to add a Raspberry Pi running Pi-hole for DNS filtering. Once Pi-hole gave me visibility into DNS requests, I wanted deeper context about the network traffic behind them, so I deployed Suricata to monitor communications and enrich my understanding of device behavior. As those tools generated more security data, centralized organization and search became the next requirement. I added Wazuh to consolidate monitoring and support the development of detection rules informed by techniques used in enterprise security operations. Each service addressed a limitation revealed by the previous stage, allowing the lab to evolve as a deliberate, layered security architecture rather than a collection of isolated tools.

Throughout each project, I document the problem, design decisions, implementation steps, validation process, and lessons learned. This approach makes changes repeatable, simplifies troubleshooting, and creates a clear record of why each security control exists.

Building this homelab has strengthened my family’s security by combining network segmentation, preventive controls, and improved visibility. More importantly, it has taught me to approach security as an iterative engineering discipline: identify a risk, research possible solutions, implement the appropriate control, validate the result, document the process, and improve the design as new needs emerge.
 

# Homelab-Infrastructure 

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
- Wireguard via Unifi controler
### Raspberry Pi
- Pihole for DNS filtering.
- Suricata to enrich and categorize DNS data
### Dell Optiplex
- Nginx Reverse Proxy Manager and self-signed SSL
- Wazuh EDR & SIEM
- Netdata Cloud
- Immich photo storage
- intranet homepage
  - fum page for my family to read which is updated with random stories by a local LLM.

## Network Map
![Network Map](Docs/Network-Map-10.9.26.drawio.png)
