```mermaid
graph TD
  Internet[Internet] --> Express7[Express 7 Router]

  Express7 --> Optiplex[Optiplex<br/>Ubuntu Server]
  Express7 --> Pi[Pi-hole<br/>Raspberry Pi]

  Optiplex --> Immich[Immich Container]
  Optiplex --> Nginx[Nginx Reverse Proxy]
  Optiplex --> InternalWeb[Internal Webpage]
  Optiplex --> Netdata[Netdata Connector]

  Pi --> Pihole[Pi-hole DNS Filtering]
