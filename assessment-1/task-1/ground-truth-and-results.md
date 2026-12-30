# Ground Truth, Results, and Method Comparison

## Important status note

The numbers in the worked example below are **illustrative only**. No virtual lab was available in this repository, and no scans or host reviews have been run. Use the tables as a calculation example, then replace them with independently documented results from your own isolated lab. Do not submit sample numbers as measured results.

## Seeded truth-set template

Before testing, record the weaknesses intentionally configured on lab VMs. Use synthetic data and non-production credentials. Keep this table hidden from assessors until each method's findings are frozen.

| ID | Example seeded condition | Host / evidence expected | Severity to evaluate |
|---|---|---|---|
| GT-01 | Unsupported or overdue OS/security patch level | Linux or Windows VM; installed version and vendor lifecycle evidence | High/Critical only if supported by impact and applicable scoring |
| GT-02 | Deliberately outdated network service version | Linux VM; service inventory plus vendor advisory confirmation | Score after exact version and exposure are verified |
| GT-03 | Unnecessary cleartext service enabled | Linux VM; listener and configuration evidence | Context-dependent |
| GT-04 | SMB guest access or overly broad share permissions | File-share VM; authorized configuration review | Context-dependent |
| GT-05 | SMB signing or protocol hardening misconfiguration | Windows/file-share VM; configuration evidence | Context-dependent |
| GT-06 | DNS recursion or zone-transfer policy misconfiguration | DNS VM; safe configuration review within lab | Context-dependent |
| GT-07 | Web application security misconfiguration (for example debug mode or missing security control) | DVWA/Juice Shop lab VM; non-destructive review | Context-dependent |
| GT-08 | TLS configuration weakness or expired/self-signed lab certificate | Web VM; TLS configuration evidence | Context-dependent |

Adapt this set to actual seeded conditions and document exact versions/configuration in a separate truth-set record. Do not deliberately introduce a weakness on a system reachable outside the isolated lab.

## Illustrative scored results — replace after testing

Worked example assumes eight seeded conditions. A true positive (TP) is a finding correctly matched to a seeded condition; false positive (FP) is a reported finding not confirmed in scope; false negative (FN) is a seeded condition the method missed. Multiple alerts for one condition count once after deduplication.

| Approach | TP | FP | FN | Seeded coverage TP/8 | False-positive rate FP/(TP+FP) | Example elapsed time |
|---|---:|---:|---:|---:|---:|---|
| Manual/ad hoc review | 4 | 1 | 4 | 50% | 20.0% | 4 h |
| Checklist-based manual audit | 6 | 1 | 2 | 75% | 14.3% | 6 h |
| Automated pipeline plus human triage | 6 | 2 | 2 | 75% | 25.0% | 1 h scan + 2 h triage |

Calculations for this example: manual coverage = 4/8 × 100 = 50%; checklist coverage = 6/8 × 100 = 75%; automated coverage = 6/8 × 100 = 75%. False-positive rate here means false discovery proportion, FP/(TP+FP): 1/5 = 20%; 1/7 ≈ 14.3%; 2/8 = 25%. State this denominator explicitly; some references use “false-positive rate” for FP/(FP+TN), which requires a defensible count of all negative test cases. Do not mix the definitions.

**Actual measured results:** [Replace the example table with observed counts, measured duration, evidence references, and the formula used.]

## Comparison

| Dimension | Manual/ad hoc review | Checklist-based manual audit | Automated pipeline |
|---|---|---|---|
| Coverage | Depends heavily on assessor memory; inconsistent and easy to miss less-visible hosts/settings | Better breadth for checklist items; still limited to checklist quality and reviewer skill | Repeatable discovery and known signatures can cover many hosts quickly; may miss unsupported, custom, or context-dependent issues |
| Speed | Slow across multiple hosts; low setup overhead | Slower per host but reduces omissions | Fast execution after setup; triage and validation still take time |
| Repeatability | Low; process and notes vary | Medium/high when same checklist and evidence standard are reused | High for fixed versions/configuration; results still vary with scanner database and target state |
| Documentation effort | Often high after the fact | Moderate; checklist captures evidence as work proceeds | Raw output is easy to save; mapping, deduplication, verification, and risk context require human effort |
| Skill required | High host-specific knowledge | Moderate security and configuration knowledge | Moderate tool operation plus high skill to validate and prioritize results |
| Main limitation | No systematic control against omissions | Cannot cover conditions absent from checklist | Signatures and configuration checks do not understand every custom application or business context |

## Vulnerability assessment vs. penetration test vs. security audit

| Activity | Goal and depth | Typical output | Fit to this task |
|---|---|---|---|
| Vulnerability assessment | Identify, validate non-destructively, and prioritize weaknesses; breadth over exploitation | Asset/finding register, evidence, severity/CVSS, limitations, remediation priorities | All three identification approaches are methods used within the assessment |
| Penetration test | Demonstrate exploitability and potential impact through controlled exploitation | Attack paths, proof-of-impact, and test narrative | Out of scope: exploitation and impact demonstration are prohibited |
| Security audit | Determine conformity with policies, controls, or a framework using evidence and defined criteria | Control-by-control compliance/conformity report and exceptions | Checklist review overlaps with audit practice, but this assignment's main output is a vulnerability assessment, not an assurance opinion |

## Custom in-house application limitation

An automated scanner may not have a signature for a custom application, may misidentify its framework, or may not understand its intended authorization and data flows. A clean scan therefore does **not** prove the application is secure. Corrective measure: identify the owner and architecture; add a documented application-specific checklist and threat-informed manual review; use approved test accounts and non-destructive tests in the isolated lab; validate inputs and access-control behavior without extracting data; and add confirmed issues to regression tests or future scanner checks. Record coverage gaps and residual risk.

## Prioritization and justified choice

Prioritize confirmed findings using CVSS (state version, vector, and assumptions) together with actual asset exposure, exploit preconditions, data sensitivity, and business impact. CVSS is a severity aid, not a substitute for hospital context; do not assign a precise score without enough evidence. Mark uncertain findings as provisional and request validation.

For this lab, use checklist-led manual review plus safe automated inventory/scanning and human verification. Ad hoc review alone is not repeatable; automation alone cannot assess custom behavior or context. The combined approach provides better evidence and reproducibility, but its limits remain the quality of the checklist, scanner signatures, target inventory, and available time. To address the assignment's missed-critical/high limit, reconcile each seeded item against evidence, run complementary host/configuration and scanner checks, and explicitly report unresolved gaps rather than claiming a guarantee.

## Raw output appendix register

| Appendix ID | Tool/version and exact safe command/config | Target(s) | Date/time | File path | Reviewer / validation |
|---|---|---|---|---|---|
| A-1 | [Fill in] | [In-scope lab IPs only] | [Fill in] | [Fill in] | [Fill in] |
| A-2 | [Fill in] | [In-scope lab IPs only] | [Fill in] | [Fill in] | [Fill in] |

Do not include live secrets, credentials, or personal/medical data in appendices.
