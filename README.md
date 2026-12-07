# Network and Web Security Labs
 
Hands-on beginner security labs I completed in home lab environments. Each lab has its own folder with commands, output, findings and a demo video where one was recorded.
 
## Labs
 
| Lab | Tools | Status |
|-----|-------|--------|
| [Basic network scanning](Task-1-Basic-Network-Scanning) | Nmap | Completed |
| [Basic firewall configuration](Task-2-Basic-Firewall-UFW) | UFW on Linux | [TODO: Completed / In progress] |
| [SQL injection on DVWA (low security)](Task-3-SQL-injection-on-DVWA) | DVWA | [TODO] |
| [Web server vulnerability scanning](Task-4-Vulnerability-Scanning-with-Nikto) | Nikto | [TODO] |
| Network traffic capture and analysis | Wireshark | Planned |
| Network security assessment report | Nmap, Wireshark | Planned |
 
Delete any row you have not done, and only mark a lab "Completed" when the folder holds the full evidence.
 
## What Each Lab Covers
 
- **Network scanning:** service enumeration, OS fingerprinting and identifying open ports with Nmap, and what each open port means.
- **Firewall:** a default-deny UFW configuration that allows SSH and controls HTTP, with the final rule set shown.
- **SQL injection:** exploiting a login form in a deliberately vulnerable app, why it works, and how to fix it (parameterised queries, input validation).
- **Vulnerability scanning:** running Nikto against a test web server and triaging the findings.
 
## What Each Folder Contains
 
- the commands or configuration used
- output files and screenshots
- a short findings write-up, including how to remediate
- a demo video link (if recorded)
 
## Scope and Ethics
 
Everything here was run only against systems I own or am authorised to test: [TODO: list your targets, e.g. a local VM, DVWA in a lab network]. Do not use these techniques on systems you do not have permission to test.
 
## About Me
 
Cybersecurity graduate (B.Tech CSE, Cybersecurity and Forensics) now pursuing an M.Tech in Cloud Technology and Information Security. My main project is [phishing-detector](https://github.com/Mujaheed24/phishing-detector), a cloud-based ML phishing detection system. I'm also working through a self-directed cloud security lab series in [selfplaced-cloud-cybersecurity-lab](https://github.com/Mujaheed24/selfplaced-cloud-cybersecurity-lab).
 
