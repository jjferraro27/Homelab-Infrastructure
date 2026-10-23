# Intro
"I cant stand your brother playing video games all day". This is how my homelab journey starte, one request, to give my father the ability to easily block and unblock my brothers Ps5 from accessing the internet. It was at that point I realized that our ISP provided router lacked sufficient controls to easily block and unblock devices from the network. Additionally, wifi coverage was incosistent around the house, this also needed to be addressed. I read plenty of reviews about different network hardware manufacturers and found glowing reviews about Unifi, and so began my addiction. 

After setting up my gateway/AP and access point, it was abundantly clear that our network hygeine was in desperate need of a cleanup. First creating a seperate network for our IoT devices and creating firewall exceptions so that only necessary services can connect with specific devices on the trusted network. Next, placing all corporate work devices in our house on their own isolated network for cleanliness because 3 of us were working from home at the time.

I was later gifted a mini computer from a friend that was originally repurposed as another location to store files,and later became a cloud photo backup solution. Then I bought my first Raspberry Pi and installed Pihole as my DNS filter and quickly realized I wanted more meaningful data, prompting the installation of Suricata with the intent of enriching my DNS data to better understand what my devices are communicating with on the Internet. Without any organization, structure or searchability, Wazuh became the next logical addition to my tech stack. This has allowed me to build detection rules using Enterprise applicable strategies. 

This Home-lab experience has enabled me to help increase my and my families security posture by deploying segmentation, adding preventative solutions, and increasing visibility. 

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
