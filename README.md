# Network and Web Security Labs

Hands-on security labs completed as part of a Security Analyst Internship, run entirely in an isolated home lab (Kali Linux attacker VM + Metasploitable 2 target VM, VirtualBox host-only network, no internet exposure). Each lab folder contains the commands/scripts used, raw output, screenshots, a findings write-up, and a demo video link where applicable.

## Labs

| # | Task | Folder | Tools | Video Required | Status |
|---|---|---|---|---|---|
| 1 | Basic network scanning | [Task-1-Basic-Network-Scanning](Task-1-Basic-Network-Scanning) | Nmap | Yes | Completed |
| 2 | Basic firewall configuration | [Task-2-Basic-Firewall-UFW](Task-2-Basic-Firewall-UFW) | UFW | Yes | Completed |
| 3 | SQL injection on DVWA (low) | [Task-3-SQL-injection-on-DVWA](Task-3-SQL-injection-on-DVWA) | DVWA | Yes | Completed |
| 4 | Report: network security threats | [Task-4-Network-Security-Threats-Report](Task-4-Network-Security-Threats-Report) | — | No | Completed |
| 5 | Report: social engineering attacks | [Task-5-Social-Engineering-Report](Task-5-Social-Engineering-Report) | — | No | Completed |
| 6 | Report: patch management | [Task-6-Patch-Management-Report](Task-6-Patch-Management-Report) | — | No | Completed |
| 7 | Vulnerability scanning | [Task-7-Vulnerability-Scanning-with-Nikto](Task-7-Vulnerability-Scanning-with-Nikto) | Nikto | Yes | Completed |
| 8 | Network traffic capture | [Task-8-Wireshark-Traffic-Capture](Task-8-Wireshark-Traffic-Capture) | Wireshark | Yes | Completed |
| 9 | Exploit SQL injection (advanced) | [Task-9-Exploit-SQL-Injection-DVWA](Task-9-Exploit-SQL-Injection-DVWA) | DVWA | Yes | Completed |
| 10 | Network security assessment report | [Task-10-Network-Security-Assessment](Task-10-Network-Security-Assessment) | Nmap, Wireshark | Yes | Completed |

All 10 tasks from the internship brief are complete, well above the minimum of 4 required for internship completion.

## What Each Lab Covers

- **Network scanning (1):** service enumeration, OS fingerprinting, and open-port significance using Nmap.
- **Firewall (2):** a default-deny UFW configuration allowing SSH and denying HTTP, verified from a second VM.
- **SQL injection (3, 9):** an authentication-bypass injection and a UNION-based data-extraction exploit against DVWA, with root-cause explanation and remediation.
- **Research reports (4, 5, 6):** network threats (DoS, MITM, spoofing), social engineering (phishing, pretexting, baiting), and patch management, each with real-world case studies.
- **Vulnerability scanning (7):** an automated Nikto scan identifying outdated software, exposed admin interfaces, and missing security headers.
- **Traffic capture (8):** Wireshark capture and analysis showing credentials transmitted in plaintext HTTP during a real DVWA session.
- **Security assessment (10):** a combined report correlating the Nmap and Wireshark findings into an overall risk rating and prioritized remediation plan.

## What Each Practical Lab Folder Contains
- The commands, scripts, or configuration used
- Output files and screenshots
- A findings write-up, including how to remediate
- A demo video link

## Lab Environment
| Item | Detail |
|---|---|
| Attacker | Kali Linux (VirtualBox) |
| Target | Metasploitable 2 (VirtualBox), intentionally vulnerable |
| Network | VirtualBox Host-only network (192.168.56.0/24), isolated from the internet |
| Web application | DVWA (Damn Vulnerable Web Application), hosted on the Metasploitable VM |

## Scope and Ethics
All testing in this repository was performed only against systems I own and control: a local Kali Linux VM and a Metasploitable 2 VM, connected via an isolated VirtualBox host-only network with no exposure to the public internet or to any third-party system. Do not use any of the techniques demonstrated here against systems you do not own or do not have explicit, documented authorization to test.

## About Me
Cybersecurity graduate (B.Tech CSE, Cybersecurity and Forensics) now pursuing an M.Tech in Cloud Technology and Information Security. My main project is [phishing-detector](https://github.com/Mujaheed24/phishing-detector), a cloud-based ML phishing detection system. I'm also working through a self-directed cloud security lab series in [selfplaced-cloud-cybersecurity-lab](https://github.com/Mujaheed24/selfplaced-cloud-cybersecurity-lab).
