
 
# 🛡️ Detection Engineering & Security Monitoring Lab

This is a collection of projects designed to simulate real-world enterprise environments while developing practical skills in cybersecurity, networking, infrastructure, and security monitoring.

## Network Map

![Network Map](Docs/Network_Map.png)

A multi-site homelab designed to simulate real-world enterprise network, security, monitoring, and infrastructure operations.

## Environment Highlights

- Multi-Site Architecture  
- Site-to-Site WireGuard VPN  
- VLAN Segmentation & Network Isolation  
- Suricata Network IDS  
- Wazuh SIEM & Endpoint Monitoring  
- Centralized Logging & Threat Detection  
- Proxmox Virtualization Platform  
- Self-Hosted Infrastructure
  
The environment focuses on:

- 🔒 Network Segmentation
- 🌐 Site-to-Site VPN Connectivity
- 📊 Security Monitoring & Threat Detection
- 🖥️ Virtualization & Self-Hosting
- 📡 DNS Filtering & Traffic Visibility
- 📈 Centralized Logging & Observability


# Technology Stack

## Networking
- UniFi
- WireGuard
- VLAN Segmentation
- Firewall Policies

## Security
- Wazuh
- Suricata
- SIEM
- Log Analysis
- Threat Detection

## Infrastructure
- Proxmox
- Immich
- Pi-hole
- Nginx Proxy Manager
---
### Security Operations
- Security Monitoring
- Threat Detection
- IDS Administration
- Log Analysis
- Detection Engineering

### Networking
- VLAN Design
- Site-to-Site VPNs
- Firewall Administration
- Wireless Infrastructure

### Systems Administration
- Linux Administration
- Proxmox Virtualization
- Service Deployment
- Infrastructure Documentation
  
# 🏗️ Infrastructure Overview

## Site A - Remote Location

### Hardware

| Device | Purpose |
|----------|----------|
| UniFi Express 7 | Router & Firewall |
| U7 Pro | Wireless Access Point |
| Unmanaged Switch | Network Connectivity |

### Networks

| VLAN | Subnet | Purpose |
|---------|---------|---------|
| Trusted | 192.168.1.0/24 | Personal Devices |
| Guest | 192.168.2.0/24 | Guest Access |
| IoT | 192.168.3.0/24 | Smart Devices |
| Work | 192.168.4.0/24 | Work Systems |

---

## Site B - Primary Homelab

### Hardware

| Device | Purpose |
|----------|----------|
| UniFi Cloud Gateway Ultra | Routing, Firewall, VPN |
| UniFi Lite 8 PoE | VLAN-Aware Managed Switch |
| Dell PowerEdge T430 | Proxmox Virtualization Host |
| Dell OptiPlex | Suricata IDS Sensor |
| Raspberry Pi




# Introduction
My Home lab journey began with a simple family request: give my father an easy way to pause and restore my brother’s PlayStation 5 internet access. Our ISP-provided router lacked the controls to manage individual devices effectively, and Wi-Fi coverage was inconsistent throughout the house. Curious about how I could solve both problems, I researched network hardware vendors and repeatedly found strong reviews of Ubiquiti UniFi. That research led to my first deployment—and the beginning of a lasting interest in building and securing networks.

After deploying the gateway and access points, I saw that the network needed a more deliberate security architecture. I created a separate network for IoT devices and configured firewall rules so that only required services could communicate with specific devices on the trusted network. Because three members of my household were working from home at the time, I also placed corporate devices on an isolated network. These changes applied the principles of segmentation and least privilege to reduce unnecessary communication between device groups and limit the potential impact of a compromised system.

A friend later gave me a mini PC, which I first repurposed for file storage and then expanded into a self-hosted photo-backup solution. That experience showed me the value of running services locally and led me to add a Raspberry Pi running Pi-hole for DNS filtering. Once Pi-hole gave me visibility into DNS requests, I wanted deeper context about the network traffic behind them, so I deployed Suricata to monitor communications and enrich my understanding of device behavior. As those tools generated more security data, centralized organization and search became the next requirement. I added Wazuh to consolidate monitoring and support the development of detection rules informed by techniques used in enterprise security operations. Each service addressed a limitation revealed by the previous stage, allowing the lab to evolve as a deliberate, layered security architecture rather than a collection of isolated tools.

Throughout each project, I document the problem, design decisions, implementation steps, validation process, and lessons learned. This approach makes changes repeatable, simplifies troubleshooting, and creates a clear record of why each security control exists.

Building this homelab has strengthened my family’s security by combining network segmentation, preventive controls, and improved visibility. More importantly, it has taught me to approach security as an iterative engineering discipline: identify a risk, research possible solutions, implement the appropriate control, validate the result, document the process, and improve the design as new needs emerge.
