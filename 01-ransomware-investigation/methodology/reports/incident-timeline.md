# Ransomware Incident Timeline

## Investigation Context

This timeline summarises the preliminary findings recorded during a simulated ransomware investigation conducted as part of a Comtech cybersecurity practical assignment.

The timeline is based on the student's recorded observations. Original log records and SQL query outputs have not yet been independently re-verified.

## Preliminary Timeline

| Date and Time | Log Source | Recorded Observation | Preliminary Significance |
|---|---|---|---|
| 09 Aug 2024, 15:27 | Antivirus | Critical virus/quarantine event involving `Adobe-License-Key-Cracker.exe` on CAM-PC-01 under the Administrator account. | Potential malware indicator requiring investigation. |
| 13 Aug 2024, 03:00 | Firewall | External connection involving IP `142.250.74.206`. | External network activity requiring validation. |
| 13 Aug 2024, 03:11 | Router | Multiple failed connection attempts followed by a successful connection involving the same IP. | Potential unauthorised access indicator. |
| 23 Aug 2024, 23:58 | File Server | Successful login described in the assignment notes as unusual. | Potential suspicious account activity. |
| 24 Aug 2024, 00:04 | File Server | Unusual activity involving a bank account was recorded. | Requires examination of the original event details. |
| 24 Aug 2024, 00:58 | File Server | Logout process completed for the user. | Session activity recorded. |
| 26 Aug 2024, 08:30 | File Server | `README.txt` appeared on the user's desktop. | Potential ransomware-related indicator. |

## Network Traffic Observation

The assignment notes recorded a data transmission volume of 37,688,064,000 bytes involving IP address `142.250.74.206`.

The direction of traffic, destination and nature of the transmitted data have not yet been verified.

This observation alone does not confirm successful data exfiltration.

## Preliminary Assessment

The recorded events contain several indicators that warrant further investigation:

- A potentially malicious executable detected by antivirus software.
- Repeated external connection attempts followed by a successful router connection.
- Unusual file server login activity.
- A README file potentially associated with a ransomware incident.

The relationship between these events remains unconfirmed.

## Evidence Limitations

This timeline is preliminary and based on recorded assignment notes rather than independently verified raw log entries.

Further analysis is required to establish:

1. Whether the external IP address was malicious.
2. Which account or service was involved in the successful connection.
3. Whether the antivirus event was related to the later network activity.
4. Whether files were actually encrypted.
5. Whether data was successfully transferred outside the network.

## Conclusion

The available observations suggest possible suspicious network and file server activity, including indicators consistent with a potential ransomware incident.

However, the initial access method, attacker identity and extent of compromise cannot yet be conclusively established.
