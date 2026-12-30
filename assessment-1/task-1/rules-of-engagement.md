# Rules of Engagement — SentryCare Lab Replica

> **Do not treat this template as authorization for any real hospital or third-party system.** Complete all bracketed fields and sign before testing. The scope must be a self-built, isolated lab owned by the student.

## Authorization record

- **Assessment:** ITA14 Assignment 1, Task 1 — vulnerability identification only
- **Authorized tester:** Sedhu Madhavan, Register number 192471037
- **System owner / authorizing person:** [Student lab owner name and signature]
- **Point of contact during test:** [Name and local contact method]
- **Authorization date:** [YYYY-MM-DD]
- **Approved test window and timezone:** [Start date/time] to [End date/time]
- **Lab platform and isolation method:** [VirtualBox/VMware; host-only/internal network; confirm no bridged adapter]
- **Approved lab subnet (CIDR):** [e.g. 192.168.56.0/24 — confirm it is private, dedicated, and not routed]
- **In-scope IP addresses and VM names:** [List each exact address and purpose]
- **Out-of-scope systems:** All systems not explicitly listed above, including the real SentryCare hospital, campus networks, internet hosts, neighbors' devices, cloud assets, and any diagnostic device not owned by the student.

## Permitted activities

- Passive documentation of the student's own lab configuration.
- Low-rate host/service inventory against only the listed lab addresses.
- Non-destructive configuration and patch-level inspection using accounts and systems owned by the student.
- Vulnerability scanning limited to the listed lab targets, with safe/non-exploit checks and conservative settings.
- Reviewing scanner findings and recording evidence without accessing or copying real personal or patient information.

## Prohibited activities

- Denial of service, stress/flood testing, destructive testing, exploitation, persistence, privilege escalation, credential guessing, password spraying, social engineering, or malware.
- Data exfiltration or collection of real patient, personal, or third-party data.
- Testing outside the listed IPs, time window, and techniques.
- Bridged networking or any path from the lab into a production, campus, public, or third-party network.
- Treating a scanner result as confirmed without manual validation.

## Stop conditions and handling

Stop immediately if traffic leaves the isolated lab, an out-of-scope system appears, a lab VM becomes unstable, unexpected sensitive data is encountered, or the point of contact requests a stop. Record the event and notify the point of contact. Store only synthetic lab evidence; restrict access to raw outputs and redact credentials or secrets before submission.

## Legal and policy basis

This is a self-authorization for systems owned and isolated by the student, not a claim that the Indian IT Act or CERT-In grants permission to scan. The Information Technology Act, 2000, including Sections 43 and 66, addresses unauthorized acts and associated consequences; it is not a blanket authorization clause. Sections 66B–66F concern specified offences and do not provide scanning permission. Written authorization from the owner and strict adherence to the scope are essential. CERT-In directions and reporting requirements are relevant to applicable entities and incidents; they do not authorize testing. Follow the institution's rules and applicable law, and seek instructor guidance if any legal applicability is unclear.

For this exercise, each in-scope activity is authorized by the lab owner's signed written authorization above, limited to the exact listed lab assets and approved window. Do not use this form for third-party systems.

## Sign-off (complete before testing)

- **Lab owner/student signature:** ______________________________
- **Date/time:** ______________________________
- **Instructor/observer (if required):** ______________________________
- **Date/time:** ______________________________
