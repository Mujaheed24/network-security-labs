# Task 8: Capture Network Traffic with Wireshark

## Objective
Capture and analyze network traffic on the lab network using Wireshark, filter for HTTP, and explain what the captured packets reveal.

## Lab Setup
| Item | Detail |
|---|---|
| Capturing host | Kali Linux VM, 192.168.56.103 |
| Target | DVWA on Metasploitable 2, 192.168.56.104 |
| Interface captured | eth1 (VirtualBox Host-only network, 192.168.56.0/24) |
| Capture duration | ~28 minutes, 814 packets |
| Tool | Wireshark / dumpcap 4.6.6 |

Capture file: [wireshark_capture.pcapng](wireshark_capture.pcapng)

## Capture Summary
Of 814 packets captured, most were background LAN noise (mDNS, LLMNR, SSDP, ARP, DHCP). Filtering with `http` isolates the traffic that matters: **22 HTTP frames**, which together show a full DVWA session end to end:

| Step | Request |
|---|---|
| 1 | `GET /` and `GET /dvwa/` — initial browsing to the app |
| 2 | `GET /dvwa/login.php` — login form loaded |
| 3 | `POST /dvwa/login.php` — credentials submitted |
| 4 | `GET /dvwa/index.php` — redirected in after login |
| 5 | `GET /dvwa/security.php` + `POST /dvwa/security.php` — security level changed |
| 6 | `GET /dvwa/vulnerabilities/sqli/` — opened the SQL Injection page |
| 7 | `GET /dvwa/vulnerabilities/sqli/?id=%27+OR+%271%27%3D%271&Submit=Submit` — **the SQL injection request from Task 3**, visible in plain HTTP |

## Key Finding: Credentials Sent in Plaintext
Following the HTTP stream for the login POST request shows the exact form data submitted:

```
POST /dvwa/login.php HTTP/1.1
Host: 192.168.56.104
Content-Type: application/x-www-form-urlencoded
Cookie: security=high; PHPSESSID=c9a2c67ca2ac6b206858b75dc5682c62

username=admin&password=password&Login=Login
```

Because the site is served over plain HTTP (no TLS), the username, password and session cookie (`PHPSESSID`) are all sent **unencrypted**. Anyone able to observe this network segment — a shared Wi-Fi network, a compromised switch, a man-in-the-middle position — can read the credentials directly out of the packet, exactly as Wireshark displays them here.

## The SQL Injection Request, Visible in the Capture
The request from Task 3 appears in this capture too, URL-encoded in the GET line:

```
GET /dvwa/vulnerabilities/sqli/?id=%27+OR+%271%27%3D%271&Submit=Submit HTTP/1.1
```
Decoded: `id=' OR '1'='1&Submit=Submit` — matching the payload used in Task 3. This shows that application-layer attacks like SQL injection are also fully visible on the wire when the connection isn't encrypted, which aids both attackers (replaying/tuning payloads) and defenders (an IDS/IPS or packet capture can detect the pattern).

## Evidence
![Filtered HTTP packets in Wireshark](wireshark_http_filter.png)

## Why This Matters
- **No confidentiality**: credentials, session tokens and request parameters travel in the clear.
- **Session hijacking risk**: capturing the `PHPSESSID` cookie lets an attacker reuse the session without knowing the password.
- **Attack visibility**: this also means defenders can use network capture/IDS tools to spot attack patterns like SQL injection payloads in transit.

## Remediation
- **Enforce HTTPS/TLS** on the web application so credentials and session cookies are encrypted in transit.
- **Set the `Secure` and `HttpOnly` flags** on session cookies.
- **Use HSTS** to prevent protocol downgrade to plain HTTP.
- **Segment lab/test networks** from production, and restrict who can capture traffic on a given segment.

## Demo Video
[Watch the demo](PASTE_VIDEO_LINK_HERE)

## Scope
Captured only on my own isolated lab network (VirtualBox Host-only, 192.168.56.0/24), targeting a VM I own and control. Do not capture traffic on networks or systems without authorization.
