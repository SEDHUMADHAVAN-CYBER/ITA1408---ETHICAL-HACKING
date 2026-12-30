# Lab Vulnerability-Identification Checklist

Use one copy per host. Record actual evidence (command/output path, screenshot ID, or configuration location), assessor, and timestamp. Use `Pass`, `Fail`, `Not Applicable`, or `Not Verified`; do not infer a pass from absence of a scanner alert.

## Host record

- VM/asset name:
- Lab IP:
- Role / operating system:
- Assessor and timestamp:
- Evidence directory:

## Host configuration and patching

- [ ] OS and version identified from the host.
- [ ] Installed security updates and patch date recorded.
- [ ] Unsupported/end-of-life OS or software identified.
- [ ] Unneeded services disabled or documented with owner and purpose.
- [ ] Host firewall enabled with rules appropriate to the lab role.
- [ ] Administrative accounts and remote administration exposure reviewed.
- [ ] Authentication policy and account lockout settings reviewed without guessing credentials.
- [ ] Security logging enabled and time synchronization configured.
- [ ] Sensitive sample data and secrets are synthetic; no production data is present.

## Network services and shares

- [ ] Listening ports mapped to expected services and business purpose.
- [ ] Service/product versions recorded and checked against vendor support/advisories.
- [ ] Cleartext protocols (for example FTP or HTTP) identified and risk documented.
- [ ] SSH/RDP exposure limited to intended lab peers and administration paths.
- [ ] SMB protocol version, signing configuration, guest access, and share permissions reviewed.
- [ ] File shares checked for overly broad read/write access using authorized lab accounts only.
- [ ] DNS recursion, zone-transfer policy, and exposed records reviewed safely within the lab.
- [ ] TLS certificate, protocol versions, and configuration reviewed where HTTPS is present.

## Web application (if in scope)

- [ ] Application and framework versions identified where available.
- [ ] HTTPS use and security-relevant response headers reviewed.
- [ ] Authentication/session configuration reviewed using test accounts.
- [ ] Default pages, debug mode, exposed backups, and directory listing reviewed.
- [ ] Automated findings manually checked against the exact application/version.
- [ ] No destructive input, data extraction, or exploitation performed.

## Evidence and disposition

- [ ] Finding has a unique ID, asset, evidence, impact, confidence, and recommended owner follow-up.
- [ ] CVSS version/vector and score recorded where enough evidence exists; otherwise marked pending.
- [ ] Potential false positives marked for human validation.
- [ ] Raw output preserved and sensitive material redacted.
- [ ] Finding cross-checked against the ground truth after the independent review is complete.

**Result:** Pass / Fail / Not Applicable / Not Verified  
**Evidence reference:**  
**Notes / follow-up:**
