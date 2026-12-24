# Network Security Assessment Report

## Scope and Methodology
This assessment covers a single host, a Metasploitable 2 VM (192.168.56.104), on an isolated VirtualBox host-only lab network (192.168.56.0/24). Two tools were used:
- **Nmap** — to enumerate open ports, running services and versions, and the host OS.
- **Wireshark** — to capture and analyze live traffic exchanged with the host during normal use (browsing and interacting with a hosted web application, DVWA).

Full raw outputs: [nmap_results.txt](nmap_results.txt) and [wireshark_capture.pcapng](wireshark_capture.pcapng).

## Executive Summary
The assessed host exposes **23 open network services**, many running severely outdated and unpatched software, several with publicly known backdoors or exploits. Traffic analysis additionally confirmed that application data — including login credentials — is transmitted entirely **unencrypted**, meaning the risk identified by the port scan is not theoretical: a live login attempt during this assessment was fully readable on the wire. The overall risk to this host is assessed as **Critical**, consistent with its intended purpose as an intentionally vulnerable training target.

## Part 1: Network Scan Findings (Nmap)

**Command used:** `nmap -sV -O 192.168.56.104 -oN nmap_results.txt`

23 open ports were identified. The highest-risk findings:

| Port | Service | Risk | Why |
|---|---|---|---|
| 1524/tcp | bindshell | **Critical** | Pre-existing root shell backdoor requiring no authentication. |
| 6667/tcp | irc (UnrealIRCd) | **Critical** | This specific version has a known, publicly documented malicious backdoor. |
| 21/tcp | ftp (vsftpd 2.3.4) | **Critical** | This version contains a known backdoor (CVE-2011-2523). |
| 23/tcp | telnet | High | Unencrypted remote login; credentials sent and sniffable in plain text. |
| 80/tcp | http (Apache 2.2.8) | High | Outdated web server; hosts the web application tested in Part 2. |
| 3306/tcp, 5432/tcp | mysql, postgresql | High | Databases reachable directly from the network; outdated versions. |
| 139/445/tcp | Samba 3.X-4.X | High | Historically vulnerable to remote code execution. |
| 512-514/tcp | rexec, rlogin, rsh | Medium | Legacy, unencrypted remote access protocols with weak trust-based auth. |

The full list of 23 ports, with service versions and individual significance, is documented in [Task 1's README](../Task-1-Basic-Network-Scanning/README.md).

## Part 2: Traffic Analysis (Wireshark)

**Capture interface:** eth1 (host-only lab network) — 814 packets over ~28 minutes.

Filtering for `http` traffic isolated a complete, real application session against the web server identified on port 80: a login to DVWA, a change of its internal security setting, and an SQL injection request. Full detail is documented in [Task 8's README](../Task-8-Wireshark-Traffic-Capture/README.md); the key assessment finding is:

> **The login request's credentials (`username=admin&password=password`) and session cookie were transmitted in plaintext HTTP and were fully readable directly from the captured packet.**

This confirms, with live evidence rather than inference, that any party positioned to observe this network segment can harvest working credentials without needing to break any encryption, because none is in use.

## Correlated Risk: Ports + Traffic Together
The port scan and the traffic capture reinforce each other:
- Nmap flagged port 80 (Apache 2.2.8, outdated) as a target of interest.
- Wireshark then showed **exactly what travels over that port**: a real login, in plain text, to an application (DVWA) that itself turned out to be vulnerable to SQL injection (Task 3, Task 9).

This illustrates why a network assessment should combine both activities: the port scan shows *what is reachable*, and traffic analysis shows *what is actually exposed in practice* when those reachable services are used.

## Overall Risk Rating: Critical

| Factor | Assessment |
|---|---|
| Attack surface | Very large — 23 open services, several with no legitimate reason to be internet-facing |
| Patch level | Severely outdated across nearly every identified service |
| Known exploits/backdoors | Present (vsftpd 2.3.4, UnrealIRCd, bindshell on 1524) |
| Encryption in transit | None observed — credentials and session tokens captured in plaintext |
| Overall | Consistent with an intentionally vulnerable training target; would be unacceptable in production |

## Recommendations (Prioritized)

1. **Immediate**: remove or disable the bindshell (1524), the compromised UnrealIRCd, and the backdoored vsftpd version — these require no further analysis to justify removal.
2. **Short-term**: disable all unencrypted legacy protocols (telnet, rsh/rlogin/rexec) and replace with SSH/SFTP equivalents.
3. **Short-term**: enforce HTTPS/TLS on the web application (port 80) with HSTS enabled, and mark session cookies `Secure` and `HttpOnly`.
4. **Medium-term**: patch or upgrade Apache, PHP, MySQL, PostgreSQL, and Samba to currently supported versions.
5. **Medium-term**: restrict direct network access to database ports (3306, 5432) to only the application servers that need them, via firewall rules.
6. **Ongoing**: apply a formal patch management process (see this repository's [patch management report](../Task-6-Patch-Management-Report/patch_management_report.md)) so this level of exposure does not recur.

## Demo Video
[Watch the demo](PASTE_VIDEO_LINK_HERE)

## Scope and Ethics
This assessment was performed only against a host I own in an isolated lab network (VirtualBox host-only, no internet exposure). Do not use these techniques against systems you do not own or have explicit authorization to test.
