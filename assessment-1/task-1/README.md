# Task 1 — Approaches to Vulnerability Identification

**Assignment:** Apply, Compare and Justify Reconnaissance, Footprinting and Vulnerability-Scanning Techniques for a Hospital Network Security Assessment  
**Student:** Sedhu Madhavan  
**Register number:** 192471037

## Scope and status

This is a report and execution plan for a fictional hospital scenario. Testing is restricted to a self-built, isolated lab. No production, hospital, campus, public, or third-party host is in scope. This repository does not contain evidence of completed scans; all sample counts below are explicitly illustrative and must be replaced with actual lab observations.

The lab inventory script performs a conservative Nmap service/version inventory only. It does not exploit vulnerabilities, attempt authentication, run vulnerability scripts, or scan a user-supplied arbitrary network. Run optional vulnerability scanners separately, only against the authorized lab addresses named in a completed RoE, with conservative settings and saved raw output.

## Included materials

- [`rules-of-engagement.md`](rules-of-engagement.md) — self-authorization template and boundaries.
- [`checklist.md`](checklist.md) — host and service configuration audit checklist.
- [`ground-truth-and-results.md`](ground-truth-and-results.md) — seeded truth-set template, sample calculations, comparison, and report conclusions.
- [`pipeline.sh`](pipeline.sh) — bounded lab inventory script.

## Required execution sequence

1. Build an isolated 4–6 VM network with no bridged adapter or route to production networks.
2. Record the exact private lab subnet, included hosts, time window, and point of contact in the RoE. Sign it before testing.
3. Plant and record a controlled set of known weaknesses as the ground truth. Keep the truth-set file separate from the tester's findings until scoring.
4. Perform the manual review and checklist review against the same targets; record evidence and timestamps.
5. Run `bash assessment-1/task-1/pipeline.sh` only after confirming the configured CIDR and the signed RoE. Review all results manually; scanner output is not proof by itself.
6. Preserve command output, tool versions, timestamps, and configuration as appendices. Calculate coverage and false-positive rates against the independently recorded truth set.
7. Replace every illustrative result in `ground-truth-and-results.md` with measured, evidence-backed results.

## Assessment approach

A checklist-based manual audit augmented by safe, repeatable service discovery and independently reviewed scanner findings is the recommended approach for this lab. It improves repeatability and coverage over ad hoc inspection, while human review is necessary for business context, false positives, and unsupported custom applications. No single approach guarantees that the assignment's missed-critical/high threshold is met; run complementary checks, reconcile all evidence, and state residual uncertainty.
