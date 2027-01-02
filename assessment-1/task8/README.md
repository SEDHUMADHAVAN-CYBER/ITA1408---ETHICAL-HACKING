# Task 8 — Network Topology and Attack-Surface Mapping

**Assignment:** ITA14 Assignment 1 — SentryCare Lab Replica
**Student:** Sedhu Madhavan
**Register number:** 192471037

## 1. Scope and evidence status

The authorized scope is limited to one dedicated, isolated lab subnet. This repository did not contain a running VirtualBox/VMware lab or the required Nmap/traceroute tools at collection time, so no live lab scan was performed and no measured host map is invented here.

The evidence in this folder is:

- a lab-only collector that refuses to run until the exact authorized CIDR is entered;
- separate topology-diagram source files for each technique;
- an accuracy/ground-truth table to be completed from VM configuration;
- a safe command record and appendices-register template.

Before execution, complete the signed RoE and VM inventory. Use only the exact private lab CIDR and addresses. Do not run this kit against a real hospital or third-party network.

## 2. Ground-truth lab record

Record the virtual adapters and addresses here before testing. The example address plan below is a template, not observed evidence.

| Host | Example IP | OS/role | Expected network evidence | Virtual NIC |
|---|---:|---|---|---|
| Kali Linux attacker | 192.168.56.10 | Kali | Mapper source and Nmap/route source | Host-only or internal-only |
| Linux target | 192.168.56.20 | Linux; SSH, FTP, HTTP | `/24` host-only segment; known listener set | Host-only or internal-only |
| Windows Server/Desktop | 192.168.56.30 | Windows; SMB, RDP | `/24` host-only segment; known listener set | Host-only or internal-only |
| Web application VM | 192.168.56.40 | DVWA/Juice Shop; HTTP/HTTPS | `/24` host-only segment; web listener set | Host-only or internal-only |
| DNS/file-share VM | 192.168.56.50 | Linux/Windows; DNS, SMB | `/24` host-only segment; DNS/SMB listeners | Host-only or internal-only |

The host-only/internal network has no route to production. Export the VirtualBox/VMware network settings and VM IP configurations to `appendices/ground-truth.txt` after replacing the example plan.

## 3. Executing the mapping methods

Run:

```bash
bash assessment-1/task8/collect.sh assessment-1/task8/appendices
```

The script requires `nmap`, `traceroute` or `mtr`, and one passive capture tool. It prompts for the exact CIDR and does not accept an arbitrary network. Nmap host discovery and route trace use only the authorized `/24`.

Expected raw output:

- `traceroute.txt`, `mtr.txt`
- `nmap-discovery.txt`, `nmap-discovery.xml`, `nmap-os-traceroute.txt`, `nmap-os-traceroute.xml`
- `passive-tshark.txt` or `passive-tcpdump.txt`
- `commands.txt`

Nmap OS fingerprinting is best-effort and may require privileges. Record it as missing if the response set or privileges do not support an identification.

## 4. Technique diagrams

| Technique | Diagram source | Observation |
|---|---|---|
| A — traceroute/mtr | [`diagrams/traceroute-mtr.mmd`](diagrams/traceroute-mtr.mmd) | Routing hops and route reachability |
| B — Nmap topology/OS | [`diagrams/nmap-topology.mmd`](diagrams/nmap-topology.mmd) | Hosts, segment, service/OS inferences |
| C — Passive | [`diagrams/passive-mapping.mmd`](diagrams/passive-mapping.mmd) | Broadcasts and asset discovery |

These are executable Mermaid source diagrams. Keep the templates in place and replace labels with verified addresses from raw evidence.

## 5. Accuracy against ground truth

No live result is available, so measured values must not be reported as facts. Complete this table after the collector is run and the independent VM configuration is exported.

| Method | Expected hosts | Observed hosts | Missing hosts | Extra hosts | Wrong segment/route | ICMP sensitivity | Completeness | Accuracy result |
|---|---:|---:|---|---|---|---|---|---|
| Traceroute/mtr | 5 | _TBD_ | _TBD_ | _TBD_ | _TBD_ | High for trace assumptions | _TBD_ | _TBD_ |
| Nmap topology/OS fingerprint | 5 | _TBD_ | _TBD_ | _TBD_ | _TBD_ | Medium; host discovery and route tracer may depend on ICMP | _TBD_ | _TBD_ |
| Passive capture/asset inventory | 5 | _TBD_ | _TBD_ | _TBD_ | _TBD_ | Low/none for capture of allowed local broadcasts | _TBD_ | _TBD_ |

For a host, use `TP`, `FP`, or `FN` only after service and address evidence agree with the VM configuration. An extra or wrong-segment result is a false positive for the map. Count host coverage as `confirmed hosts / 5` and record the formula in the appendix notes.

