# Task 8 Accuracy Results — Complete After Lab Collection

## Ground truth

Export independent VM configuration to `ground-truth.txt`. Keep that file separate
from scanner results until all findings are frozen.

## Formula

- Host true positive (TP): address is in ground truth and method maps it correctly.
- Host false positive (FP): method reports an address/host/segment not in ground truth.
- Host false negative (FN): ground truth host is missing from method output.
- Host coverage: TP / ground-truth host count.
- Host false-discovery proportion: FP / (TP + FP).

## Results table

| Method | Ground truth hosts | TP | FP | FN | Coverage | False-discovery proportion | Missing/extra/wrong-segment observations |
|---|---:|---:|---:|---:|---:|---:|---|
| Traceroute/mtr | TBD | TBD | TBD | TBD | TBD | TBD | TBD |
| Nmap | TBD | TBD | TBD | TBD | TBD | TBD | TBD |
| Passive | TBD | TBD | TBD | TBD | TBD | TBD | TBD |

## Reconciliation

For each host, record address, VM name, method evidence, ground-truth evidence,
and whether it is a TP, FP, or FN.
