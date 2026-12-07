# Office Application Spawned Script Interpreter or Command Shell

## Purpose

Detects Microsoft Office applications spawning script interpreters, command shells, or command-line utilities. Office applications rarely need to directly launch these processes during normal business operations, making this behavior a strong indicator of potential malicious activity.

---

## Why It Matters

One of the most common techniques used by attackers is leveraging trusted Microsoft Office applications to execute malicious code. Malicious documents, macros, embedded objects, exploits, and social engineering campaigns frequently abuse Office applications as the initial execution vector.

Office applications are highly trusted by users, making them an attractive mechanism for attackers to execute commands without immediately raising suspicion.

Adversaries routinely leverage Office applications to:

- Execute malicious scripts
- Launch command shells
- Download additional payloads
- Establish persistence
- Perform reconnaissance
- Bypass application allow-listing controls
- Deliver malware through phishing documents
- Execute hands-on-keyboard activity after initial access

Detecting Office applications spawning scripting engines or command processors can provide an early indication of compromise before additional payloads are delivered.

---

## Detection Logic

This rule identifies Office applications launching scripting engines, PowerShell interpreters, command shells, or command-line utilities.

### Monitored Parent Processes

The following Microsoft Office applications are monitored:

- Microsoft Word
- Microsoft Excel
- Microsoft PowerPoint
- Microsoft OneNote

Process names monitored:

```text
winword.exe
excel.exe
powerpnt.exe
onenote.exe
```

### Monitored Child Processes

The rule generates an alert when the monitored Office applications launch the following processes:

```text
powershell.exe
pwsh.exe
cmd.exe
wscript.exe
cscript.exe
curl.exe
```

### Detection Criteria

The rule triggers when:

1. An Office application is identified as the parent process.
2. One of the monitored scripting or command-line utilities is launched as a child process.
3. The process creation event is captured by Sysmon.

Example detections:

```text
WINWORD.EXE → powershell.exe

EXCEL.EXE → cmd.exe

ONENOTE.EXE → wscript.exe

POWERPNT.EXE → pwsh.exe

WINWORD.EXE → curl.exe
```

---

## Investigation Guidance

When this alert is generated:

1. Identify the user who opened the Office document.
2. Determine the document source and delivery method.
3. Review the document for embedded macros, external templates, OLE objects, or links.
4. Examine the command line of the spawned child process.
5. Determine whether additional payloads were downloaded or executed.
6. Investigate subsequent process creation activity.
7. Review network connections initiated by the child process.
8. Check for persistence mechanisms created after execution.

Common high-risk command lines include:

```text
powershell.exe -EncodedCommand
powershell.exe -nop -w hidden
cmd.exe /c
curl.exe http://
wscript.exe script.js
cscript.exe script.vbs
```

---

## MITRE ATT&CK Mapping

### T1204.002 - User Execution: Malicious File

**Justification:**  
Office documents are frequently used to entice users into opening malicious content that results in code execution.

### T1059 - Command and Scripting Interpreter

**Justification:**  
The rule directly detects Office applications launching command interpreters and scripting engines commonly abused by attackers.

Relevant sub-techniques include:

- T1059.001 - PowerShell
- T1059.003 - Windows Command Shell
- T1059.005 - Visual Basic
- T1059.007 - JavaScript

---

## Detection Strategy

Rather than focusing solely on known malware families or payloads, this rule detects suspicious parent-child process relationships that are frequently observed during phishing campaigns, malicious document execution, malware delivery, and post-exploitation activity.

Office applications rarely need to directly spawn PowerShell, Command Prompt, Windows Script Host, or Curl during normal user activity. By monitoring these process relationships, defenders can identify potentially malicious behavior regardless of the specific malware, exploit, or attack framework being used.

This behavior-based approach helps detect both known and unknown threats while reducing dependence on signatures or Indicators of Compromise (IOCs).