## 6. Technique comparison

| Dimension | Traceroute/mtr | Nmap topology/OS | Passive capture |
|---|---|---|---|
| Completeness | Limited: shows the route to active, responsive targets and may stop at the local gateway; does not enumerate services or idle hosts reliably | Strong for a bounded range, responsive hosts, and service inventory; OS results are probabilistic | Best for hosts that originate local traffic, but misses quiet/offline hosts and protocols not captured |
| Stealth | Low-to-medium: injects probe traffic and can create visible route logs | Low-to-medium: active probes are detectable and increase traffic | High: observes already-present traffic, but capture itself may require elevated privileges |
| ICMP dependence | High for classic traceroute probes | Variable: `-sn` can use ARP on an Ethernet LAN, while route and OS checks have different probe behavior; ICMP-filtered remote routes reduce hop detail | None for link-local capture; missed traffic can occur independently of ICMP |
| Update effort | Re-run after routing or host changes | Re-run discovery and inventory; retain host state separately | Continuous or repeated capture after reboots/change; renew capture windows and inventory joins |
| Main error source | Timeouts/TTL, unequal route paths, NAT, and access-control filtering | Firewall filtering, timeouts, virtualization, OS-fingerprint ambiguity | Capture position, short capture window, quiet hosts, encrypted or switched traffic |

## 7. ICMP-blocked accuracy and fallbacks

- **Traceroute/mtr:** traceroute hops become incomplete where UDP/ICMP probes are dropped; the local segment may still appear, but later routers and target boundaries are unreliable.
- **Fallback:** use TCP or UDP traceroute variants within scope, inspect the VM routing table and virtual-network topology, and combine results with Nmap ARP/host discovery plus a bounded service scan.
- **Nmap topology/OS:** `-O` may lose probes, OS response signatures may be ambiguous, and `--traceroute` may show fewer routes. ICMP firewall blocking is less harmful on the lab's local Ethernet when Nmap can use ARP, but remote and route-only detail suffers.
- **Fallback:** use `nmap -sn -PR` for local ARP discovery and service-specific TCP/UDP discovery. In VM host-only/internal networks, verify every host against DHCP lease data, ARP/neighbour tables, hypervisor inventory, and VM NIC settings.
- **Passive mapping:** ICMP blocking has little direct effect on broadcast capture, but a host that does not emit traffic is still not discovered.
- **Fallback:** trigger bounded traffic only under the RoE, such as authorized DHCP/DNS/SMB/service inventory events, or use hypervisor inventory and DHCP/ARP tables.

## 8. Attack-surface ranking

Ranking method: exposure rank is based on protocol reachability, authentication boundary, internet-facing analog, and data sensitivity. Do not rank a diagnostic device reachable on the management segment as "patient-portal exposure" unless VM/network evidence proves that path.

Complete from the Nmap `-sV` and configuration evidence. The most accurate map should identify actual listeners, not merely expected ports.

| Rank | Example service | Example lab host | Exposure | Evidence required | Why it ranks here |
|---:|---|---|---|---|---|
| 1 | HTTPS patient portal | 192.168.56.40 | Entire lab segment / externally reachable analog | `tcp/443` listener and virtual-network reachability | Highest user/session and protected-data impact |
| 2 | HTTP patient portal | 192.168.56.40 | Entire lab segment | `tcp/80` listener; redirection/TLS evidence | Cleartext or missing-redirect exposure |
| 3 | RDP/SMB | 192.168.56.30 | Management segment | Listener evidence and host route | High-impact administrative/file services |
| 4 | SSH | 192.168.56.20 | Management/host-only segment | Listener and authentication method | Remote administration; authentication required |
| 5 | DNS | 192.168.56.50 | Lab segment | UDP/TCP/53 listener and test policy | Name resolution; abuse may affect other assets |
| 6 | FTP | 192.168.56.20 | Lab segment | TCP/21 listener and transfer policy | Cleartext risk if plain FTP is used |

The example addresses and ranks are templates. Replace or remove rows based on measured listener results.

## 9. Justified mapping technique

The justified primary method for this lab is **Nmap topology plus ARP/local host discovery, with passive capture and VM ground-truth reconciliation**. Nmap provides repeatable range coverage and route context; local ARP discovery is dependable on a host-only Ethernet segment; OS and service results provide asset context. Passive capture supplies a low-intrusion cross-check and catches local broadcasts, while the hypervisor configuration and VM NIC records provide ground truth.

Traceroute/mtr is the secondary route-validation method, not the primary inventory. Passive mapping is the stealth cross-check and change detector, not a complete enumeration method.

## 10. Raw evidence and handoff

The raw appendices register is in [`appendices/README.md`](appendices/README.md). It records commands, outputs, timestamps, reviewers, and validation. Do not include credentials or real patient data.
