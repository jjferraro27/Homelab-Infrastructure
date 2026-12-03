# Suspicious RMM Tool Download via Browser

## Purpose

Detects the download of common Remote Monitoring and Management (RMM) tools through web browsers. These tools are frequently used by IT administrators for legitimate remote support, but they are also commonly abused by threat actors to establish unauthorized remote access and persistence.

---

## Why It Matters

RMM software provides attackers with a legitimate-looking method to maintain access to compromised systems. Unlike traditional malware, many RMM tools are signed, widely trusted, and often bypass security controls that primarily focus on malicious executables.

Adversaries routinely leverage RMM software to:

- Establish persistent remote access
- Maintain command and control without deploying malware
- Blend into normal administrative activity
- Conduct hands-on-keyboard operations
- Transfer files and execute commands remotely
- Circumvent security controls by using trusted applications

Detecting the initial download of these tools can provide an early indicator of compromise and enable security teams to investigate malicious activity before persistence is established.

---

## Detection Logic

This rule identifies browser-initiated downloads of known RMM tools.

### Monitored Browsers

The rule looks for files created by the following browsers:

- Chrome
- Opera
- Microsoft Edge
- Firefox
- Brave
- Vivaldi
- Internet Explorer

Process names monitored:

```text
chrome
opera
msedge
firefox
brave
vivaldi
iexplore
iexplorer
```

### Downloaded File Types

The rule monitors downloaded files with the following extensions:

```text
.exe
.msi
.zip
.7z
.rar
```

The detection leverages the Windows `Zone.Identifier` alternate data stream to identify files that originated from the internet.

### Monitored RMM Tools

The rule alerts when downloaded filenames contain keywords associated with known RMM and remote access software, including but not limited to:

- AnyDesk
- ScreenConnect / ConnectWise Control
- Splashtop
- TeamViewer-compatible tools
- MeshCentral
- MeshAgent
- NinjaRMM
- TacticalRMM
- LogMeIn
- Zoho Assist
- RemotePC
- RustDesk
- GoTo Assist
- GoToMyPC
- RealVNC
- TightVNC
- UltraViewer
- NetSupport
- Atera
- Pulseway
- Syncro
- SimpleHelp
- Level.io
- DWAgent

Additional tool names are also included in the detection logic to maximize coverage across commonly abused remote administration software.

---

## Potential False Positives

The following activities may legitimately trigger this rule:

- IT administrators deploying remote support tools
- Help desk personnel installing approved RMM software
- Managed Service Provider (MSP) onboarding activities
- Remote support software updates
- Authorized vendor support sessions

Organizations should maintain an allowlist of approved RMM solutions and investigate unexpected downloads, particularly on non-administrative workstations.

---

## Investigation Guidance

When this alert is generated:

1. Identify the user who initiated the download.
2. Confirm whether the tool is approved within the environment.
3. Determine the download source and URL.
4. Review authentication logs for evidence of account compromise.
5. Check for subsequent process execution of the downloaded file.
6. Look for persistence mechanisms created after installation.
7. Investigate outbound network connections associated with the tool.

Special attention should be given when the downloaded tool is not part of the organization's approved software inventory.

---

## MITRE ATT&CK Mapping

### T1219 - Remote Access Software

**Justification:**  
The rule directly detects the acquisition of software commonly used by adversaries to establish remote access into a victim environment.

### T1105 - Ingress Tool Transfer

**Justification:**  
The detection identifies tools being transferred from an external source to a host through a web browser.

### T1573 - Encrypted Channel (Potential Follow-On Activity)

**Justification:**  
Many RMM tools use encrypted communications channels to remotely manage systems and communicate with external infrastructure.

---

## Detection Strategy

Rather than detecting execution alone, this rule focuses on the earlier stage of the attack chain by monitoring browser-based downloads of remote administration software. This approach provides defenders an opportunity to identify and respond to potentially malicious activity before the tool is installed, executed, or used to establish persistent access.
