# Ransomware Investigation Methodology

## 1. Investigation Objective

The objective of this investigation is to analyse simulated cybersecurity logs and identify potential indicators of a ransomware incident within the Workplace Technologies network.

## 2. Data Sources

The investigation uses five log sources:

- Antivirus logs
- Firewall logs
- Router logs
- Network traffic logs
- File server logs

## 3. Investigation Approach

The investigation follows these steps:

1. Review antivirus logs to identify suspicious or quarantined files.
2. Examine firewall logs for unusual external connections.
3. Analyse router logs for repeated failed and successful connection attempts.
4. Review network traffic for unusual data transmission volumes.
5. Examine file server logs for unusual logins, file activity and possible ransomware indicators.
6. Correlate timestamps and relevant indicators across the five log sources.
7. Build a chronological incident timeline.
8. Document findings, limitations and recommendations.

## 4. Evidence Handling

All findings should be based on available log records and SQL query results.

Timestamps, IP addresses, usernames and event descriptions should be preserved accurately.

Potential indicators must not be treated as confirmed malicious activity without sufficient supporting evidence.

## 5. Investigation Limitations

This is an academic investigation using simulated cybersecurity data.

The available records may not establish the identity of an attacker, the initial compromise method or whether data was successfully exfiltrated.

Further validation is required before making definitive conclusions.

## 6. Expected Outcome

The investigation will produce:

- SQL investigation queries
- Evidence-based findings
- A chronological incident timeline
- A technical investigation report
- Security recommendations
