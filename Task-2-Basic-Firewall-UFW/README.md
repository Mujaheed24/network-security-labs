# Task 2: Basic Firewall Configuration with UFW

## Objective
Configure UFW (Uncomplicated Firewall) on a Linux system to allow SSH and deny HTTP, then verify that the rules work.

## Lab Setup
| Item | Detail |
|---|---|
| Firewall host | Kali Linux VM, 192.168.56.103 |
| Test client | Metasploitable 2 VM, 192.168.56.104 |
| Services running | OpenSSH (port 22) and Apache2 (port 80) |
| Network | VirtualBox Host-only network |

## Configuration
Script: [ufw_configuration.sh](ufw_configuration.sh)

```bash
sudo ufw --force reset
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow 22/tcp      # SSH first, so enabling the firewall cannot lock me out
sudo ufw deny 80/tcp       # deny HTTP
sudo ufw --force enable
sudo ufw status verbose
```

| Action | Reason |
|---|---|
| Default deny incoming | Anything not explicitly allowed is blocked. |
| Default allow outgoing | The machine can still reach the internet and updates. |
| Allow 22/tcp (SSH) | Keeps encrypted remote administration available. |
| Deny 80/tcp (HTTP) | Blocks unencrypted web traffic to the Apache server. |

## Firewall Status
Output saved in [ufw_status_output.txt](ufw_status_output.txt):

```
Status: active
Default: deny (incoming), allow (outgoing), disabled (routed)

To                         Action      From
22/tcp                     ALLOW IN    Anywhere
80/tcp                     DENY IN     Anywhere
22/tcp (v6)                ALLOW IN    Anywhere (v6)
80/tcp (v6)                DENY IN     Anywhere (v6)
```

## Verification
Before enabling the firewall, `ss -tlnp` confirmed both sshd (port 22) and apache2 (port 80) were listening.

I then tested from the Metasploitable VM, because traffic from the same machine bypasses the firewall:

```bash
nc -zv -w 3 192.168.56.103 22   # result: 22 (ssh) open
nc -zv -w 3 192.168.56.103 80   # result: Connection timed out
```

- Port 22 is reachable, so SSH is allowed.
- Port 80 times out, so HTTP is blocked even though Apache is running. UFW's `deny` rule silently drops the packets, which appears as a timeout instead of "connection refused".

## Evidence
![Listening ports before firewall](task_2_port_listing.png)
![UFW configuration and status](task_2_ufw-status.png)
![Port tests from Metasploitable](task_2_testing_ports_on_metasploit.png)

## Conclusion
The firewall follows a default-deny policy and exposes only what is needed. SSH remains available for management while HTTP is blocked, which reduces the attack surface of the host.

## Demo Video
[Watch the demo](PASTE_VIDEO_LINK_HERE)
