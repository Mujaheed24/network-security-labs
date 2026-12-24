# Task 1: Basic Network Scanning with Nmap

## Objective
Perform a network scan to identify open ports and services on a target machine, and explain the security significance of each open port.

## Lab Setup
| Item | Detail |
|---|---|
| Attacker | Kali Linux VM (VirtualBox), 192.168.56.103 |
| Target | Metasploitable 2 VM (intentionally vulnerable), 192.168.56.104 |
| Network | VirtualBox Host-only network (isolated, no internet exposure) |
| Tool | Nmap 7.99 |

## Command Executed
```bash
sudo nmap -sV -O 192.168.56.104 -oN nmap_scan_results.txt
```
- `-sV` detects service versions
- `-O` attempts OS fingerprinting (needs root)
- `-oN` saves normal-format output to a file

Full output: [nmap_scan_results.txt](nmap_scan_results.txt)

## Results Summary
- Host is up, 1 hop away (MAC identifies a VirtualBox NIC)
- **23 open ports**, 977 closed
- OS detected: Linux 2.6.9 - 2.6.33
- Scan time: about 17 seconds

## Port Findings and Security Significance

| Port | Service | Version | Significance |
|---|---|---|---|
| 21/tcp | ftp | vsftpd 2.3.4 | Unencrypted file transfer. This version contains a known backdoor (CVE-2011-2523). |
| 22/tcp | ssh | OpenSSH 4.7p1 | Encrypted remote login. Outdated version; weak passwords can be brute-forced. |
| 23/tcp | telnet | Linux telnetd | Clear-text remote login. Credentials can be sniffed. Should be replaced by SSH. |
| 25/tcp | smtp | Postfix smtpd | Mail server. Risk of spam relay, spoofing and user enumeration. |
| 53/tcp | domain | ISC BIND 9.4.2 | DNS server. Old version; risk of zone transfer leaks and cache poisoning. |
| 80/tcp | http | Apache 2.2.8 | Web server hosting vulnerable apps. Outdated and a prime target for web attacks. |
| 111/tcp | rpcbind | RPC #100000 | Maps RPC services. Helps attackers enumerate NFS and other RPC services. |
| 139/tcp | netbios-ssn | Samba smbd 3.X-4.X | Windows file sharing. Historically vulnerable to remote code execution. |
| 445/tcp | netbios-ssn | Samba smbd 3.X-4.X | SMB over TCP. Same risks as 139, including known remote exploits. |
| 512/tcp | exec | netkit-rsh rexecd | Legacy remote execution. No encryption, trust-based authentication. |
| 513/tcp | login | rlogind | Legacy remote login. No encryption, easily abused. |
| 514/tcp | shell | Netkit rshd | Legacy remote shell. No encryption, relies on host trust. |
| 1099/tcp | java-rmi | GNU Classpath grmiregistry | Java RMI registry. Insecure default configurations can allow remote code execution. |
| 1524/tcp | bindshell | Metasploitable root shell | **CRITICAL.** Open backdoor giving instant root access. |
| 2049/tcp | nfs | RPC #100003 | Network file system. Misconfigured exports can be mounted by anyone. |
| 2121/tcp | ftp | ProFTPD 1.3.1 | Second FTP server. Unencrypted and outdated. |
| 3306/tcp | mysql | MySQL 5.0.51a | Database exposed to the network. Risk of weak or empty credentials and SQL attacks. |
| 5432/tcp | postgresql | PostgreSQL 8.3.0-8.3.7 | Database exposed to the network. Outdated; default credentials are a risk. |
| 5900/tcp | vnc | VNC (protocol 3.3) | Remote desktop. Weak authentication and no encryption. |
| 6000/tcp | X11 | access denied | Remote display service. If open, allows keystroke capture and screen access. |
| 6667/tcp | irc | UnrealIRCd | Chat service. The version on this machine has a known malicious backdoor. |
| 8009/tcp | ajp13 | Apache Jserv 1.3 | Tomcat connector. Vulnerable to file-read attacks (Ghostcat, CVE-2020-1938) if exposed. |
| 8180/tcp | http | Apache Tomcat/Coyote 1.1 | Tomcat web server. Admin manager is often left with default credentials. |

## Evidence
![Metasploitable IP address](task_1_metasploit.png)
![Nmap scan output](task_1_scan_result.png)

## Conclusion
The target exposes 23 services, many of them outdated, unencrypted legacy protocols (telnet, rsh/rlogin, FTP) and several intentional backdoors (vsftpd 2.3.4, bindshell on 1524, UnrealIRCd). On a real system the attack surface should be reduced by:
- disabling unused services,
- replacing clear-text protocols with encrypted ones (SSH, SFTP),
- patching outdated software,
- restricting access to the rest with a firewall (see Task 2).

## Demo Video
[Watch the demo](PASTE_VIDEO_LINK_HERE)

## Scope
Scan performed only against my own isolated lab VM. Do not scan systems you do not own or have permission to test.
