# Services Behind Nginx Proxy Manager

## Pi-hole

Create a Local DNS Record:

```text
Hostname: app.lan
IP: <NPM_IP>
```

Example:

```text
wazuh2.lan → 192.168.50.244
```

---

## Nginx Proxy Manager

Create Proxy Host:

```text
Domain Name:
app.lan

Scheme:
https

Forward Hostname/IP:
<APP_IP>

Forward Port:
8443
```

Example:

```text
Domain:
wazuh2.lan

Scheme:
https

Forward IP:
192.168.50.18

Forward Port:
8443
```

---

## Applications That Use Port 443

Some applications (such as Wazuh Dashboard) listen on **443 by default**.

When placing these applications behind Nginx Proxy Manager, move the application to an alternate HTTPS port.

Recommended:

```text
8443
```

Example:

```text
Wazuh Dashboard

Default:
443

Change To:
8443
```

Then configure NPM to forward traffic to the new port.

---

## Validation

DNS:

```bash
nslookup app.lan
```

Must return:

```text
<NPM_IP>
```

Service:

```bash
ss -tlnp
```

Must show:

```text
0.0.0.0:8443
```

Flow:

```text
Client
  ↓
app.lan
  ↓
Pi-hole DNS
  ↓
Nginx Proxy Manager
  ↓
Application:8443
```
