# Technical Investigation Report
## Simulated Ransomware Incident – Workplace Technologies

**Project Type:** Academic Practical Assignment  
**Training Provider:** Comtech Training  
**Tools:** MySQL, SQL, CSV Log Analysis

## 1. Executive Summary

This investigation examines recorded cybersecurity events from a simulated Workplace Technologies network environment.

Five data sources were identified for analysis: antivirus, firewall, router, network traffic and file server logs.

The initial assignment notes describe suspicious external connection attempts, unusual file server login activity, a potentially malicious executable and the appearance of a README file.

These observations indicate potential security incidents that require further investigation. However, the available notes alone are insufficient to confirm the attacker's identity, the initial access method or the full extent of the compromise.

## 2. Scope of Investigation

The investigation focuses on:

- Identifying suspicious antivirus events.
- Reviewing external network connections.
- Examining repeated failed and successful connection attempts.
- Investigating unusual file server activity.
- Reviewing unusual network traffic volumes.
- Correlating events using their recorded timestamps.

## 3. Key Preliminary Findings

### 3.1 Antivirus Activity

The assignment notes record a critical antivirus event on CAM-PC-01 involving:

`Adobe-License-Key-Cracker.exe`

The event was recorded on 9 August 2024 at 15:27.

This file is considered a potential malware indicator. The original antivirus record must be reviewed to establish the exact detection classification and response.

### 3.2 External Network Connections

The firewall notes record external connection activity involving:

`142.250.74.206`

The router notes describe repeated failed connection attempts followed by a successful connection on 13 August 2024 at 03:11.

This activity warrants further investigation. The IP address cannot be classified as malicious based on the current notes alone.

### 3.3 Network Traffic

The assignment notes record a transmission volume of:

**37,688,064,000 bytes**

involving the IP address above.

Further analysis is needed to establish the source, destination, direction and contents of this traffic.

The volume alone does not prove data exfiltration.

### 3.4 File Server Activity

The recorded observations include:

- 23 August 2024, 23:58 – An unusual successful login.
- 24 August 2024, 00:04 – Unusual activity involving a bank account.
- 24 August 2024, 00:58 – Logout process completed.
- 26 August 2024, 08:30 – A file named `README.txt` appeared on a user's desktop.

The README file may be associated with ransomware activity. Its contents and the corresponding file server records need to be examined before confirming file encryption.

## 4. Preliminary Incident Assessment

The available observations suggest possible suspicious activity across multiple systems.

Potential areas of concern include:

- Suspicious executable detection.
- External network connection attempts.
- Unusual authentication activity.
- Unusual network traffic volume.
- A potentially ransomware-related README file.

The relationship between these events has not yet been established.

## 5. Recommendations

Based on the preliminary observations, the following actions are recommended:

1. Preserve original logs and relevant system evidence.
2. Review the antivirus detection details and quarantine records.
3. Investigate the external IP address using reliable threat intelligence sources.
4. Review firewall and router rules and authentication records.
5. Examine file server access logs and affected account activity.
6. Investigate the direction and destination of unusual network traffic.
7. Check affected systems for evidence of file modification or encryption.
8. Reset potentially compromised credentials and apply appropriate access controls if compromise is confirmed.

## 6. Investigation Limitations

This is an academic investigation based on a simulated scenario.

The report currently relies on observations recorded in the assignment notes. Raw CSV records, original SQL query outputs and supporting screenshots have not yet been independently verified.

Consequently, the findings are preliminary and should not be treated as a confirmed forensic conclusion.

## 7. Conclusion

The assignment provided an opportunity to practise SQL database management, cybersecurity log analysis and incident timeline development.

The recorded observations identify several events that could indicate a security incident involving the Workplace Technologies environment.

Additional evidence is required to determine the initial access method, the extent of any compromise and whether ransomware successfully encrypted files or data was exfiltrated.

## 8. Skills Demonstrated

- MySQL database creation and management.
- SQL data insertion and querying.
- MD5 hashing in an academic database exercise.
- Cybersecurity log analysis.
- Identification of potential indicators of compromise.
- Event correlation and timeline development.
- Technical reporting and security recommendations.
