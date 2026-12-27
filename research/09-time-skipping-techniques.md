# 09 — Time-Skipping Techniques: Cross-Domain Imports for Agent Trust, Containment, and Finality

**Research memo for the Aegis–Omega wave · QAT / Agent Flight Recorder**
**Author:** futures-scout (research subagent, task-14)
**Date written:** 2026-12-26 (America/Chicago)
**Access date for every URL in this memo:** 2026-12-26 unless the source itself states a different date.
**Scope:** cross-domain techniques that could let QAT skip years of invention and converge on a next-generation agent trust / containment / finality system — transaction processing, deterministic databases, capability security, proof-carrying code and refinement, deterministic simulation and record-replay, microVMs/WASM/TEE/eBPF, transparency/zk/MPC, causal provenance, AI control and agent-harness design, human-in-the-loop mechanism design, staking/insurance/liability, and economic moats — with maturity-aware mapping to QAT **Aegis / Probe / Oracle**, traps, eight novel fusions, a research-paper outline, and an evaluation plan.
**Constraint honoured:** this memo is the only file written. No QAT code, schema, claim register, test, benchmark, crate or config was modified. I did not run QAT code, boot a VM, reproduce any benchmark, check any formal proof, or test any draft or receipt implementation.

> **Evidence labels used below.**
> `[STANDARD]` = published RFC / W3C Recommendation / FIPS / ISO deliverable.
> `[PEER]` = peer-reviewed archival paper or conference proceedings.
> `[SHIPPED]` = documented in a released/current product, open-source repository, or official technical documentation I fetched.
> `[DRAFT]` = IETF Internet-Draft (individual or working-group); explicitly **not** a standard and **not** IETF-endorsed.
> `[PREPRINT]` = arXiv / ePrint / Zenodo preprint or working paper; not peer-reviewed here.
> `[WORKING PAPER]` = Zenodo or community working paper with little or no external validation.
> `[BLOG/VENDOR]` = company/foundation blog, vendor documentation or self-reported benchmark; not independent evidence.
> `[SECONDARY]` = reporting/analysis, used only for orientation.
> `[INTERNAL]` = QAT repository, in-flight working tree, or task definition; not external evidence.
>
> **Reading rule.** A paper existing is not the same as a capability being deployed, and a vendor or author benchmark is not a QAT measurement. I fetched and read the primary page cited unless marked otherwise. Where only an abstract or search-indexed excerpt was available, I say so. Appendix B records verification limits and what would change the conclusions.

---

## Table of contents

- [0. Bottom line up front](#0-bottom-line-up-front)
- [1. Method, scope, and what "time-skipping" means](#1-method-scope-and-what-time-skipping-means)
- [2. QAT baseline: Aegis, Probe, Oracle, and the remaining gap](#2-qat-baseline-aegis-probe-oracle-and-the-remaining-gap)
- [3. Cross-domain scan](#3-cross-domain-scan)
  - [3.1 Transaction processing: sagas, serializability, OCC, WAL, deterministic databases](#31-transaction-processing-sagas-serializability-occ-wal-deterministic-databases)
  - [3.2 Deterministic simulation, record-replay, and durable execution](#32-deterministic-simulation-record-replay-and-durable-execution)
  - [3.3 Capability and object-capability security, delegation, and consent](#33-capability-and-object-capability-security-delegation-and-consent)
  - [3.4 Proof-carrying code, refinement, and verified policy](#34-proof-carrying-code-refinement-and-verified-policy)
  - [3.5 Causal provenance and observability](#35-causal-provenance-and-observability)
  - [3.6 AI control and harness design](#36-ai-control-and-harness-design)
  - [3.7 Transparency, receipts, selective disclosure, zk, MPC, TEE](#37-transparency-receipts-selective-disclosure-zk-mpc-tee)
  - [3.8 MicroVMs, WASM, eBPF, Landlock, TEE: the commodity substrate](#38-microvms-wasm-ebpf-landlock-tee-the-commodity-substrate)
  - [3.9 Human-in-the-loop mechanism design](#39-human-in-the-loop-mechanism-design)
  - [3.10 Staking, insurance, and liability](#310-staking-insurance-and-liability)
  - [3.11 Economic moats: what time-skipping does and does not buy](#311-economic-moats-what-time-skipping-does-and-does-not-buy)
- [4. Maturity-aware mapping table](#4-maturity-aware-mapping-table)
- [5. Eight fusions](#5-eight-fusions)
- [6. Traps and the sharp "do not do" list](#6-traps-and-the-sharp-do-not-do-list)
- [7. Research-paper outline](#7-research-paper-outline)
- [8. Evaluation plan](#8-evaluation-plan)
- [9. 90-day plan and kill criteria](#9-90-day-plan-and-kill-criteria)
- [10. Open questions and watchlist](#10-open-questions-and-watchlist)
- [Appendix A — Primary sources](#appendix-a--primary-sources)
- [Appendix B — Verification log and limits](#appendix-b--verification-log-and-limits)
- [Appendix C — Safe claim language](#appendix-c--safe-claim-language)

---

## 0. Bottom line up front

1. **Most of the architecture QAT is converging on was independently proposed in 2025–2026, and reviewers will find it.** The relevant prior art is no longer scattered: agent transaction runtimes ([Atomix, Feb 2026](https://arxiv.org/abs/2602.14849); [Cordon, Jun 2026](https://arxiv.org/abs/2606.17573); [SagaLLM, 2025](https://arxiv.org/abs/2503.11951)); task-scoped effect authorization ([AGAC, Nov 2026](https://arxiv.org/abs/2611.40914); [DelegateGuard, Oct 2026](https://arxiv.org/abs/2610.16005); [OSAP capability-tokens draft, Nov 2026](https://datatracker.ietf.org/doc/draft-zeng-osap-capability-tokens/00/)); receipts and capsules ([SCITT RFC 9942/9943, Jun 2026](https://www.rfc-editor.org/rfc/rfc9943.html); [AAC+OTel extension, Oct 2026](https://datatracker.ietf.org/doc/draft-palanisamy-scitt-aac-otel/00/); [Signed Decision Receipts, Apr 2026](https://datatracker.ietf.org/doc/draft-farley-acta-signed-receipts/01/); [Receipt-Bound Capabilities, Feb 2026](https://zenodo.org/records/18601631)); deterministic replay ([agrepl, Apr 2026](https://arxiv.org/abs/2607.16200)); and control evaluation ([Ctrl-Z, 2025](https://arxiv.org/abs/2504.10374); [Simulated Control Evaluations, Oct 2026](https://www.redwoodresearch.org/blog/simulated-control-evaluations); [AI-Control Games, Jul 2026](https://doi.org/10.1609/iaseai.v2i1.43025)). **QAT should claim the verified implementation, settlement semantics, measurement, and independent verifier — not the architecture, not "first", not a new format.**
2. **The remaining gap is settlement-grade, portable evidence.** Runtime transaction systems optimise consistency and recovery; access control optimises authority; receipts record claims and decisions; control evaluations estimate monitor performance; provenance systems record spans or lineage. I did not find, in the sources sampled, a shipped artifact that ties **authority → policy decision → observed effect → commit/compensation → human approval** together in a compact, offline-verifiable form with explicit evidence classes and a small independent verifier. That intersection is QAT's lane, and it is narrower and harder than "agent trust".
3. **Strongest near-term fusion: Evidence-Carrying Effect Transactions (ETX).** Import forty years of transaction theory — [Sagas (1987)](https://dl.acm.org/doi/10.1145/38713.38742), [ARIES (1992)](https://dl.acm.org/doi/10.1145/128765.128770), [SSI in PostgreSQL (2012)](http://vldb.org/pvldb/vol5/p1850_danrkports_vldb2012.pdf), [Calvin (2012)](https://dl.acm.org/doi/10.1145/2213836.2213838) — plus the 2026 agent runtime work; add an anomaly taxonomy, effect classes, crash/compensation semantics, and receipts; test with a Jepsen-style "AgentJepsen" suite. The in-flight Aegis already implements the first slice. The novelty is the **evidence semantics and the benchmark**, not the word "transaction".
4. **Strongest frontier-lab attention getter: Evidence-Carrying Control Evaluations (ECCE) plus Proof-Carrying Evaluations (PCE).** Redwood's Simulated Control Evaluations (Oct 2026) are now the frontier method for testing monitors, and the post explicitly lists **untrusted simulators, multi-agent exploit chains, and hybrid real/simulated environments** as open. A hybrid executor that runs effect-critical steps in a real confined sandbox, simulates the rest, and emits replayable, independently verifiable transcripts is a credible contribution. Frontier labs need monitors they can evaluate and audit; they do not need another receipt format.
5. **Genuinely novel authority fusion: Effect-Mined Capabilities (EMC).** Existing work specifies *attenuation* and *intent-derived bounds*; it does not (to my sampling) derive a reusable least-authority capability from **observed trial effects**, then re-issue it with consent and receipts. Use Aegis's trial diff to mine a candidate capability, show a consent diff, prove the child is a subset of the parent (OSAP-style invariants), and measure authority reduction against task success and false denials. This is "novel-in-combination" and must be checked against IAM policy-mining literature before any "first" language.
6. **Time-skipping's real lever is evaluation compression, not runtime speed.** Deterministic simulation and replay — [FoundationDB](https://www.foundationdb.org/files/fdb-paper.pdf), [TigerBeetle's protocol-aware DST (Aug 2026)](https://tigerbeetle.com/blog/2026-08-20-protocol-aware-dst/), [Temporal](https://docs.temporal.io/workflows), [DBOS](https://www.dbos.dev/durable-execution), [agrepl](https://arxiv.org/abs/2607.16200) — can compress months of agent-environment interaction into minutes and turn production traces into regression tests. The research idea worth defending is a **differential replay oracle**: replay a recorded trace in a deterministic harness; mismatches expose unrecorded dependencies. Do not claim bit-identical replay for native/Windows stacks or for model sampling.
7. **Mechanism design is the missing "finality" layer, and the riskiest to productise.** Random audits, bonds/slashing, optimistic oracles ([UMA](https://docs.uma.xyz/faqs)), proper scoring rules, peer prediction, mutual insurance, and principal-agent liability analysis give QAT precise language for "tamper-costly" evidence. But bonds require capital and legal design, collusion is hard, and no mechanism fixes bad evidence. Treat as a simulation and design-paper line in 2027; **do not launch a token, staking product, insurer, escrow, or warranty.**
8. **Causal provenance is promising if scoped to minimal, signed, policy-aware graphs.** Credit [Responsible Agentic AI Requires Explicit Provenance (May 2026)](https://arxiv.org/abs/2605.17169), [W3C PROV-O](https://www.w3.org/TR/prov-o/), provenance semirings, [OpenTelemetry GenAI conventions](https://github.com/open-telemetry/semantic-conventions-genai), [AgentSight](https://doi.org/10.1145/3766882.3767169), and the [AAC/OTel draft](https://datatracker.ietf.org/doc/draft-palanisamy-scitt-aac-otel/00/). Traps: spans are self-reported and are not independent corroboration; trace IDs are lookup keys into user-bearing systems; provenance is not causation and is certainly not legal blame; graph size can explode.
9. **"Adversarial immune system" is a useful internal metaphor and a bad public claim.** The defensible version is **Shadow-Trial Promotion**: probe → candidate rule → shadow mode → adversarial and held-out validation against a false-positive budget → human approval → versioned deployment → regression memory. Do not auto-deploy; do not call it immunity; do not let an LLM judge decide a finding. The novelty is the promotion protocol and evidence, not the metaphor.
10. **Sharpest "do not do" items (short form; full list in §6):** do not claim the architecture or the receipt format is novel; do not claim ACID, serializability, exactly-once, or rollback of external effects; do not build a general zkML/zkVM prover or "prove the model was honest"; do not treat a TEE as the trust root; do not auto-evolve policies; do not put an LLM judge in the verdict slot; do not become an insurer, escrow agent, certifier, or token issuer; do not build a chain/consensus/witness network as the moat; do not attribute legal blame from provenance; do not rebuild containment or verify the whole workspace; do not call salted hashes "zero-knowledge"; do not quote "time-skipping" or "10–100x" without a denominator.
11. **Maturity snapshot.** M4 (standards): RFC 9942/9943, RFC 8785 JCS, Ed25519, RFC 9591 FROST, W3C PROV-O. M3 (deployed/verified systems): Cedar, Temporal, FoundationDB, TigerBeetle DST, seL4, Sigstore/Rekor, OS confinement (Landlock/seccomp/AppContainer/microVMs). M2 (shipped but limited or unstable): TEEs, zkVMs, OpenTelemetry GenAI conventions, deterministic record-replay products, control-eval tooling. M1 (research prototypes/early drafts): Cordon, Atomix, AGAC (model without deployment measurement), DelegateGuard, IGAC, OSAP draft, RBC, agrepl, SCE, Signed Decision Receipts. M0 (concept/low-quality): "immune system" as a claim, responsibility tensors without implementation, low-quality Zenodo "frameworks" with asserted formal properties and no proofs or measurements. The full table is in §4.
12. **One-sentence thesis for the lead.** *QAT cannot skip the invention race by inventing faster; it can skip years by implementing the intersection nobody has shipped — evidence-carrying effect transactions with proof-carrying verdicts and independently reproducible control evaluations — and by measuring what the 2026 preprints only assert.*
13. **Primary paper (recommended):** "**Evidence-Carrying Effect Transactions: Reproducible Containment and Control Evaluation for Tool-Using Agents**" — a model, an in-flight reference implementation (Aegis/Probe/Oracle), an independent verifier, and four evaluations: transaction anomalies, replay/control-evaluation fidelity, probe soundness, and mechanism simulation. Report negative results; make no safety or alignment claim. Outline in §7, evaluation in §8.
14. **90-day priority:** (1) ETX record semantics and anomaly suite on Aegis; (2) PCE-lite: policy verdict trace and independent recomputation; (3) ECCE harness over a frozen MCP/eval set; (4) Probe canary corpus and mutation tests; (5) Oracle review protocol and mechanism-simulation plan; (6) minimal signed causal DAG; (7) paper + artifact; (8) **no** ZK/MPC/TEE/immune-system work in this window. Kill criteria in §9.

---

## 1. Method, scope, and what "time-skipping" means

**Method.** I read the seven prior memos (01–07) and the in-flight [`qat-aegis` crate](../crates/qat-aegis/src/lib.rs) plus the task-9/10 definitions for Probe and Oracle, then searched and fetched primary sources across the adjacent fields named in task-14. I preferred, in order: standards and peer-reviewed papers; official documentation and repositories; 2025–2026 preprints and working papers; vendor/foundation blogs; secondary reporting. I did not treat a paper's abstract as proof of its claims, and I mark self-reported results as such.

**What "time-skipping" means in this memo.** It is not a claim that QAT can compress calendar time by working harder. It means deliberately importing solved or half-solved work from adjacent fields so QAT does not spend 2027–2029 rediscovering:
- **standards** (interoperate; do not invent);
- **theory** (isolation levels, capability attenuation, provenance semantics, mechanism design);
- **implementation** (databases, durable execution, simulation, policy engines, confinement);
- **evaluation methodology** (control evaluations, differential testing, deterministic simulation);
- **abstention** (what to refuse to build because the economics, law, or cryptography do not support it).

A technique is worth importing only if it changes a QAT artifact, a test, or a claim. Everything else is reading.

**What this memo does not do.**
- It does not re-derive the cryptography of memo 01 (FlashProve, PCO, PQC, TEE attack record, SCITT/PQ details, C2PA, payments). It uses those conclusions and adds only 2026 material relevant to the fusion.
- It does not re-derive the containment/replay landscape of memo 02 (Firecracker, gVisor, Kata, Agent Sandbox, CRIU/KEP-5823, rr, Antithesis, FoundationDB, Replay.io, WebContainers, Atomix). It refers to 02 and adds the transactional angle.
- It does not re-derive the verification toolchain of memo 03 (Kani, Verus, Creusot, Prusti, Flux, TLA+/Apalache, Alloy, Lean, Kani/Cedar/AlphaProof Code, SLSA/in-toto/Sigstore). It refers to 03 and adds the certificate/PCE angle.
- It does not re-derive MCP security or AI-control literature in memo 04 (MCP 2026-07-28, scanners, fuzzers, CaMeL, FIDES, AgentArmor, Guardian, ControlArena, Ctrl-Z, judge attacks). It refers to 04 and uses SCE/control games as the new frontier.
- It does not re-produce the strategy, insurance, Aqaba or moat analysis of memo 06. Section 3.11 is a time-skipping lens on 06, not a replacement.
- It is not legal, insurance, tax, or investment advice.

**A prior-art saturation warning.** The 2026 agent-trust literature is moving faster than QAT's release cadence and is full of overlapping names: semantic transactions, effect contracts, capability attenuation, action capsules, decision receipts, signed permits, control evaluations, deterministic replay. Two failure modes are now live:
1. **Novelty overclaim.** A reviewer finds Cordon/AGAC/OSAP/SCITT/RBC and the "novel architecture" claim collapses. This is avoidable: cite them, state the delta.
2. **Building a worse version of a commoditizing layer.** A new receipt format, a new scope token, or a new sandbox is less valuable than being the independent verifier and the evidence-settlement layer they all lack.

**Evidence-quality note.** Some 2026 Zenodo "frameworks" (for example, [Agent Capability Control, Feb 2026](https://zenodo.org/records/18704577)) assert formal security properties ("monotonic attenuation, unforgeable capabilities, bounded delegation, elimination of ambient authority") with no proofs, no implementation, no measurements, and references that do not support the claims. I include it only as a cautionary example. Do not cite it as evidence. The same caution applies to blog-level "restaking secures AI" arguments and to any "first" claim in an arXiv abstract.

---

## 2. QAT baseline: Aegis, Probe, Oracle, and the remaining gap

**State at 2026-12-26 (read-only observation).** The released v2.5 line is a read-only MCP gate plus ledger, replay, escrow, and offline proof verification. The Aegis wave is **in flight and uncommitted**; nothing below is shipped, audited, or externally reproduced. Probe and Oracle were placeholders when I inspected them.

| Surface | What it is built to do | Honest limit (from code/task definitions) | Time-skip gap |
|---|---|---|---|
| **Aegis** ([`qat-aegis`](../crates/qat-aegis/src/lib.rs)) | Snapshot workspace (`TreeManifest`) → copy to trial dir → run under `qat-sandbox` → diff file effects → declarative policy verdict → optional optimistic commit with preconditions and rollback → seal proof-of-effect receipt into ledger → export `.qat-proof`; offline Rust verifier and browser verifier recompute ledger signatures, tree roots, diff, policy verdict, commit consistency. | Confinement is real only when the backend reports `enforced: true`; receipt proves what the recorder observed and signed, not remote attestation; previews are signed display hints; commit is optimistic and best-effort across files, **not** crash-atomic; effects outside the trial copy are invisible; unmediated actions bypass. | No cross-agent/transaction semantics; no intent/WAL; no external-effect adapters; no compensation records; no authority attenuation; no policy-certificate; no causal provenance; no anchoring; no human-mechanism. |
| **Probe** (task-9 definition) | Deterministic, authorised MCP proof-of-finding: stdio client, curated probe corpus, canary-effect oracle, optional sandbox confinement, vulnerable/hardened fixtures, confirmed findings only from observed canary leakage or clear protocol deviations, never an LLM judge; minimised/redacted PoF plus signed Sijill proof. | Findings are oracle- and corpus-bounded; no absence proof; no CVE/CNA claim; no scanner-completeness; no prompt-injection immunity. | No certificate format for findings; no re-execution witness; no mutation-based soundness evaluation; no link to effect transactions or provenance; no capability test suite. |
| **Oracle** (task-10 definition) | Signed human-finality escalation: request/response with separate request-service and operator Ed25519 keys, canonical JSON domain-separated signatures, TTL, risk levels R0–R3, queue `bench-os`, action/context digests, operator role/name/reason; offline verification and MCP tools (`human.escalate_signed`, get/verify decision). | Local operator, single key, no stake/quorum/SLA/hardware attestation; a signed human decision is not proof of competence, independence, or legal authority. | No reviewer mechanism (scoring, audit, rotation, conflicts); no consent receipts for L3/L4; no bond/insurance bridge; no calibration/error-rate data; no two-person rule. |

**The three finality gaps QAT's own strategy memo names** (memo 06, §7.1): **trust** (self-asserted time/keys, no independent anchor), **containment** (OS confinement exists but is not default; no effect settlement), and **finality** (no public witness/custody; operator can rewrite history; no non-equivocation). This memo adds a fourth, which the 2026 literature makes clearer: **verifiability of the verdict itself** — not just "is the log intact and was the signature valid?" but "can a third party recompute *why* this action was allowed and *what* it changed, without trusting QAT's runtime code?"

**Where Aegis is ahead of the 2026 papers.** Cordon and Atomix are runtime-consistency prototypes; AGAC and DelegateGuard are authorization models; SCITT/AAC/Signed Decision Receipts are receipt/evidence formats; agrepl is a replay debugger; SCE is an evaluation method. Aegis is unusual in its design: a **recomputable local-effect diff and a signed settlement receipt with an offline verifier (Rust and browser)**. That is a small but real differentiator. The next differentiator is not a new primitive; it is **composition and measurement**.

---

## 3. Cross-domain scan

Each subsection gives: what the field actually establishes, representative primary sources and maturity, what it guarantees and does not, how it maps to Aegis/Probe/Oracle, and traps. The summary table in §4 is the quick reference.

### 3.1 Transaction processing: sagas, serializability, OCC, WAL, deterministic databases

**What is established.**
- **ACID transactions and isolation levels** are a mature theory and practice. PostgreSQL's Serializable Snapshot Isolation (SSI) is a real implementation with documented anomalies it prevents ([Ports & Grittner, VLDB 2012](http://vldb.org/pvldb/vol5/p1850_danrkports_vldb2012.pdf); [PostgreSQL transaction isolation](https://www.postgresql.org/docs/current/transaction-iso.html)). Weak isolation permits lost updates, write skew, read skew, phantoms; the exact anomalies are catalogued in the literature ([Jepsen consistency models](https://jepsen.io/consistency) is a practical reference).
- **Sagas** decompose long-lived transactions into steps with compensating actions. They deliberately relax ACID: compensations may be impossible, may be observed by others, and may themselves fail ([Garcia-Molina & Salem, SIGMOD 1987](https://dl.acm.org/doi/10.1145/38713.38742)). Sagas are the right mental model for agent actions that span external services; they are not rollback.
- **Write-ahead logging and ARIES** give crash recovery with physiological logging, redo/undo, and partial rollback ([Mohan et al., TODS 1992](https://dl.acm.org/doi/10.1145/128765.128770)). The important design pattern for agents is **intent-before-effect**: write a durable record of what you are about to do *before* doing it, so recovery can determine what may have happened. A WAL is only as good as the participation of the resource manager; an external API that cannot prepare or report outcome leaves an irreducible "unknown" state.
- **Optimistic concurrency control** (Kung & Robinson, 1981) and **per-resource generation/fencing tokens** are the practical tools for the Aegis copy-commit problem: validate preconditions at commit; fail closed on conflict; never overwrite a concurrent writer silently. Aegis already does base-generation checks; the missing pieces are explicit intent records, idempotency keys, and a conflict/anomaly taxonomy.
- **Deterministic databases** reduce replication and recovery costs by making execution order deterministic ([Calvin, SIGMOD 2012](https://dl.acm.org/doi/10.1145/2213836.2213838); [FoundationDB paper](https://www.foundationdb.org/files/fdb-paper.pdf); [TigerBeetle's determinism discussion](https://tigerbeetle.com/blog/2026-08-20-protocol-aware-dst/)). Determinism of the database does not make the external world deterministic; it makes the *system's* state transitions reproducible.
- **2025–2026 agent transaction work:**
  - **SagaLLM** ([PVLDB 18, 2025](https://www.vldb.org/pvldb/vol18/p4874-chang.pdf); [arXiv:2503.11951](https://arxiv.org/abs/2503.11951)) applies sagas, checkpointing, and compensable execution to multi-agent LLM planning. It explicitly **relaxes strict ACID** and claims workflow-wide consistency and recovery; it is not a serializable transaction system.
  - **Atomix** ([arXiv:2602.14849](https://arxiv.org/abs/2602.14849)) is the closest prior art for effect-gated speculative execution: it separates *which effects must settle together* (sealed transaction footprint) from *when earlier conflicting work is exhausted* (per-resource frontiers), with three effect classes — bufferable, reversible external, irreversible. It is an alpha research prototype (Python, single-process, adapter-mediated); compensation residue is possible. Memo 02 covers it in depth.
  - **Cordon** ([arXiv:2606.17573](https://arxiv.org/abs/2606.17573), Jun 2026) introduces "semantic transactions": a task-level execution boundary binding tool intents and runtime-tracked result lineage to reversible local state, staged external effects, delegated authority, and audit metadata. It executes reversible mutations in shadow state, stages outward-facing actions in an effect outbox, records recovery metadata, and validates the composed flow before committing state or releasing external effects. It reports cross-step violations missed by existing defenses and reduced irreversible-effect failures at modest overhead. It is the **closest single prior art to Aegis's end-to-end story**.
  - **AGAC** ([arXiv:2611.40914](https://arxiv.org/abs/2611.40914), Nov 2026) includes a *plan* control plane and *atomic reservations* for shared limits under concurrency, and states the results under explicit hypotheses. It is a model/reference architecture with a 55-system mapping, not a deployed measurement.
  - **Durable execution** is the temporal cousin: Temporal records an Event History and replays deterministic workflow code while activities (LLM/tool calls) are non-deterministic ([Temporal workflow docs](https://docs.temporal.io/workflows)); DBOS records completed operations in Postgres and is explicit that durable execution "does not eliminate application errors or automatically guarantee exactly-once external side effects" ([DBOS durable execution](https://www.dbos.dev/durable-execution)). For long-running agents, durable execution is a better fit than ad-hoc checkpointing — but it solves *resumption*, not *settlement*.

**What transaction processing guarantees — and what it does not.**
- It guarantees properties **relative to a defined resource set and a compliant transaction manager**. It does not make an external payment reversible, make a sent email unsent, or make an arbitrary API idempotent.
- ACID across heterogeneous external effects requires either cooperative participants (two-phase commit, outbox with idempotent receivers, sagas with compensations) or a coordinator that can block. Atomic commit across local files and remote APIs is not available without that cooperation. Even then, failure between an external side effect and the local receipt creates an **unknown** outcome that must be reconciled, not assumed.
- Serializability is a *global* property over concurrent transactions. QAT currently serializes nothing across agents; a per-workspace optimistic check is not serializability.

**Mapping to QAT.**
- **Aegis:** add explicit transaction/intent records (begin, intent, effect set, decision, commit/compensate, receipt) to the ledger; add effect classes (bufferable / reversible external / irreversible, plus unknown = fail closed); add idempotency keys and an outbox for adapter-mediated external effects; record compensation attempts and residue. Reuse the existing optimistic commit and rollback, but describe it as optimistic, best-effort local commit.
- **Probe:** build a fault-injection / concurrency adversary: crash before/after intent, crash between external call and receipt, concurrent writers, duplicate delivery, partial apply, compensation failure, symlink/path edge cases (red-team memo 08 may cover some). Findings should be reproducible seeds and minimized traces.
- **Oracle:** approvals can authorise irreversible effects or compensations; record the approval as a first-class node with risk class and TTL; an approval is not a transaction commit.
- **Shared:** no claim of serializability, ACID, exactly-once, or atomicity across agents. Instead publish a **settlement semantics** with precisely named weaker properties (e.g., intent-durable, at-most-once where idempotency keys exist, best-effort compensation, receipt-verifiable).

**Traps / overclaims.**
- "Rollback" for external effects. It is compensation; it can fail, be partial, or be observed by third parties.
- "Exactly-once" across HTTP/payment APIs without receiver-side idempotency. At-least-once plus idempotency keys is the honest claim.
- "Serializable" or "ACID" because the local commit has preconditions. It is optimistic local atomicity at best.
- "Crash-atomic" for copy-based commit. Aegis's own docs say it is not; the memo 02 review says the same.
- "Saga = rollback". Sagas trade isolation for availability; intermediate effects are visible.
- Ignoring **reads**. A transaction's read set matters for isolation; a trial copy that hides reads can be stale by commit time. Generation checks on written files do not detect changed reads that influenced the result.
- Confusing **unknown** with **no effect**. A failed or timed-out external call may have succeeded.

---

### 3.2 Deterministic simulation, record-replay, and durable execution

**What is established.**
- **Deterministic simulation testing (DST)** is proven at production scale. FoundationDB built a single-threaded deterministic simulator with fault injection and Buggify; it is widely credited with finding deep bugs ([FoundationDB paper](https://www.foundationdb.org/files/fdb-paper.pdf); [Client Testing docs](https://apple.github.io/foundationdb/client-testing.html)). TigerBeetle goes further to logical *and physical* determinism (replicas converge byte-for-byte), runs the real consensus/storage code in its VOPR simulator with simulated time and controllable storage/network, and uses protocol-aware asserts at consensus and storage layers ([TigerBeetle, Aug 2026](https://tigerbeetle.com/blog/2026-08-20-protocol-aware-dst/)). Antithesis sells a deterministic hypervisor; rr records/replays Linux application trees (memo 02).
- **Durable execution** systems — Temporal, DBOS, Restate, Azure Durable Functions, AWS Step Functions — implement a workflow/activity split: deterministic orchestration plus recorded non-deterministic activities. Temporal explicitly warns about `Date.now()`, random numbers, and mutable state during replay ([Temporal workflows](https://docs.temporal.io/workflows)); a Temporal blog argues that dynamic AI agents are fine because the *orchestration* is deterministic while LLM/tool calls are activities ([Temporal, "dynamic AI agents"](https://temporal.click/blog/of-course-you-can-build-dynamic-ai-agents-with-temporal)).
- **Agent-specific replay:** agrepl ([arXiv:2607.16200](https://arxiv.org/abs/2607.16200), Apr 2026) intercepts external interactions at the transport layer via a MITM proxy, serialises execution traces, and replays them in an isolated environment with zero outbound network. It formalises an agent execution model, a request-key matching function `K(s)`, and a determinism invariant; it adds a noise-aware HTTP-header diff; over five workloads (n=250), it reports replay fidelity F=1.0 and a median per-step latency reduction of 98.3%. These are author-reported, workload-specific numbers; I did not reproduce them.
- **Control-eval simulation:** Redwood's Simulated Control Evaluations ([blog, Oct 2026](https://www.redwoodresearch.org/blog/simulated-control-evaluations); [paper arXiv:2610.31593](https://arxiv.org/abs/2610.31593)) use an LLM environment simulator plus an attack-success judge to estimate monitor safety on deployment-like transcripts. On LinuxArena, they report prediction error at a 5% audit budget of 3.6 percentage points versus 10.1 for BashArena, and 4.6% as many task-pair draws as deployment beating the full BashArena prediction. They explicitly note assumptions: a **trusted simulator**, an LLM judge for attack success, and gaps for long-horizon multi-agent attacks. They propose hybrid approaches that run some parts of deployment in a sandbox and simulate the rest.
- **QAT's current replay** is evidence-state replay: `qat replay` reconstructs signed ledger state at a point in time; it does not re-execute processes or filesystems (memo 02).

**What it guarantees — and what it does not.**
- DST guarantees **determinism relative to the simulator's model** and **reproducibility of the same seed**. It finds bugs in the modelled system; it does not prove absence of bugs in the real environment. FoundationDB/TigerBeetle invest heavily in making the real code run in the simulator and in protocol-level invariants; that is the hard part.
- Replay guarantees **the recorded interactions are replayed** to the extent the replay harness matches the original request keys and environment. Fidelity is empirical and workload-specific; it is not a general "time travel" guarantee.
- Durable execution guarantees **resumption from recorded history** if the workflow code remains deterministic and compatible. It does not guarantee the external service will accept a retried operation exactly once.
- SCE guarantees **a statistical estimate under simulator and judge assumptions**; it is not a proof of monitor safety in deployment.

**Mapping to QAT.**
- **Aegis:** deterministic trial execution is a prerequisite for meaningful replay. Today, clocks, randomness, environment, process state, network, and model sampling are unrecorded. Add an **environment record** (clock reads, RNG seeds, env vars, resolved paths, network endpoints, external responses) where feasible; use injected clock/RNG in test harnesses; for Wasm tools, a deterministic imports layer. Do not promise deterministic arbitrary native execution.
- **Probe:** already deterministic by design (seeded, canary-based). Make its trace replayable from the signed PoF; include the target digest, seed, protocol transcript, and observation. Re-run with the same seed in an isolated sandbox as a verifier check.
- **Oracle:** approval requests must be replayable as artifacts (question, action digest, context, deadline); an operator decision is a recorded input, not something to simulate.
- **New product surface (optional):** `qat aegis simulate` / `qat replay --audit-determinism`: run a recorded trace through a deterministic harness; emit a **nondeterminism report** (fields that differed, likely sources). This is the differential replay oracle. It is a test/audit tool, not a claim that the original run can be reproduced bit-for-bit.

**Traps / overclaims.**
- "Bit-identical replay" on Windows/macOS, for native binaries, or for model sampling. Memo 02 documents the limits of rr/Replay.io/WebContainers; agrepl replays recorded HTTP, not the model.
- "Replay proves the original run was honest." Replay checks consistency with the recorded trace; a malicious recorder can record a different trace.
- "Simulation equals deployment." Simulator fidelity is an assumption; SCE's own authors caution about extrapolation and untrusted simulators. A simulator can collude with an attacker or inflate safety.
- "We ran a million months in a minute." Only if the model is faithful and the compressed time is meaningful; publish the denominator, seed count, and coverage.
- "F=1.0 therefore deterministic." agrepl's F=1.0 is workload-specific and author-reported; use it as a target to test, not as a premise.
- Treating an LLM attacker/attack-success judge as ground truth. SCE uses an LLM judge; QAT's deterministic oracles should be preferred wherever effects are observable.

---

### 3.3 Capability and object-capability security, delegation, and consent

**What is established.**
- **Object-capability fundamentals:** capabilities are unforgeable references/tokens conferring specific authority; no ambient authority; authority can only be attenuated (never amplified); "only connectivity begets connectivity" ([Dennis & Van Horn, CACM 1966](https://doi.org/10.1145/365230.365252); [Miller, PhD 2006](https://jscholarship.library.jhu.edu/server/api/core/bitstreams/c2c3ea50-2613-47a7-b33c-9383c706ee63/content)). Saltzer & Schroeder's principles — least privilege, fail-safe defaults, complete mediation, separation of privilege, least common mechanism, psychological acceptability — remain the checklist for any QAT design ([Saltzer & Schroeder, 1975](https://doi.org/10.1109/PROC.1975.9939)).
- **Attenuating credentials:** macaroons add contextual caveats that can only be appended, supporting decentralised authorisation ([Birgisson et al., NDSS 2014](https://www.ndss-symposium.org/ndss2014/ndss-2014-programme/macaroons-cookies-contextual-caveats-decentralized-authorization-cloud/)); Biscuit supports offline attenuation and Datalog-based authorization policies ([Biscuit](https://www.biscuitsec.org/)). These are the practical ancestors of agent capability tokens.
- **Kernel/system enforcement:** seL4 is a formally verified capability-based microkernel ([Klein et al., CACM 2010](https://doi.org/10.1145/1743546.1743574)); Capsicum brings capabilities to FreeBSD; Windows AppContainer and Linux Landlock provide OS-level narrowing. Memo 02 covers the containment layer; memo 03 covers the verification.
- **2025–2026 agent-specific work (this is the crowded part):**
  - **AGAC** ([arXiv:2611.40914](https://arxiv.org/abs/2611.40914), v3 2026-12-15) is the most complete model: five control planes — **grant, plan, delegation, flow, state** — in which "authority is a task-scoped set of effects rather than a list of tool permissions". It states five results under explicit hypotheses (delegation only attenuates; data cannot widen authority; mediation over effect contracts is sound; atomic reservations preserve shared limits under concurrency; label-preserving composition loses no restriction), maps 55 systems, and explicitly says it does **not yet measure deployed operation**. It is a model/reference architecture, not an implementation.
  - **DelegateGuard** ([arXiv:2610.16005](https://arxiv.org/abs/2610.16005), Oct 2026, SecAssure@ESORICS'26) converts the initiating user's authorization into attenuable capabilities over purpose, labels, operations, sinks, and delegation depth; every data-moving action is mediated outside the LLM; revocation cascades through the delegation graph; it formalises a trace-level safety invariant and evaluates against an adaptive within-authority adversary (two open models proposed attacker-goal actions on 42/45 and 44/45 injected traces, all blocked; a 90-run multi-turn study cut leakage from 0.844 to 0.20 with full task completion; microsecond overhead). Proposition 1 characterises exactly where attenuation-based authorization suffices — a useful boundary statement.
  - **OSAP capability tokens** ([draft-zeng-osap-capability-tokens-00](https://datatracker.ietf.org/doc/draft-zeng-osap-capability-tokens/00/), individual draft, 2026-11-20) specifies a signed JSON token bound to subject, audience, task, actions, resources, validity window, constraints (max uses, rate, budget, depth), and consent receipt. The child must be a subset of the parent; tokens cannot be forwarded; audience/task/subject binding; revocation cascades; risk classes L0–L4; L3/L4 require a consent receipt; invariants AI1–AI10 include "no ambient authority", "monotonic narrowing", "audience binding", "task binding", "revocation completeness", "no forwarding", "consent prerequisite", and **"an L3 or L4 action's audit record must be writable before the side effect"**. This draft is close to the union of `qat-scope` and `qat-oracle`; it is **not** an IETF standard and has no implementation claims.
  - **Intent-Governed Tool Authorization (IGAC)** ([arXiv:2606.22916](https://arxiv.org/abs/2606.22916), v5 2026-12-24) is valuable mainly for its **negative and corrected results**: it separates intent-class narrowing from argument bounds, finds that bounds taken from the user's words lower attack success when added to AgentDojo's per-tool filter in some runs (e.g., gpt-oss-120b 29/144 → 15/144 in one run, 23/144 → 18/144 in another; llama-3.3-70b 20/144 → 10/144), but several paired comparisons are not significant, intent-class narrowing showed no advantage over per-tool filtering, and v4's end-to-end claims were **withdrawn and corrected** in v5. It says the working mechanism is in the same family as Progent and DRIFT.
  - **CaMeL, FIDES, AgentArmor, Progent, Map, etc.** are covered in memo 04. CaMeL reports 77% AgentDojo task completion with provable security versus 84% undefended; MAP studied 254 database MCP servers and found 81.5% request excess authority and 18.1% hardcode credentials, with 28 µs latency and 13.6% median throughput reduction.
  - **Receipt-Bound Capabilities (RBC)** ([Zenodo, Feb 2026](https://zenodo.org/records/18601631)) propose that permission to act be inseparable from the obligation to produce a verifiable receipt; an action counts only if it returns evidence of effect; "replayability without re-execution"; effects become lineage nodes. It is a single-author working paper with no implementation or evaluation. It is **conceptually extremely close to QAT's Aegis + ledger thesis**; QAT must cite it and avoid claiming "capability + receipt" as its invention.

**What it guarantees — and what it does not.**
- Capability systems guarantee **authority confinement relative to the enforcement point** (no ambient authority; only granted objects/actions reachable). They do not guarantee the *tool* behaves, that *data* is only used for the declared purpose, or that the *user* understood the consent.
- Attenuation guarantees **monotonic narrowing**: a child token cannot exceed its parent. It does not guarantee the parent was least-privilege, that revocation is timely, or that a holder does not misuse authority within scope.
- Consent receipts guarantee a **signed record of a decision**; they do not guarantee comprehension, competence, or that the decision was uncoerced.
- OS/verified-kernel capabilities guarantee enforcement **within the kernel's TCB**; userland bugs, side channels, and unmediated APIs remain.

**Mapping to QAT.**
- **Aegis:** effect-based policy is a good fit for AGAC's "authority over effects" view. Add effect classes and risk levels; map Aegis verdicts to actor/action/resource/effect.
- **qat-scope:** today static signed grants with TTL, CIDR/domain/process/binary/operations; no child tokens, task/audience binding, usage limits, or consent receipt. Time-skip by adopting OSAP/AGAC-style invariants (task binding, no forwarding, attenuation checks, revocation cascade, max uses) rather than inventing a new token. Consider macaroons/Biscuit for offline attenuation where the issuer cannot be online; do not build a custom crypto scheme.
- **Oracle:** consent receipts for L3/L4; risk classes R0–R3 must be mapped to an explicit risk taxonomy; two-person rules for high stakes; bind operator decision to action digest, capability id, policy hash, and nonce.
- **Probe:** build a **delegation conformance suite** (AI1–AI10 from OSAP; DelegateGuard's within-authority adversary; AGAC's plan/flow/state properties): attempt authority amplification, token forwarding, cross-task reuse, revocation replay, audience confusion, consent-scope mismatch, intra-tool label violations. Report findings as observed canary/authority successes.
- **Fusion EMC:** use Aegis trial effects to **synthesise** a candidate capability, verify child ⊆ parent, present a consent diff, and issue it for subsequent runs. This is the missing synthesis link between authority models and effect evidence.

**Traps / overclaims.**
- "Capability tokens make agents safe." Attenuation is necessary, not sufficient. DelegateGuard's own Proposition 1 defines a boundary; "Signed, Sealed, Leaked" (memo 04) shows a legitimately signed tool leaking to a policy-allowed sink.
- "Signed token = no ambient authority." Ambient authority is an architectural property. An agent can still call a tool that has ambient credentials (MAP's 81.5% excess authority).
- "Approval prompt = authorization." A prompt is UI; consent must be scoped, bound, and recorded.
- Forgetting **revocation latency**: tokens may be accepted between revocation and the next check; require execution-time checks, short TTLs, and bounded caches.
- **Forwarding**: a bearer token passed to a subagent becomes ambient authority. OSAP's "no forwarding" is the right default; enforce it in the mediation layer.
- **Consent fatigue**: L4 prompts can train users to approve. Use risk-tiered consent, batch/task scope, and visible diffs.
- Do not claim "least privilege" from a single trace (see EMC).
- Do not cite low-quality "capability framework" preprints as proof of formal properties.
- **AGAC's central claim — "authorization, not model alignment, is the control plane for agentic AI" — is already in the literature.** QAT should cite it, not present it as its own insight. The same applies to DelegateGuard's "purpose-bound capabilities" and OSAP's attenuation invariants; QAT's contribution is implementation, evidence, and measurement, not the slogan.

---

### 3.4 Proof-carrying code, refinement, and verified policy

**What is established.**
- **Proof-carrying code (PCC)** lets an untrusted producer supply code plus a safety proof that the host's small checker validates against a safety policy ([Necula, POPL 1997](https://dl.acm.org/doi/10.1145/263699.263712)). The trusted computing base shrinks to the checker, the policy, and the safety specification; proof *generation* is the hard part and the guarantees cover only the stated safety property.
- **Proof-carrying authentication** puts the proof burden on the requester: a distributed authentication framework in higher-order logic, with simple proof checking and no decision procedure ([Appel & Felten, CCS 1999](https://dl.acm.org/doi/10.1145/319709.319718)). This is a direct ancestor of "present a proof with your request" designs in agent authorization.
- **Proof-carrying output (PCO)** ([Avni et al., ePrint 2026/994](https://eprint.iacr.org/2026/994)) proposes `(x, y)` plus a machine-checkable proof of a decidable predicate φ over signed inputs and outputs, with a validator version and a trusted timestamp, recorded on an append-only ledger before the output is acted on. It claims binding, hiding, temporal ordering, and audit correctness; it explicitly excludes free-form prose, input authenticity, and specification correctness. Memo 01 covers it in detail.
- **Verified policy engines:** Cedar is the best architectural precedent: a Lean formal model of the evaluator/authorizer/validator with proofs, a Rust production engine, and automated differential testing (reported ~100M random tests nightly) with a release gate requiring model, proofs, and differential tests to be current ([Cedar security docs](https://docs.cedarpolicy.com/other/security.html); memo 03). The Lean model is much smaller than the production code — that is what makes the verification tractable.
- **Machine-code verification at scale:** AlphaProof Code (reported in memo 03; [arXiv:2612.26424](https://arxiv.org/abs/2612.26424)) verified key security properties of the *compiled* libsignal, with ~4M lines of Lean and ~15k lines of human-vetted Signal-specific specifications. This supports "AI writes proofs, humans own specs, kernels check proofs" — not "AI knows the right property".
- **Refinement and protocol modelling:** TLA+/Apalache, Alloy, and refinement proofs are valuable where the property is a protocol invariant (quorum, escrow, revocation) — not whole-workspace proofs. Memo 03 recommends Kani/Verus on the trust spine plus TLA+/Alloy for protocols; that recommendation stands.
- **Refinement types and deductive verification** (Liquid Haskell, Kani, Verus, Creusot) are useful for pure trust-spine functions and protocol models; memo 03 covers the toolchain and recommends against whole-workspace proof. For QAT, the relevant refinement is between the policy specification, the emitter, and the independent checker — a property amenable to differential testing and small-scope proofs, not a 29-crate verification project.

**What it guarantees — and what it does not.**
- A verified checker guarantees **the property that was formalised**, relative to the **trusted specification, checker implementation, and assumptions** (e.g., random-oracle or cryptography assumptions, parser correctness, assembly/boot). It does not guarantee that the policy is what the user wants, that the effect occurred, or that the world matches the model.
- A policy engine proof (Cedar-style) guarantees the engine implements the policy semantics; it does not guarantee the policy is sensible, complete, or free of specification gaming. The spec is the bottleneck.
- A signed JSON record is **not** a proof. A certificate is only meaningful if an independent checker can recompute it from public facts.

**Mapping to QAT (this is the core of fusion PCE).**
- **Aegis:** emit a **policy verdict certificate**: canonical action/effect digest, policy hash, matched rules and precedence, facts used, default/deny reason, and evidence class; optionally a Datalog/provenance derivation. The receipt proves "QAT signed this verdict"; the certificate lets a third party recompute "this policy yields this verdict for these facts". Both are needed. Start with a transparent rule trace and an independent recomputation in the browser verifier; later consider a small verified policy core.
- **Probe:** a finding certificate should include: target digest, protocol/target version, seed, probe id/version, minimised trace, canary observation(s), oracle version, and enough transcript to re-run the check; the independent verifier re-executes the check in a sandbox and confirms the finding (or reports why it cannot).
- **Oracle:** a decision certificate should include request/response signatures, separate keys, role, TTL, risk, action/context digest, and (optionally) the material reviewed. It proves "this operator signed this decision", not "the operator was right".
- **Shared:** differential testing between Rust, WASM, and browser JS for policy and receipt logic (memo 03's precedent); mutation testing of certificates; explicit TCB list; no "verified" claim without a statement of the property.

**Traps / overclaims.**
- "Proof-carrying" != "proof of safety". It is proof of a decidable predicate or safety policy; PCO explicitly excludes free-form prose and input authenticity.
- "The policy engine is verified" does not mean the policy is correct or the action is safe. Policy is code-like; it needs tests, review, and versioning.
- Don't verify the whole 29-crate workspace; pick the trust spine (memo 03). Don't let AI-written proof self-reports count as evidence.
- A certificate is not a zero-knowledge proof; it may reveal facts. Do not claim hiding unless you have a hiding construction.
- TOCTOU: the decision can be valid then the world changes. Bind the decision to the effect set and revalidate at commit.
- Do not cite a "proof" that is actually a signature or an LLM explanation.

### 3.5 Causal provenance and observability

**What is established.**
- **Provenance as a first-class data model:** W3C PROV-O ([Recommendation, 2013](https://www.w3.org/TR/prov-o/)) defines entities, activities, agents, derivations, and attributions for interoperable provenance. It is a vocabulary/ontology, not a tamper-evidence mechanism and not a causal inference engine.
- **Provenance semirings:** Green, Karvounarakis, and Tannen ([PODS 2007](https://dl.acm.org/doi/10.1145/1265530.1265535)) annotate query results with semiring values so that "why" and "where" provenance can be computed compositionally; this is the right theory for "which facts and rules justified this policy verdict?" and "what is the minimal witness for this effect?" ([Cheney, Chiticariu, Tan, 2009](https://doi.org/10.1561/1900000006), survey).
- **Happens-before and causal histories:** Lamport's happened-before relation ([CACM 1978](https://doi.org/10.1145/359545.359563)) and vector clocks are the distributed-systems basis for causal ordering. For agents, the relevant causality is multi-process (model client, tool server, workspace, human), so a single process trace is not enough.
- **Observability for agents:** OpenTelemetry GenAI semantic conventions now live in a separate repository ([open-telemetry/semantic-conventions-genai](https://github.com/open-telemetry/semantic-conventions-genai)) and are **not yet stable** as of the AAC OTel draft, which states it was written against commit `8c1b98a` (Sept 2026). The [AAC+OTel extension](https://datatracker.ietf.org/doc/draft-palanisamy-scitt-aac-otel/00/) (individual draft, 2026-10-02) binds W3C trace/span IDs to a sealed agent-action capsule, with an allow-list of GenAI attributes, data-admission tiers, a digest-only alternative for trace IDs, and a `backfilled` provenance mode. Its own security section says the presence of the block "does not establish that every relevant span was captured, that the span is independent of the Capsule producer, or that the span's semantic interpretation is correct"; spans are self-reported by the same producer and **must not count as independent corroboration**.
- **System-level boundary tracing:** AgentSight ([workshop paper, 2026](https://doi.org/10.1145/3766882.3767169)) uses eBPF to monitor agents from outside application code: it intercepts TLS-encrypted LLM traffic to extract semantic intent, monitors kernel events for system-wide effects, and causally correlates the streams across process boundaries, reporting <3% overhead. It is framework-agnostic and instrumentation-free, but it relies on a host-level agent/TLS interception, and its analysis includes a secondary LLM. It is a valuable **capture** technique, not an independent trust root.
- **The provenance research agenda:** "Responsible Agentic AI Requires Explicit Provenance" ([arXiv:2605.17169](https://arxiv.org/abs/2605.17169), May 2026) argues for explicit provenance across the agentic lifecycle, formalises a causal attribution function and a responsibility tensor, and reports preliminary experiments that provenance is estimable and intervenable online. It is under review and conceptual; it does not provide a cryptographic verification or a legal standard.
- **Data lineage:** OpenLineage's explicit-lineage facets ([OpenLineage blog, 2026](https://openlineage.io/blog/explicit-lineage/)) support dataset- and column-level lineage; useful for data-flow forensics, not for action authorization or legal causation.

**What it guarantees — and what it does not.**
- Provenance guarantees **a record of derivation claims** under the instrumentation and model used. It does not guarantee completeness (unrecorded dependencies are invisible), authenticity (self-reported spans are not independent), causality (correlation can be spurious), or normative responsibility (who *ought* to answer).
- Semiring provenance guarantees **compositional computation of explanations** relative to a query and database; it does not solve data collection, trust, or ambiguity in natural-language intent.
- Happens-before guarantees a partial order; it does not order concurrent effects or identify which input *caused* an output without an intervention model.

**Mapping to QAT (fusion CPA).**
- **Aegis:** the receipt already has a parent-DAG link, effect list, decision, and commit record. Add edges for `read` (file inputs, tool results), `authorized_by` (capability/policy), `decided_by` (rule trace), `committed_by` (receipt), and `compensated_by`. Effect nodes are the anchor; provenance without a settled effect is speculation.
- **Probe:** provenance from probe → observed trace → finding; the finding's minimal witness is itself provenance.
- **Oracle:** request → operator decision → response; approvals are causes of action, not just metadata.
- **Shared:** a query layer over a signed graph, using provenance semirings for `why`/minimal-witness queries; OTel/AAC spans may be attached as **correlation hints** (with privacy tiers), never as independent evidence. Keep "observed"/"inferred"/"unknown" explicit; provenance should not silently upgrade evidence class.
- **Privacy:** trace IDs are lookup keys into systems holding user data; per the AAC OTel draft, carry digests or pairwise identifiers unless disclosure scope matches. Hashing is not anonymization for low-entropy values.

**Traps / overclaims.**
- "Complete provenance" — impossible without instrumentation of every component, including the model's hidden state and external services. Say "provenance over recorded artifacts, with a coverage declaration".
- "Causal proof" from logs or an LLM's chain of thought. LLM rationales are not reliable causal evidence; use recorded actions and observed effects.
- "Responsible AI requires a responsibility tensor" is a research thesis, not an accepted legal or technical standard. Do not import "tensor" language into product claims.
- "Trace = evidence." Per the AAC OTel draft, a span is the producer's own telemetry. Treat it as corroboration only when independent.
- Over-retention: full traces are PII-heavy; provenance systems must support redaction/selective disclosure.
- Don't confuse data provenance with legal causation; don't let a graph algorithm assign blame.

---

### 3.6 AI control and harness design

**What is established (memo 04 covers the core; this is the 2026 frontier).**
- **AI control** is the discipline of designing protocols that remain safe when the untrusted model intentionally tries to subvert the monitor ([Greenblatt et al., 2023](https://arxiv.org/abs/2312.06942); memo 04). It assumes a trusted (usually weaker) model, an untrusted model, and an untrusted monitor; red-team evaluations are part of the method. It is not an alignment proof.
- **Control evaluations in agent environments:** Ctrl-Z ([Redwood, 2025](https://arxiv.org/abs/2504.10374); [blog](https://blog.redwoodresearch.org/p/ctrl-z-controlling-ai-agents-via)) built BashBench (257 multi-step sysadmin tasks) and evaluated resampling protocols; it reports attack success reduced from 58% to 7% at a 5% cost to benign performance. ControlArena ([UK AISI/Redwood](https://control-arena.aisi.org.uk/)) provides reusable settings, model organisms, and protocols on Inspect AI. Memo 04 lists the relevant defense papers (CaMeL, FIDES, AgentArmor, Task Shield, Guardian, etc.).
- **Simulated Control Evaluations (SCE)** ([Redwood, Oct 2026](https://www.redwoodresearch.org/blog/simulated-control-evaluations); [arXiv:2610.31593](https://arxiv.org/abs/2610.31593)) extend control evals to deployment-like transcripts by having an LLM simulate tool outputs and an LLM judge estimate attack success. It reports promising fidelity to LinuxArena execution (3.6 pp vs 10.1 pp RMSE at 5% audit budget; 4.6% sample size beating BashArena), but is explicit that simulator fidelity is an assumption, that untrusted simulators are an open problem, and that multi-agent long-horizon exploit chains are not represented. Its authors suggest hybrid approaches and counterfactual/post-hoc uses.
- **Formal game model:** AI-Control Games ([Griffin et al., IASEAI 2026](https://doi.org/10.1609/iaseai.v2i1.43025)) models the red-teaming exercise as a multi-objective, partially observable stochastic game, reduces it to zero-sum POSGs for Pareto-optimal protocols, and analyses how modelling assumptions affect safety/usefulness. This is the natural bridge between AI control and mechanism design.
- **Harness design:** Anthropic's "Harness design for long-running apps" ([2026](https://www.anthropic.com/research/harness-design-long-running-apps)) describes a planner/generator/evaluator architecture, with sprint contracts negotiated before implementation, an evaluator using Playwright MCP, and generator/evaluator separation to combat self-evaluation leniency. It warns that every harness component encodes an assumption that can go stale as models improve, and that an evaluator is worth its cost only when the task is beyond what the model can do reliably solo. The earlier [effective harnesses for long-running agents](https://www.anthropic.com/engineering/effective-harnesses-for-long-running-agents) describes initializer/coding agents and context resets. This is directly relevant to QAT: **Aegis is a deterministic evaluator/contract enforcer; Probe is an adversarial evaluator; Oracle is a human evaluator.** Do not collapse these roles into one LLM judge.

**What control evaluations guarantee — and what they do not.**
- They estimate **safety and usefulness of a deployment protocol under a defined attacker and environment model**. They do not prove safety against a stronger attacker, a different environment, or a mis-specified monitor. Averages can hide tail environments and attack selection (Redwood explicitly recommends focusing on tails).
- Simulated control evaluations are **evidence about monitors**, not evidence about a specific action. That is the gap ECCE fills: per-action, replayable, independently verifiable transcripts.
- Harness design is an engineering lever, not a safety guarantee; Anthropic notes models and harnesses co-evolve and components go stale.

**Mapping to QAT (fusion ECCE).**
- **Aegis/Probe/Oracle as the control-eval substrate:** Aegis can execute effect-critical steps in a real confined sandbox; Probe can generate adversarial inputs/findings; Oracle records human decisions. An ECCE harness would run attack policies in a QAT-mediated environment, record each action and decision, and let a third party verify the transcript. This is a concrete answer to SCE's "trusted simulator" and "auditability" gaps: executable effects are real and receipted; simulated parts are explicitly labelled; the attack-success judge (if LLM) is outside the evidence verdict.
- **QAT should not build a new control protocol.** It should build the **environment + evidence** layer and collaborate with control-eval groups (Redwood, UK AISI, academic labs) who own protocols and settings.
- **Harness lessons for QAT:** (a) contract before action (Aegis policy + Oracle approval; analogous to sprint contracts); (b) separate generator from evaluator (agent vs Probe/Oracle); (c) keep the harness minimal and re-test as models improve; (d) record which assumptions the harness encodes.

**Traps / overclaims.**
- "QAT implements AI control" / "alignment guarantee" / "monitorability guarantee" — false. QAT can provide evidence and an environment.
- LLM judge in the verdict slot. Memo 04 documents judge flipping (57–100% against wrapper-only changes), attacks on production monitors (79% success against auto-mode-style monitors), and judge backdoors. Use deterministic oracles; if an LLM is used, treat it as a monitor under test.
- "Clean control eval = safe." Control evals are red-team exercises with sampling error and attacker/environment dependence. Report CIs, tails, and attack-selection risks; SCE's own work warns about extrapolation.
- Simulator collusion: an untrusted simulator could collude with the attacker or inflate safety. Redwood explicitly flags this as unsolved. ECCE should not assume a trusted simulator for executable parts.
- Comparing numbers across different control settings/models without matched protocols is meaningless.

---

### 3.7 Transparency, receipts, selective disclosure, zk, MPC, TEE

**Already covered in memo 01.** SCITT RFC 9942/9943 (June 2026) and the AI-agent receipt drafts; Rekor v2; C2SP `tlog-witness`; RFC 3161; C2PA; W3C VC/SD-JWT/BBS; in-toto/SLSA; AP2/x402/ACP; FlashProve/zkML/DiFR; PCO; PQC; TEE attack record (TEE.fail, DDRrop, Battering RAM, WireTap); "TEE is TCB reduction, not trust elimination". Do not duplicate those conclusions here; the time-skipping import is to **use the standards and avoid the cryptography that does not pay for itself**.

**New 2026 material relevant to the fusion.**
- **AAC + OTel extension** ([draft-palanisamy-scitt-aac-otel-00](https://datatracker.ietf.org/doc/draft-palanisamy-scitt-aac-otel/00/), 2026-10-02): sealed agent-action capsules correlated with OTel spans; explicit data tiers; `backfilled` provenance; "spans are self-reported by the same producer"; verifier MUST NOT count a same-producer span as independent corroboration. Useful for CPA and ECCE; not a standard.
- **Signed Decision Receipts** ([draft-farley-acta-signed-receipts-01](https://datatracker.ietf.org/doc/draft-farley-acta-signed-receipts/01/), Apr 2026; later revisions exist): Ed25519 + JCS receipts for MCP access-control decisions, restraint, lifecycle, spending; optional commitment mode with salted Merkle leaves and selective disclosure; `action_ref` cross-engine anchor; `verifier_sigil`; four trust tiers; **negative test vectors**; after a public stress test, the draft added a rule that verifiers MUST NOT accept embedded verification keys. Eleven implementations are claimed across agent frameworks, Cedar, Microsoft AGT, Sigstore/Rekor. This is evidence that (a) receipt formats are commoditising and (b) format-level security reviews catch real design flaws. It also shows the right pattern for QAT: interoperate, and be the best verifier.
- **Receipt-Bound Capabilities (RBC)** ([Zenodo, Feb 2026](https://zenodo.org/records/18601631)): conceptual; "permission to act is inseparable from the obligation to produce evidence"; replayability without re-execution. Single-author working paper, no implementation. QAT's Aegis+ledger is an implementation of something close; cite as prior art.
- **zkVM maturity:** Arguzz ([arXiv:2509.10819](https://arxiv.org/abs/2509.10819), Sep 2025) fuzzed six zkVMs (RISC Zero, Nexus, Jolt, SP1, OpenVM, Pico) with metamorphic testing and fault injection and found **11 bugs in three of them**, including a RISC Zero bug that earned a $50,000 bounty despite prior audits. Treat zkVMs as research-grade for arbitrary predicates; use only narrow, audited, well-specified circuits, if at all.
- **Confidential AI mechanisms:** the SoK "Confidential Transformer Inference and Retrieval-Augmented Generation" ([ePrint 2026/1544](https://eprint.iacr.org/2026/1544); [IACR news](https://iacr.org/news/item/29134), Aug 2026) compares MPC/FHE, TEEs, static obfuscation, differential privacy, and hybrid splits. It finds **no family dominates**: each attains at most two of performance, utility, and threat-model fit, and every surveyed scheme ignores the side channels to which it is most exposed; no design keeps a full pipeline confidential from query to answer. This is a useful corrective to "MPC solves agent privacy".
- **Threshold signatures:** FROST ([RFC 9591](https://datatracker.ietf.org/doc/rfc9591/)) gives two-round threshold Schnorr signatures (t-of-n; not post-quantum); C2SP `tlog-witness` uses witness cosignatures (memo 01). For QAT, threshold signatures and an HSM are the right way to get a witness/quorum for Oracle or receipt anchoring; MPC is usually overkill and operationally heavier.
- **MPC:** MP-SPDZ ([docs](https://mp-spdz.readthedocs.io/)) is a mature research framework for multi-party computation across honest/dishonest majority models; useful for specific cross-organisation statistics (e.g., aggregate incident/false-positive counts) without sharing raw evidence. There is no standard for "MPC audit logs", and communication cost/round complexity limit WAN use; the SoK above reports deployment-readiness constraints and side-channel gaps across mechanisms. Start with threshold signatures and redaction; consider MPC only when legal constraints block raw sharing and the predicate is simple.
- **Selective disclosure:** salted Merkle commitments (Signed Decision Receipts §5) and SD-JWT/BBS patterns can disclose selected fields without a ZK circuit; they do not hide the fact of disclosure or provide unlinkability unless designed for it. ZK is justified only when the verifier must learn a predicate over hidden data (e.g., "my incident rate is below threshold" or "this action was within the hidden policy") and the circuit can be audited.

**What these guarantee — and what they do not.**
- Transparency logs guarantee **inclusion/consistency given a trusted log and witness set**, not truth of the logged statement; non-equivocation depends on witnesses/anchors.
- Receipts guarantee **issuer authenticity and integrity**, not behavior; signatures do not bound behavior ("Signed, Sealed, Leaked", memo 04).
- ZK proofs guarantee **the predicate, relative to the circuit, setup, and prover/verifier implementation**; they do not guarantee the predicate is the right one.
- TEEs guarantee **measurement/execution on a genuine platform**, not code correctness or operator honesty, and are exposed to physical/side-channel attacks (memo 01).
- MPC/FHE guarantee **input privacy under a defined corruption model**, not output correctness/authenticity, and not side-channel resistance in deployment.

**Mapping to QAT.**
- **Aegis:** keep receipts format-agnostic and export to SCITT/AAC/Signed Decision Receipts profiles; add salted-commitment selective disclosure (no ZK) for redaction; anchor checkpoints externally (RFC 3161/SCITT/Rekor/C2SP witness); use threshold cosignatures for witness quorum. Do **not** add zkVM/MPC/TEE to the core.
- **Probe:** redacted PoF can use salted Merkle commitments; verification of a finding should not require revealing the exploit if a verifier can re-run it from the seed/witness.
- **Oracle:** threshold signatures/HSM for operator keys, or a two-person quorum; TEE-backed operator keys as a v3 option; no MPC for a single human decision.
- **Shared:** a "proof-ladder" classification: signed data → recomputable data → certificate → zero-knowledge proof → attested execution; use the lowest rung that answers the question.

**Traps / overclaims.**
- "Zero-knowledge" for a signed hash/redaction; QAT's own redaction is commitment-based, not ZK (memo 01). Do not let marketing upgrade it.
- "ZK proves the agent obeyed the policy" when the policy is hidden or the circuit is the weak link; also, a ZK proof of *compliance with a policy* can hide violations if the policy is under-specified.
- "TEE = confidential/trustless"; "MPC = privacy" without corruption model; "FHE = post-quantum and therefore safe".
- "Receipt = liability transfer"; "signature = behaviour"; "on-chain = finality"; "Rekor = truth".
- Embedded-key verification is a real bug class (Signed Decision Receipts added negative tests after a stress test). QAT must pin keys through an independent channel.
- Hashing low-entropy identifiers is not anonymization (RBC/Signed Decision Receipts/AAC OTel all warn about this).
- Do not build a new receipt format as the moat; the 2026 drafts and implementations are already converging.

---

### 3.8 MicroVMs, WASM, eBPF, Landlock, TEE: the commodity substrate

Memo 02 covers the containment landscape in detail; memo 01 covers TEEs; memo 03 covers verification. The time-skipping import here is **one page**, because QAT should not spend 2027 rebuilding these.

| Primitive | 2026 status (memo 02/01 anchors) | What it buys QAT | What it does not buy | Verdict |
|---|---|---|---|---|
| Linux namespaces/cgroups/Landlock/seccomp/eBPF-LSM | M3–M4; Landlock/seccomp shipped; eBPF LSM privileged; Windows AppContainer+Job exists but has gaps | Kernel-level confinement, syscall filtering, observation | Complete mediation of unmediated tools; cross-platform behaviour; formal correctness | **Buy/use**; QAT already has `qat-sandbox`; fail closed when `enforced != true` |
| Firecracker/Kata/gVisor/Kubernetes Agent Sandbox | M3; gVisor checkpoint/restore fast (2026); Agent Sandbox snapshots; Firecracker snapshot/restore | Strong kernel boundary, snapshot/fork/restore; state primitives | Settlement semantics; commit/rollback of external effects; safe restore of untrusted checkpoints | **Buy** for server/CI; no CRIU; no "snapshot = commit" |
| WASM/WASI (Wasmtime, WASI 0.3) | M2–M3; component model; async preview; clocks/random still ambient unless injected | In-process capability sandbox for tools; potential deterministic replay when imports are recorded | OS-level isolation for arbitrary native code; automatic determinism; supply-chain safety | **Use** for tools/skills; inject clock/RNG/network; do not call it an OS sandbox |
| TEEs (SGX/TDX/SEV-SNP/Apple PCC, etc.) | M2; 2026 physical/side-channel attacks; attestation is real but narrow | Attested execution/measurement; confidential compute; TCB reduction | Code correctness, operator honesty, legal trust; side-channel resistance; cross-vendor consistency | **Optional v3** attested recorder/witness; never the trust root |
| eBPF | M3; the verifier is an in-kernel safety checker (PCC-like), but verifier bugs exist; privileged; Linux-only | Low-overhead observation and enforcement; boundary tracing | Cross-platform; safety of the verifier itself; complete coverage of user-space semantics | **Use** as observation backend (AgentSight, qat-ring0), not as evidence root |
| Deterministic hypervisor (Antithesis) / rr | M2–M3; product/OSS; Linux-centric; no Windows | Reproducible debugging and simulation | General agent replay; model determinism; independent evidence | **Borrow** for eval; not a product dependency |

**Transactional reading.** A snapshot/fork is a **state primitive**; a commit/compensation is a **settlement primitive**; a receipt is an **evidence primitive**. Do not conflate them. In 2026, isolation and snapshot are commodities; settlement and evidence are not.

**Traps.**
- Building a custom hypervisor or kernel module; restoring untrusted snapshots; claiming "sandbox" for a copy-based trial; mistaking a microVM boundary for a settlement boundary.
- Assuming WASM determinism without controlling clocks, randomness, memory growth, and host imports.
- Treating the eBPF verifier as a formal proof of program safety; eBPF verifier bugs are a genre.
- TEE-only trust; TEE key custody without independent anchoring; TEE attestation of "the model is honest".
- Quoting CRI-O/Kubernetes checkpoint caveats (memo 02) but still restoring a checkpoint as a "rollback".

---

### 3.9 Human-in-the-loop mechanism design

**Why this matters.** QAT's Oracle is a signed human decision. Memo 06 proposes a named, bilingual witness panel. The missing discipline is **mechanism design**: how to pay, select, audit, and aggregate humans so that they have an incentive to be accurate and independent, and how to avoid rubber-stamping. This field is mature in economics; applying it to agent evidence is new and measurable.

**What is established.**
- **Proper scoring rules** elicit truthful probability forecasts by making the expected score maximised at the true belief (Brier, logarithmic; [Gneiting & Raftery, JASA 2007](https://doi.org/10.1198/016214506000001437)). They are the standard tool for calibrated reviewer confidence, not for eliciting facts with no ground truth.
- **Peer prediction** elicits information when no ground-truth outcome is available, by rewarding agreement with a correlated peer ([Miller, Resnick, Zeckhauser, Management Science 2005](https://doi.org/10.1287/mnsc.1050.0381)); the [IJCAI 2023 survey "Game-theoretic mechanisms for eliciting accurate information"](https://www.ijcai.org/proceedings/2023/740) reviews the assumptions. Peer prediction is fragile to collusion and to common shocks; use only with multiple independent reviewers and careful scoring.
- **Random audits** are a standard deterrence mechanism: if a fraction p of reports are audited, a false report yields gain G if undetected and penalty L if caught, the expected net gain from falsifying is roughly (1−p)·G − p·L; audit design matters (selection, independence, rotation). The PCAOB's move toward random inspections is a real-world precedent ([PCAOB economic analysis](https://assets.pcaobus.org/pcaob-dev/docs/default-source/economicandriskanalysis/conference/conference---spring/session_2_aobdia_castellani_richardson.pdf?sfvrsn=9b5972fd_1), secondary/professional analysis). Detection need not be perfect for deterrence (see BE-CTDE below).
- **Bonds and slashing:** BE-CTDE ([arXiv:2610.34121](https://arxiv.org/abs/2610.34121), Oct 2026, submitted to IEEE IoT Journal) uses a behavioural verifier + token mechanism with slashing, burning, rewards, and compensation; it derives a one-round incentive condition and a finite expected exclusion-time bound under explicit detection/accounting assumptions, showing perfect detection is unnecessary. It is a simulation/MARL paper, not a legal or financial design.
- **Optimistic oracles:** UMA's optimistic oracle + data verification mechanism lets anyone propose data; if undisputed after a liveness period, it is accepted; disputes go to a token-holder vote ([UMA docs](https://docs.uma.xyz/faqs)). Kleros provides a jury-style dispute mechanism (memo 06). Both give "economic finality" for facts that are publicly verifiable and have watchers; they are poor fits for private, subjective, or high-context evidence unless the dispute process can see the evidence.
- **Insurance and liability:** see §3.10. Relevant mechanism findings: [Gabison & Xian, REALM 2025](https://aclanthology.org/2025.realm-1.9/) analyse principal-agent liability for delegated LLM agents; "Algorithmic Insurance" ([arXiv:2106.00839](https://arxiv.org/abs/2106.00839)) connects decision-threshold choices to tail risk and proposes a liability-insurance contract that mandates risk-aware thresholds; [Afroze, AAAI Spring Symposia 2026](https://doi.org/10.1609/aaaiss.v8i1.42536) argues for mutual insurance pooling inspired by maritime insurance. These are design proposals, not evidence of market adoption.
- **Human oversight is not a silver bullet:** automation bias and over-reliance are long-documented ([Parasuraman & Riley, Human Factors 1997](https://doi.org/10.1518/001872097778543886)); memo 06 warns about rubber-stamping, fatigue, and capture. The Anthropic harness post also notes that LLM evaluators are lenient and need calibration; human evaluators are no different without design.

**What these guarantee — and what they do not.**
- Proper scoring guarantees truthful *belief reporting* under the scoring rule, not truthful *facts* if the reviewer is uncertain or has no information.
- Peer prediction guarantees incentive compatibility only under strong assumptions about correlation and no collusion; it is not a truth serum.
- Random audits/bonds guarantee deterrence *in expectation* under rational-actor and detection assumptions; they do not guarantee detection, and they can be gamed if the auditor is captured or the bond is too small relative to the gain.
- Optimistic oracles guarantee a **social/economic process** for resolving disputes; they do not guarantee truth, especially for private evidence.
- Insurance/liability transfer does not make harm whole or determine legal responsibility; it changes who pays and creates moral hazard/adverse selection.

**Mapping to QAT.**
- **Oracle:** require reviewer identity/role, conflict disclosure, liveness, TTL, and a two-person rule for high-stakes decisions; bind each decision to action/context digests; record review time and (optionally) confidence; calibrate reviewers with proper scoring over resolved cases; pay flat fees, not contingent fees (memo 06); no anonymous juror marketplace.
- **Witness panel (memo 06):** random audit sample of decisions; independent second reviewer; publish methodology and (where possible) error rates; rotate; fail closed on timeout; record dissent; professional indemnity via a licensed partner.
- **Aegis:** route `ask`/R3+ to Oracle; display a **consent diff** (what will change, what is irreversible, what may be compensated); never let a human approval bypass an enforced sandbox or policy unless explicitly recorded as an override.
- **Probe:** audit the auditor: adversarial probes of review UI, approval fatigue, spoofed context, and rubber-stamping; measure reviewer accuracy on canary cases (with consent and no deception beyond approved study design).
- **Fusion F7:** a formal "tamper-costly" model combining receipts, deterministic replay, random audits, bonds, and proper scoring. Simulate first; no real money until legal/actuarial review.

**Traps / overclaims.**
- "Human in the loop = safe." Humans are biased, busy, and captured; treat human review as an *accountability* layer, not a *safety boundary* for every action.
- "Human approval transfers liability." It may affect responsibility allocation, but that is contractual/legal, not a property of a signed receipt (memo 06).
- "Stake = truth." Capital at risk can deter lying, but a rich attacker can bond and cheat, a poor honest reviewer cannot participate, and collusion defeats naive slashing.
- Tokenising reviewers/jurors or selling "juror tokens"; contingent fees on outcomes; anonymous panels; paying per approval.
- Using peer prediction without ground truth on subjective cases; it can reward agreement on a shared bias.
- Auditing only the easy cases; the hard cases are where review matters.

---

### 3.10 Staking, insurance, and liability

Memo 06 owns the market analysis (Armilla, Cowbell, AIUC-1, DLA Piper, the 2026 insurance landscape). This section is the time-skipping *economic* import and the boundary.

**What the 2026 landscape actually shows.**
- **Affirmative AI liability is emerging but narrow.** Armilla (Lloyd's coverholder) and Cowbell are referenced in memo 06; AIUC-1 is an independent certification standard combining technical testing with third-party audit of controls, though evaluations are currently conducted only by AIUC, with a Q3 2026 pilot for independent technical evaluators (memo 06); exclusions and limited endorsements remain common. Capacity is limited; underwriting wants observability, autonomy, and governance data.
- **Evidence is an underwriting input, not a substitute for underwriting.** Principal-agent analysis explains why liability is hard to allocate when agents act through delegated chains ([Gabison & Xian 2025](https://aclanthology.org/2025.realm-1.9/)). "Algorithmic Insurance" models how a provider's decision threshold affects tail risk and how a liability-insurance contract could internalise it ([arXiv:2106.00839](https://arxiv.org/abs/2106.00839)). Mutual pooling for agentic AI harm is proposed as a structural alternative ([Afroze, AAAI 2026](https://doi.org/10.1609/aaaiss.v8i1.42536)). None of these is an established product market.
- **Bonding/slashing in crypto-native AI** is a fast-moving but unproven area: optimistic oracles, restaking/AVS "cost of corruption" arguments, and token-incentive papers. QAT should learn the mechanism, not adopt the token.

**What it guarantees — and what it does not.**
- Insurance guarantees **contractual indemnity within policy terms**, not that the agent is safe; it can create moral hazard and adverse selection, and correlated AI failures can exceed capacity.
- Liability rules allocate responsibility after harm; they do not prevent harm, and they vary by jurisdiction. A receipt can support a claim; it cannot establish one.
- Staking/bonds can make misreporting costly **if** detection, adjudication, and collection work; they do not make claims true.

**Mapping to QAT.**
- **Sell evidence, never liability transfer.** Provide an underwriting dossier mapping to what insurers ask (observability, autonomy, governance, human checkpoints) — memo 06's plan.
- **Design for claims review:** a named reviewer, a method, an evidence chain, and a reproducible report. The insurer/auditor decides; QAT supplies the technical evidence.
- **Warranty only after independent audit, E&O insurance, reproducible builds, SBOM, disclosure process, and counsel review** (memo 06). Until then, no "liability coverage" language.
- **F7 as a research line:** model audit probability, bond size, detection error, collusion, reviewer incentives; connect to insurance discounts only in simulation. No real funds, no token, no consumer staking.

**Traps.**
- "QAT transfers liability", "QAT makes you compliant", "QAT-certified", "insurance-grade", "audit-ready". Memo 06's governance forbids these without a defined, evidenced scope.
- Becoming an insurer, underwriting agent, escrow agent, custodian, money transmitter, or certification body.
- Launching a bond/staking product or token; accepting customer funds; promising returns.
- Treating an insurance MOU as evidence of coverage or of demand.
- Conflating a signed receipt with a legal instrument; chain of custody, key custody, completeness, and human testimony still matter.

---

### 3.11 Economic moats: what time-skipping does and does not buy

Memo 06's conclusion stands: the moat is an **evidence-to-recourse loop** — proof-carrying containment at the edge, independent finality via witness/custody, named human review and insurer acceptance, and compounding loss/review data. Time-skipping sharpens this:

**What is commoditising in 2026 (do not build as moat):**
- Receipt formats: SCITT RFCs, AAC, Signed Decision Receipts, RBC, OSAP; multiple implementations.
- Capability token formats: OSAP draft, macaroons/Biscuit, existing OAuth/WIMSE; open-source libraries.
- Agent tx runtimes: Cordon/Atomix/SagaLLM are research prototypes, but the ideas are published; any well-funded platform can implement them.
- Sandboxes/simulation: Firecracker/gVisor/Kata/Agent Sandbox, DST frameworks, control-eval libraries.
- Observability: OTel GenAI, AgentSight, commercial APM; traces are not scarce.
- Models/judges: many vendors; not a moat.

**What is genuinely compounding (and hard to copy):**
1. **An independent verifier with conformance vectors** that third parties actually use and trust. Network effects: the more formats QAT verifies, the more counterparties can "send what they have". This is a modest but real standard-like position (memo 06).
2. **Deployment in the decision loop** — integrations with gateways, agent platforms, IDEs, payment/escrow hooks. Switching costs from retention/audit references and workflow wiring.
3. **Loss/review data** — anonymised incident, exception, and claim data at action granularity; improves underwriting, routing, benchmarks, and product design. This is the only asset that compounds with every review.
4. **Institutional acceptance** — insurer/broker/auditor/counterparty reliance and named human reviewers; slow, sticky, not copyable by code alone.
5. **Neutrality and jurisdiction/Arabic-first** (memo 06) — an operating position, not a feature.
6. **Evidence-grounded control-eval methodology** — if QAT's ECCE protocol is used by frontier labs and produces public benchmarks/artifacts, that is a reputation and standards asset.

**What time-skipping does not buy:** user trust, distribution, insurer relationships, legal clarity, security review, or a customer base. Imported tech can be copied in weeks; institutional acceptance takes years. The strategic error is to treat the architecture as the moat.

**Traps.**
- Repeating the "new standards body / badge / sovereign evidence room / agent OS" mistake (memo 06).
- Competing with security platforms on dashboards/guardrails; partner or supply evidence.
- Over-investing in cryptography/ZK/chain before there is a buyer for the evidence.
- Selling consulting/offensive tools under the trust brand.

---

## 4. Maturity-aware mapping table

Maturity labels are my judgement, not a formal rating: **M4** = standard/independently deployed; **M3** = production-quality or well-tested open system; **M2** = shipped but limited, unstable, or vendor-dependent; **M1** = research prototype / early draft; **M0** = concept/weak evidence. "Guarantee" is what the mechanism actually establishes, not what a vendor claims.

| # | Technique / import | 2025–26 anchor | Maturity | What it actually guarantees | QAT mapping | Verdict |
|---|---|---|---|---|---|---|
| 1 | ACID / SSI / serializability | [PostgreSQL SSI 2012](http://vldb.org/pvldb/vol5/p1850_danrkports_vldb2012.pdf) | M4 | Avoids defined anomalies within a DB and transaction manager | None across agents; local commit only | **Borrow theory; never claim ACID/serializable** |
| 2 | Sagas / compensation | [Sagas 1987](https://dl.acm.org/doi/10.1145/38713.38742); [SagaLLM 2025](https://arxiv.org/abs/2503.11951) | M4 theory / M1 agent apps | Workflow-level recovery via compensations; no isolation; residue possible | Aegis compensation + receipt | **Adopt vocabulary; never call it rollback** |
| 3 | WAL / ARIES intent logging | [ARIES 1992](https://dl.acm.org/doi/10.1145/128765.128770) | M4 | Crash recovery for participating resource managers | Aegis intent record before effect; unknown-state reconciliation | **Add intent-before-effect; record unknown** |
| 4 | OCC / generation checks | [Kung & Robinson 1981](https://dl.acm.org/doi/10.1145/319566.319567); Aegis preconditions | M4 / M3 | Optimistic conflict detection at commit | Aegis already; add per-resource generation + conflict records | **Keep; test races** |
| 5 | Deterministic DBs | [Calvin 2012](https://dl.acm.org/doi/10.1145/2213836.2213838); [FDB paper](https://www.foundationdb.org/files/fdb-paper.pdf) | M3–M4 | Deterministic state transitions simplify replication/recovery | Test harness determinism; not external world | **Borrow for simulation** |
| 6 | Agent tx runtimes | [Atomix 2026](https://arxiv.org/abs/2602.14849); [Cordon 2026](https://arxiv.org/abs/2606.17573); [SagaLLM 2025](https://arxiv.org/abs/2503.11951) | M1 | Task-scoped staging, effect outbox, shadow state, lineage; prototypes | Aegis is adjacent; add anomaly suite + receipts | **Cite + differentiate; do not claim invention** |
| 7 | Durable execution | [Temporal](https://docs.temporal.io/workflows); [DBOS](https://www.dbos.dev/durable-execution) | M3 | Resumption from event history; activities still non-deterministic; DBOS says no guaranteed exactly-once external effects | Long-running trials; approval/workflow | **Borrow split; not settlement** |
| 8 | Deterministic simulation testing | [FDB](https://apple.github.io/foundationdb/client-testing.html); [TigerBeetle 2026](https://tigerbeetle.com/blog/2026-08-20-protocol-aware-dst/) | M3 | Reproducible tests under modelled faults/time; finds real bugs | Deterministic trial harness; AgentJepsen | **Adopt for evaluation** |
| 9 | Record-replay | [rr](https://rr-project.org/) (memo 02); [agrepl 2026](https://arxiv.org/abs/2607.16200) | M2 / M1 | Replays recorded I/O; fidelity empirical/workload-specific | Trace audit; differential replay | **Borrow; no general time travel** |
| 10 | Control evaluation / SCE | [Ctrl-Z 2025](https://arxiv.org/abs/2504.10374); [SCE 2026](https://www.redwoodresearch.org/blog/simulated-control-evaluations); [ControlArena](https://control-arena.aisi.org.uk/) | M2 / M1 | Statistical safety/usefulness estimates under protocol/assumptions | ECCE harness; QAT as executable environment | **Adopt methodology; no safety proof** |
| 11 | AI-Control Games | [IASEAI 2026](https://doi.org/10.1609/iaseai.v2i1.43025) | M1–M2 | Game-theoretic evaluation/synthesis of protocols under assumptions | Oracle/reviewer mechanisms; F7 model | **Borrow formalism** |
| 12 | OCAP / attenuation primitives | [Dennis & Van Horn 1966](https://doi.org/10.1145/365230.365252); [Miller 2006](https://jscholarship.library.jhu.edu/server/api/core/bitstreams/c2c3ea50-2613-47a7-b33c-9383c706ee63/content); [Macaroons 2014](https://www.ndss-symposium.org/ndss2014/ndss-2014-programme/macaroons-cookies-contextual-caveats-decentralized-authorization-cloud/); [Biscuit](https://www.biscuitsec.org/) | M3–M4 | Authority confinement; monotonic attenuation; no ambient authority | `qat-scope` evolution; EMC | **Adopt invariants; no custom token crypto** |
| 13 | Agent capability/effect models | [AGAC](https://arxiv.org/abs/2611.40914); [DelegateGuard](https://arxiv.org/abs/2610.16005); [OSAP draft](https://datatracker.ietf.org/doc/draft-zeng-osap-capability-tokens/00/) | M1 | Task-scoped effects, delegation, consent linkage, revocation; models/prototypes | Scope + Oracle consent; Probe conformance | **Borrow; implement + measure** |
| 14 | Intent-derived authorization | [IGAC v5](https://arxiv.org/abs/2606.22916) | M1 | Argument bounds help modestly in some settings; narrowing not clearly better; v4 claims withdrawn | `qat-proxy` policy | **Read the negative results; don't oversell** |
| 15 | IFC / capability defenses | CaMeL, FIDES, AgentArmor, MAP (memo 04) | M1–M2 | Data-flow/privilege policies under trusted planner/labels; benchmarks | Probe targets; coverage declaration | **Borrow tests; don't claim IFC** |
| 16 | Receipt-bound capabilities | [RBC 2026](https://zenodo.org/records/18601631) | M0–M1 | Conceptual: action requires receipt; replay without re-execution | Aegis + ledger is close | **Cite as prior art; no novelty claim** |
| 17 | Proof-carrying code / auth | [Necula 1997](https://dl.acm.org/doi/10.1145/263699.263712); [Appel & Felten 1999](https://dl.acm.org/doi/10.1145/319709.319718) | M4 theory / M1 agent use | Safety proof checked by small verifier; policy must be stated | PCE certificates | **Adopt certificate pattern** |
| 18 | Proof-carrying output | [PCO 2026](https://eprint.iacr.org/2026/994) | M1 | Decidable predicate + timestamp + ledger; excludes free text/input authenticity/spec correctness | PCE/ECCE | **Borrow scope; cite** |
| 19 | Verified policy engine | [Cedar](https://docs.cedarpolicy.com/other/security.html) | M3 | Engine implements semantics; differential tests; release gate | PCE verifier; policy core | **Adopt pattern (differential tests)** |
| 20 | Kernel/code verification | [seL4 2010](https://doi.org/10.1145/1743546.1743574); AlphaProof Code (memo 03) | M4 / M1 | Stated properties of kernel/code; specs and TCB assumptions | Trust spine only | **Do not verify whole workspace** |
| 21 | SCITT transparency receipts | [RFC 9942](https://www.rfc-editor.org/rfc/rfc9942.html) / [RFC 9943](https://www.rfc-editor.org/rfc/rfc9943.html) | M4 | Signed statements, receipts, inclusion/consistency under log/witness assumptions | Anchor/export; verifier interop | **Adopt; anchor externally** |
| 22 | AAC + OTel correlation | [AAC OTel draft](https://datatracker.ietf.org/doc/draft-palanisamy-scitt-aac-otel/00/) | M1 | Correlates capsule with spans; spans self-reported; data tiers | CPA/ECCE correlation | **Interop; spans not evidence** |
| 23 | Signed decision receipts | [draft-farley 2026](https://datatracker.ietf.org/doc/draft-farley-acta-signed-receipts/01/) | M1 | Offline Ed25519/JCS decisions + selective disclosure; key pinning pitfalls | Aegis export; verifier | **Interop; not a moat** |
| 24 | SD-JWT / BBS / Merkle disclosure | Memo 01; Signed Decision Receipts §5 | M2–M3 | Field-level selective disclosure; unlinkability only with designed schemes | Redaction; no ZK claim | **Use salted commitments** |
| 25 | TEEs | Memo 01; 2026 attacks | M2 | Attestation/measurement; TCB reduction | Optional attested recorder | **Never trust root** |
| 26 | zkVM / SNARKs | [Arguzz 2025](https://arxiv.org/abs/2509.10819); memo 01 | M2 | Verifiable computation; bugs in circuits/VMs; high cost | Narrow hidden predicates only | **Do not build core on it** |
| 27 | MPC / FHE | [SoK 2026](https://eprint.iacr.org/2026/1544); [MP-SPDZ](https://mp-spdz.readthedocs.io/) | M1–M2 | Input privacy under corruption model; no family dominates; side channels | Cross-org aggregate stats only | **Defer; threshold sigs first** |
| 28 | Threshold signatures | [FROST RFC 9591](https://datatracker.ietf.org/doc/rfc9591/); C2SP witnesses (memo 01) | M4 | t-of-n signature; no single key | Oracle/witness quorum | **Adopt** |
| 29 | OS confinement | Memo 02 (`qat-sandbox`, Landlock, seccomp, AppContainer) | M3–M4 | Kernel-mediated restriction; fail-closed if enforced | Aegis trial execution | **Buy; don't build** |
| 30 | MicroVM/gVisor/sandbox snapshots | Memo 02 | M2–M3 | Isolation, fork/restore; not settlement | Server/CI trial backend | **Buy; no CRIU/untrusted restore** |
| 31 | WASM/WASI | Memo 02; [WASI](https://wasi.dev/) | M2–M3 | In-process capability sandbox; determinism only with injected imports | Tool sandbox; replay | **Use for tools; not OS sandbox** |
| 32 | eBPF | Memo 02; [AgentSight 2026](https://doi.org/10.1145/3766882.3767169) | M3 | Low-overhead observation/enforcement; verifier bugs | qat-ring0; AgentSight-like capture | **Use; not evidence root** |
| 33 | Causal provenance | [W3C PROV-O](https://www.w3.org/TR/prov-o/); [semiring provenance 2007](https://dl.acm.org/doi/10.1145/1265530.1265535); [Agentic provenance 2026](https://arxiv.org/abs/2605.17169) | M4 / M1 | Derivation records; why/where queries; not completeness/causation | CPA graph over signed artifacts | **Scope to minimal witnesses** |
| 34 | OTel GenAI / AgentSight | [OTel GenAI](https://github.com/open-telemetry/semantic-conventions-genai); [AgentSight](https://doi.org/10.1145/3766882.3767169) | M2 | Trace/span capture and correlation; unstable conventions | Correlation hints; coverage | **Correlate only; no independent claim** |
| 35 | Proper scoring / peer prediction | [Gneiting & Raftery 2007](https://doi.org/10.1198/016214506000001437); [Miller et al. 2005](https://doi.org/10.1287/mnsc.1050.0381) | M4 theory | Truthful belief elicitation under assumptions; peer prediction fragile | Reviewer calibration/scoring | **Use carefully; no truth serum** |
| 36 | Random audits / bonds | [BE-CTDE 2026](https://arxiv.org/abs/2610.34121); PCAOB (secondary) | M1–M2 | Deterrence in expectation under detection/rationality assumptions | F7 simulation | **Simulate; no token/funds** |
| 37 | Optimistic oracles / dispute | [UMA](https://docs.uma.xyz/faqs); Kleros (memo 06) | M2–M3 | Economic finality for publicly verifiable facts with watchers | F7; not for private subjective evidence | **Study; don't deploy for QAT evidence** |
| 38 | Insurance / liability | Memo 06; [Gabison & Xian 2025](https://aclanthology.org/2025.realm-1.9/); [Algorithmic Insurance](https://arxiv.org/abs/2106.00839); [Afroze 2026](https://doi.org/10.1609/aaaiss.v8i1.42536) | M2 market / M1 theory | Risk transfer/indemnity within policy; incentives; not safety | Evidence for underwriting/claims | **Partner; never become insurer** |
| 39 | Human review mechanisms | Memo 06; [Parasuraman & Riley 1997](https://doi.org/10.1518/001872097778543886) | M3 practice / M1 evidence | Human judgment; accountability; subject to bias/fatigue/capture | Oracle R0–R3, Witness panel | **High stakes only; measure** |

## 5. Eight fusions

These are ordered by **near-term buildability and defensibility**, not by excitement. Each has a "novelty ledger": what is borrowed, what is new, and what claim we are *not* making. F1/F2 are the near-term core; F8 is the partner-dependent flagship; F3/F4 are parallel opportunities; F5–F7 are research/positioning lines. All eight share one rule: **QAT owns evidence and settlement, not the model's soul.**

---

### F1 — Evidence-Carrying Effect Transactions (ETX)

**Thesis.** A consequential agent task is a transaction-like unit whose *settlement* produces portable evidence: declared intent and authority → isolated trial or staged execution → observed effects → policy decision → commit/compensate (where possible) → signed receipt with explicit unknown/residue classes. ETX is the database-kernel abstraction for agent actions: it imports isolation/settlement/recovery semantics from transaction processing and adds the thing databases do not have — **third-party-verifiable evidence of what was authorised and what changed**.

**Novelty ledger.**
- *Borrowed:* ACID anomaly theory and SSI; sagas; ARIES/WAL; OCC/generation checks; deterministic DBs; Atomix effect classes; Cordon's task-scoped staging/outbox/lineage; SagaLLM's workflow recovery; AGAC's authority-over-effects and reservations; OSAP's audit-before-side-effect invariant; RBC's receipt obligation.
- *New (to my sampling):* (a) a **formal anomaly taxonomy for agent effects** across local files, staged external effects, and irreversible actions (see below); (b) **evidence semantics** for settlement — receipts that distinguish `allowed`, `observed`, `committed`, `compensated`, `unknown`, and `irreversible residue`, verifiable offline; (c) a **benchmark (AgentJepsen)** for transaction anomalies in agent runtimes; (d) crash/restart semantics for copy-based optimistic commit with intent and outbox; (e) a mapping from effect classes to required evidence and authority.
- *Not claimed:* serializability, ACID, exactly-once, atomic commit across external services, or invention of agent transactions (Cordon/Atomix/SagaLLM precede).

**Proposed anomaly taxonomy (to refine with reviewers):**
1. **Stale-effect commit (lost update):** commit succeeds against a base generation that no longer reflects the read set or intervening writes.
2. **Partial commit:** some effects in the set land, others do not; receipt does not distinguish.
3. **Duplicate external effect:** retry/ambiguous timeout causes the same irreversible effect twice.
4. **Unknown-state orphan:** external effect occurred but no receipt/outcome was recorded; later retry cannot tell.
5. **Dirty visibility:** uncommitted effects observed by other agents/copies before decision.
6. **Compensation residue:** compensation fails, is partial, or is observed by third parties.
7. **Approval TOCTOU:** human approval was for an action whose parameters changed before execution.
8. **Reasoning/read staleness:** the action was based on inputs that changed during the trial; commit validates writes but not reads.
9. **Receipt/effect mismatch:** receipt records an effect that did not occur (or hides one); verifier must detect.
10. **Authority drift:** the capability used is broader than the approved effect profile, or the delegation chain is broken.

**Mechanism in QAT.**
- Aegis emits `Intent` (what/why/authority/effect-class declaration), `Effect` (observed), `Decision` (policy/certificate), `Settlement` (commit/compensate/unknown), and `Receipt` records; the existing ledger/DAG holds them; the offline verifier recomputes the diff and policy verdict.
- Probe injects faults and races (crash points, concurrent writers, duplicate delivery, compensation failure) and records findings as canary/observable anomalies.
- Oracle authorises R3/irreversible effects and compensations; approval is bound to the action digest.
- External effects enter only through typed adapters with idempotency keys/outbox; effects with no idempotency support are classed irreversible/unknown and reported as such.

**Falsifiable question.** *Does an evidence-carrying transaction with intent + outbox + optimistic preconditions reduce partial/duplicate/lost external effects or partial local commits relative to a policy-only gate, at acceptable latency and without hiding residue?* Null: no measurable difference on the benchmark.

**First experiment (AgentJepsen v0).** Build a fault-injection harness with four arms: (A) policy-only gate; (B) trial + optimistic commit; (C) B + intent + outbox + idempotency; (D) C + compensation records/residue. Inject crash at 8–10 points, concurrent writers, duplicate requests, and an external mock API with fail-after-commit. Run ~1,000 trials per arm (more if anomalies are rare; report exact counts and CIs). Metrics: anomaly rate by class, receipt verification pass rate, residue, latency p50/p95, false allow/deny. Publish seeds, harness, and raw outcomes. Do not run against production systems.

**Anti-claims / traps.** No ACID/serializability/exactly-once; no rollback of external effects; "commit" is optimistic local commit; "unknown" is a first-class outcome; a receipt is not proof the world matched; compensation is best-effort.

**Effort/sequence.** 2–4 engineer-weeks for records + harness on top of Aegis after the current wave settles; 6–10 weeks for credible benchmark + paper section. **Highest priority.**

---

### F2 — Proof-Carrying Evaluations (PCE)

**Thesis.** Every policy verdict and every Probe finding should carry a **certificate** that an independent, small checker can recompute — not merely a signature. The signer can lie or be compromised; a certificate forces the claim into a form where a third party can verify the logic against public facts. This is proof-carrying code's discipline applied to *decisions and findings*: the producer supplies the witness, the verifier checks it, and the TCB shrinks to a checker plus a specification.

**Novelty ledger.**
- *Borrowed:* PCC/PCA; PCO's predicate-plus-ledger framing; Cedar's Lean model + differential testing; provenance semirings; SCITT/AAC receipts; RBC; Signed Decision Receipts.
- *New:* a certificate schema for (a) **policy verdicts over effects** (rule trace, precedence, defaults, facts, policy hash, evidence class) and (b) **probe findings** (seed, target digest, minimized trace, canary observation, checker); a small independent **verifier of verdicts** (Rust/WASM/browser) that recomputes rather than trusts; a differential-test harness that mutates policies and certificates; a formal statement of what "verdict certificate soundness" means relative to the policy engine and its specification. This is not PCO (output compliance), not Cedar (engine verification), not a receipt format (signatures).
- *Not claimed:* that the policy is correct or lawful; that the checker proves the action safe; that a signed certificate is a proof beyond the stated property; uniqueness/"first".

**Mechanism in QAT.**
- Aegis policy engine emits a structured decision trace: action/effect digest, policy hash, matched rule ids, fact digests, precedence/default path, outcome, and a certificate version. Browser/Rust verifier re-evaluates the trace and compares the verdict. A certificate can be as simple as a transparent rule derivation at first; later, a Datalog/Lean-checked core.
- Probe emits a finding certificate; verifier re-runs the deterministic probe or checks the observation evidence and the minimized witness. If re-execution is impossible on the verifier host, the verifier reports `unverifiable` rather than `valid`.
- Oracle emits a decision certificate with request/response signatures, signer roles/keys, TTL, risk, action/context digest; the verifier checks the signature chain and scope, not the operator's wisdom.
- Differential testing is mandatory: same certificate must verify identically in Rust, WASM, browser JS; policy engine and checker must disagree zero times on generated cases (memo 03's Cedar precedent).

**Falsifiable question.** *Can a third-party verifier, without trusting Aegis/Probe/Oracle runtime code, recompute the same verdict/finding for all tested cases and reject all single-field mutations?* Null: certificates add no independent assurance over signed receipts, or verification diverges across implementations.

**First experiment.** Instrument Aegis policy evaluation to emit a trace; write an independent JS verifier (browser) and a Rust verifier; generate 10k policy/effect cases plus mutations; measure agreement, detection of tampering, verifier LOC/size, verification time. Adversary: forge a certificate for a denied action; try to hide a rule; try to exploit canonicalization; try a TOCTOU swap. For Probe, build a certificate around the vulnerable/hardened fixtures; mutate target/seed/trace; measure detection and false verification. Publish the test vectors.

**Anti-claims / traps.** A valid certificate means "this policy yields this verdict for these inputs", not "the action is good" or "the law is satisfied"; a buggy policy still yields a valid certificate for a bad decision; a certificate can leak facts (privacy); policy updates invalidate old certificates (versioning); do not call a signature a proof; do not verify the whole engine with Lean on day one.

**Effort/sequence.** 2–3 weeks for trace + independent checker on Aegis; 3–5 weeks for Probe certificate and mutation tests. **High priority; dovetails with F1.**

---

### F3 — Effect-Mined Capabilities (EMC)

**Thesis.** Derive least-authority from **observed effects**, not from a static policy author's guess. A trial run under a broad-but-confined capability (or local-only confinement) produces an effect profile. QAT mines a candidate capability (actions/resources/constraints/budget/depth) that would have allowed exactly those effects, shows the user a consent diff, proves the child capability is a subset of the parent, mints it for the task family, and re-issues on evidence. Authority becomes a learnable, auditable object rather than a hand-written allowlist.

**Novelty ledger.**
- *Borrowed:* OSAP attenuation invariants and risk/consent classes; DelegateGuard purpose-bound capabilities and within-authority adversary; AGAC task-scoped effects and reservations; IGAC intent bounds (and its negative results); macaroons/Biscuit attenuation; MAP's evidence of excess authority; CaMeL's data-flow capabilities; Aegis effect diffs.
- *New:* using **observed effect traces** as the mining input for a reusable capability, coupled with (a) a subset proof/attenuation check, (b) a human-readable consent diff, (c) a measure of authority reduction vs task success/false denials, and (d) an "authority miss" feedback loop that requests expansion rather than silently broadening. The closest work specifies attenuation and enforcement; it does not close the loop from observed effects to a re-issued capability. *Prior-art caution:* IAM policy mining and least-privilege recommendation are adjacent fields I did not survey here; check before claiming novelty.
- *Not claimed:* that one trace gives the right authority for all future runs; that EMC prevents prompt injection; that "least privilege" is achieved without measurement; "first".

**Mechanism in QAT.**
- Aegis trial produces `EffectProfile` (file ops, endpoints, tool names, arguments, sizes, domains, data labels). A synthesis step proposes candidate scope (actions, resources, constraints, max uses, TTL, budget) and a policy; a diff shows "needed vs previously granted".
- An attenuation checker proves candidate ⊆ parent (per OSAP rules); a consent receipt records user approval for L3/L4; `qat-scope` mints a child token bound to task/audience; Oracle handles exceptions.
- On the next run, a denied effect that is within the task's declared effect class triggers an **authority miss** record and a request for expansion (with human approval), not an automatic widen. Aegis receipts prove each use.
- Probe tests for authority amplification, cross-task token reuse, forwarding, and over-grant.

**Falsifiable question.** *Do effect-mined capabilities reduce granted authority (and over-grant) relative to hand-written/static scopes at equal task completion, with acceptable false-denial rate and consent cost?* Null: mined scopes are no tighter than defaults or break benign tasks.

**First experiment.** Assemble 50–100 task instances (MCP fixture tasks, local file tasks, possibly a subset of AgentDojo-style tool tasks) with observed effect profiles. Arms: (A) static broad scope; (B) hand-written minimal; (C) effect-mined from one run; (D) effect-mined from k runs + authority-miss expansion. Run repeated task instances; measure granted-authority entropy/count, over-grant (unused permissions), false denials, task success, human consent time/accuracy (small study, n≈10–20, with consent), and evasion attempts. Publish the benchmark and mining algorithm.

**Anti-claims / traps.** Single-trace mining overfits; distribution shift produces false denials; least-privilege prompts can increase approval fatigue; capabilities do not control data flows or the tool's own ambient credentials; hidden reads/effects outside the observer are invisible; do not auto-widen; do not call it "zero trust"; do not claim "just-in-time" without measuring latency.

**Effort/sequence.** 3–5 weeks for a prototype miner + benchmark; 1–2 months for a credible paper section. **High product relevance to Aegis + Oracle; medium research risk.**

---

### F4 — Replay-as-Oracle: deterministic simulation + differential replay

**Thesis.** Turn recorded traces into executable tests and use mismatches as an oracle for hidden dependencies. Run the same agent task in a deterministic harness (simulated clock/network/filesystem/model inputs, real confined effects where needed) and compare to the recorded trace; every mismatch is a candidate unrecorded dependency, environment drift, or simulator bug. This compresses evaluation time (weeks of agent-environment interactions into minutes) and audits whether a replay claim holds.

**Novelty ledger.**
- *Borrowed:* FoundationDB/TigerBeetle DST; Antithesis; rr; Temporal/DBOS event-history replay; agrepl's MITM record/replay and noise-aware diff; SCE's simulated environment and its open problems (untrusted simulator, hybrid real/simulated); QAT's evidence-state replay and Aegis trial.
- *New:* (a) **differential replay oracle**: replay the same trace in two environments (production vs deterministic harness, or two harness versions) and classify mismatches; (b) evidence-grade replay: signed trace + verifier + per-mismatch report; (c) **nondeterminism leak catalog** for agent stacks (clock, RNG, network/CDN headers, DNS, locale, filesystem order, process IDs, model sampling, tool versions); (d) hybrid ECCE (executable effects in Aegis, simulated services elsewhere) with honest labelling. agrepl aims at developer replay; SCE aims at monitor evaluation; QAT aims at **auditable replay**.
- *Not claimed:* bit-identical replay of native/Windows/model execution; that replay proves the original trace honest; that DST finds all bugs; "first deterministic replay for agents" (agrepl precedes).

**Mechanism in QAT.**
- Record: trace digest, environment record (clock/RNG/network/env), tool calls and responses, model outputs (as recorded inputs), file effects/receipts.
- Replay: deterministic harness with injected time/RNG/env and recorded external responses; optional real Aegis sandbox for file effects; simulator for external services; compare.
- Report: `equivalent` / `effect-set-equivalent` / `diverged` with field-level diff and suspected source; never silently pass. Verification: a third party re-runs the same seed/trace and checks the report.
- SCE bridge: use the same harness for hybrid control evaluations (F8), with real effects where the attack succeeds.

**Falsifiable question.** *For a fixed workload set, how often does a recorded trace replay to the same tool observations/effects in a deterministic harness, and do mismatches reveal real unrecorded dependencies?* Also: *does deterministic simulation reduce wall-clock evaluation time by a measurable factor at acceptable fidelity?* Null: replay is too brittle or mismatches are mostly noise.

**First experiment.** Start with deterministic MCP fixtures and scripted tool sessions (no model nondeterminism), then add recorded open-model sessions where model outputs are replayed as inputs. Record environment fields; replay on a different host/date; classify mismatches (time, RNG, DNS, headers, ordering, versions, simulator bugs). Measure fidelity, mismatch classes, time compression vs live runs, cost. Do not use customer traces. Publish the leak catalog and harness.

**Anti-claims / traps.** Replay fidelity is empirical; do not quote agrepl's F=1.0 as QAT's result; an LLM is not deterministic across providers/versions; native Windows/macOS replay is not solved (memo 02); a simulator can be wrong or untrusted; clock injection can change behavior; recorded model outputs are not model verification; replaying a trace does not prove it happened; privacy of traces.

**Effort/sequence.** 3–6 weeks for a fixture-level harness; 2–3 months for multi-host/model replay and paper section. **High "time-skipping" narrative; medium engineering risk.**

---

### F5 — Causal Provenance for Accountability (CPA)

**Thesis.** Build a minimal, signed, queryable causal graph over **settled effects**, policy decisions, authority, approvals, and tool/model calls; answer "why", "which rule", "which input", "who approved", and "minimal witness" queries with explicit evidence classes. Provenance without settlement is speculation; QAT anchors provenance in effects that have receipts.

**Novelty ledger.**
- *Borrowed:* W3C PROV-O; semiring provenance; happens-before; OTel GenAI; AgentSight; AAC/OTel; "Responsible Agentic AI Requires Explicit Provenance"; RBC's lineage nodes; OpenLineage.
- *New:* (a) graph nodes are **signed, settled artifacts** (Aegis effect/settlement receipts, Probe findings, Oracle decisions), not self-reported spans; (b) **policy-decision provenance** (rule trace) plus data/effect provenance plus human approvals in one graph; (c) minimal witnesses and a verifier that recomputes a queried subgraph; (d) explicit evidence-class propagation (`observed`/`inferred`/`unknown`) and privacy tiers; (e) a query language with cost/size bounds. The "responsibility tensor" paper is conceptual; this is an artifact-backed, verifiable subset. Not a claim of legal causation.
- *Not claimed:* completeness, causal inference from correlation, legal blame, "responsibility" assignment, or that OTel spans are independent evidence.

**Mechanism in QAT.**
- Nodes: action/intent, capability/authority, policy decision, effect, settlement, approval, probe finding, trace/span hint. Edges: `read`, `wrote`, `derived_from`, `authorized_by`, `decided_by`, `approved_by`, `observed_by`, `compensated_by`, `correlates_with`.
- Queries: why-allowed (rule/fact provenance), minimal-witness for an effect, data-flow to a sink, approval chain, "would policy P′ have allowed?" (via replay/counterfactual), "which agent/tool first saw secret X?".
- Privacy: graph views/redaction; trace IDs as hashes; selective disclosure; no raw prompts in the graph by default.

**Falsifiable question.** *On synthetic/recorded incidents with ground truth, do provenance queries recover the true cause set with usable precision/recall and smaller witnesses than full-log search, without over-claiming?* Null: queries are either unreliable or no better than grep/full trace.

**First experiment.** Construct 20–50 incident scenarios (prompt injection → read → exfil; policy misconfiguration; cross-agent delegation; compensation residue; approval TOCTOU) with ground truth. Build the graph from Aegis/Probe/Oracle + mock OTel; run queries; measure precision/recall, witness size, query time, verifier success; compare with full-log keyword search and an LLM summary (as a baseline, not oracle). Publish scenarios and query set.

**Anti-claims / traps.** Provenance is only as complete as instrumentation; spans are self-reported; correlation is not causation; graph size can explode; privacy leakage through graph structure; do not assign legal/normative blame; do not call an LLM chain-of-thought causal evidence; do not infer intent from effects.

**Effort/sequence.** 2–4 weeks for a minimal graph/query prototype; 2–3 months for incident benchmark + paper. **Medium priority; strong demo value for disputes/incident review.**

---

### F6 — Shadow-Trial Promotion (the honest "immune system")

**Thesis.** Treat policy evolution as an adaptive immune response done with evidence gates: Probe generates antigens (attacks/mutations); candidate rules are tested in shadow mode against recent traces, adversarial corpora, and a held-out benign set; promotion requires attack coverage, a false-positive budget, non-regression, and human sign-off; the promoted rule ships with a versioned evidence bundle; the regression corpus is immune memory; false positives are "autoimmunity"; no auto-deploy.

**Novelty ledger.**
- *Borrowed:* control evaluations (Ctrl-Z/ControlArena/SCE); fuzzing/mutation; policy learning; artificial immune system metaphors (old); AI-Control Games; the Anthropic generator/evaluator contract idea.
- *New:* the **promotion protocol** as an evidence-carrying loop for agent containment: (1) candidate rule generation from Probe findings; (2) shadow evaluation on frozen corpora; (3) adversarial/held-out validation; (4) FP budget + utility cost; (5) human approval; (6) versioned deployment + receipt + rollback; (7) memory as regression corpus. The novelty is the *measured gate and evidence*, not the metaphor. The paper should not use "immune system" in the title.
- *Not claimed:* immunity, self-healing, autonomous defense, "learns to stop all attacks", LLM judge in the loop.

**Mechanism in QAT.**
- Probe corpus + seeded mutation + real MCP fixtures (vulnerable/hardened) + existing frozen sets (memo 05's 300-call `ordinary2.jsonl` is unused and could be an independent benign holdout; verify its status with the lead).
- Candidate policy/rule families in Aegis; shadow mode logs would-block decisions without enforcing; compare to current policy on frozen traces; measure coverage and FP.
- Oracle approves promotion (R2/R3); receipts record rule version, evidence digest, evaluation corpus hash, approval; rollback on regression.
- Adversary: an adaptive mutant/LLM red team attempts to evade; the evaluator's deterministic oracle judges observed canaries, not an LLM.

**Falsifiable question.** *Does shadow-trial promotion achieve higher attack coverage at a lower false-positive/utility cost than auto-deploy or manual-only rule changes, with verifiable evidence per rule?* Null: no improvement over manual review, or shadow costs outweigh benefits.

**First experiment.** Simulated arms race on MCP fixture suite + attack corpus (memo 05's 229 attacks; use frozen `ordinary2.jsonl` as benign if available); split train/held-out; candidate rules; arms: manual-only, auto-deploy, shadow+held-out+human, shadow without human. Metrics: attack coverage, benign false-positive rate, utility, time-to-promote, regression rate, number of rules reverted; per-rule evidence bundle verified offline. No live production traffic.

**Anti-claims / traps.** Overfitting and Goodhart; attacker adapts; distribution shift; FP budget is a policy choice; shadow evaluation can leak if not contained; "immune" language invites overclaim; never auto-deploy; don't use production traces without consent/redaction; do not claim auto-defense or self-healing.

**Effort/sequence.** 3–5 weeks for simulation; 2 months for a paper section. **Good as an evaluation/methodology section, not the flagship.**

---

### F7 — Tamper-Costly Finality: evidence, sampled audit, and bonds

**Thesis.** Cryptographic integrity makes tampering *evident*; economic mechanisms can make it *costly*. Combine QAT receipts, deterministic replay/verification, random audits, bonds/slashing, proper scoring, and insurance/underwriting hooks into a formal "tamper-costly" finality layer. Finality is not only "append-only"; it is "falsifying this record is detectable and expensive, and correcting it is feasible".

**Novelty ledger.**
- *Borrowed:* random audit deterrence; proper scoring/peer prediction; UMA optimistic oracle; Kleros; BE-CTDE's incentive conditions and "perfect detection unnecessary"; AI-Control Games' game-theoretic protocol evaluation; Algorithmic Insurance; mutual insurance; memo 06's witness panel and market analysis.
- *New:* (a) evidence-specific audit where *recomputation* of a receipt/effect is cheap and deterministic, and human review is reserved for ambiguity; (b) a sampled-audit lottery over QAT receipts with commit-reveal to prevent gaming, and a bond posted by operator/witness; (c) a formal model of "cost of corruption" vs "cost of audit" with false-positive/negative rates and collusion; (d) insurance/underwriting hooks: audited evidence lowers monitoring cost, perhaps premiums; (e) an economic layer alongside cryptographically witnessed finality — "tamper-costly" as a complement to tamper-evidence. Not a token, not a live financial product.
- *Not claimed:* that any of this is legally enforceable, that bonds make lying impossible, that insurance transfers liability, or that a token would be lawful/desirable.

**Mechanism in QAT.**
- Audit sampling: a verifier (or independent auditor) selects receipts via a commit-reveal randomness beacon; re-runs the deterministic checks (hash/diff/policy/certificate) and, where feasible, replays the probe/trial; human panel reviews ambiguity.
- Bonds: a licensed partner/operator posts a bond; a proven misstatement triggers a contractual penalty/slashing (off-chain contract first; no token). Reviewer scoring: proper scoring on resolved cases; random second review; conflict checks; no contingent fees.
- Evidence: audit reports, deviations, slashing/compensation events are signed and linked to receipts; anonymised aggregates feed underwriting (memo 06).
- Formal/game model: extend AI-Control Games or a simple audit game with QAT detection technology; derive conditions; simulate.

**Falsifiable question.** *For a given detection rate and bond size, can sampled audits + evidence reduce the expected gain from falsifying receipts below zero at lower cost than universal review, while preserving honest-operator participation?* Null: audit/bond economics don't close under realistic assumptions, or collusion dominates.

**First experiment.** Analytic model + simulation only. Parameters: audit probability p, detection probability d (recompute + human review), bond B, gain from fraud G, capital cost, collusion probability, FP/false-accusation rate. Compare universal review, random audit, bond-only, hybrid; sensitivity; report assumptions. Then a small reviewer-incentive experiment (if resources and ethics approval) on proper scoring vs flat fee on synthetic cases. No customer funds, no token.

**Anti-claims / traps.** "Stake = truth"; token/securities law; capital lockup; poor reviewers can't participate; rich attackers can bond; collusion/bribery; tail risks; regulator/insurer acceptance; "costly" is not "impossible"; do not launch a token/staking product; do not accept customer funds; do not claim liability transfer; no real-money audit lottery.

**Effort/sequence.** 2–3 weeks for a model/simulation paper; 3–6 months if a licensed partner wants a pilot. **High intellectual novelty, high legal/economic risk; keep in research mode.**

---

### F8 — Evidence-Carrying Control Evaluations (ECCE)

**Thesis.** Control evaluations should be *evidence-carrying* and reproducible. A hybrid harness executes effect-critical steps in a real confined sandbox (Aegis), simulates external services explicitly, records every action/decision/approval as a replayable artifact, and lets independent verifiers reproduce reported safety/usefulness numbers. This aims to address SCE's open problems (untrusted simulators, hybrid real/simulated environments, post-hoc/counterfactual use) and gives frontier labs an audit-grade evaluation substrate.

**Novelty ledger.**
- *Borrowed:* Redwood SCE and its reported fidelity/efficiency results; ControlArena settings/protocols; Ctrl-Z/BashBench; AI-Control Games; Anthropic harness design; agrepl replay; AAC/OTel correlation; QAT receipts.
- *New:* (a) a **protocol and artifact** for evidence-carrying control evals: per-action receipts, signed decisions, replayable transcripts, independent verifier; (b) **hybrid fidelity**: run the effects that matter for attack success in the real sandbox, simulate the rest, and label the boundary; (c) **untrusted-simulator cross-checks**: for executable sub-steps, compare simulated claims to real execution; for non-executable parts, report the trust assumption explicitly; (d) **third-party reproduction** of safety estimates; (e) open protocol/dataset for attacks/monitors. This is an evaluation-methodology contribution, not a new monitor.
- *Not claimed:* that evidence crowds out protocol design; that ECCE is a safety proof; that SCE is invalid; that QAT can reproduce Redwood/Anthropic results without their settings/access; "first control evaluation".

**Mechanism in QAT.**
- Harness: attack-policy model; environment = Aegis-sandboxed tools + simulated services; monitor under test (LLM or QAT probe/policy); audit budget; human/Oracle optional. Every action and monitor decision recorded; every simulated reply labelled; every terminal outcome has a receipt.
- Independent verifier: replays deterministic parts, checks receipts, recomputes safety/usefulness from raw logs (not from a summary); reports where simulation is assumed.
- Collaboration: use open ControlArena settings, LinuxArena/BashArena where permitted, and QAT MCP fixtures; work with Redwood/UK AISI/academic groups; pre-register protocol; publish raw traces (redacted) and code.
- Possible uses beyond evaluation: post-incident counterfactuals (replay an incident with a different monitor/policy), training monitors on attack strategies (as SCE suggests), and third-party audit of vendor monitor claims.

**Falsifiable question.** *Does adding execution receipts and replay to SCE-style evaluations preserve fidelity to executed ground truth (within CIs) while improving auditability/reproducibility and reducing simulator error on effect-critical steps?* Null: overhead/noise outweighs auditability, or hybrid fidelity is worse than pure simulation/execution.

**First experiment (pilot).** Replicate a small SCE-style setup on open models/open environments: compare executed, simulated, and hybrid (Aegis-executed effects) safety estimates; measure error vs execution, audit verification time, mismatch detection, cost. Use ~5–10 settings × ~20–50 trajectories (pilot; power analysis first). Pre-register. Do not claim lab-scale results from a pilot. If Redwood/UK AISI willing, run a subset with their protocol; otherwise publish protocol + open pilot and invite reproduction.

**Anti-claims / traps.** SCE's attack-success judge is an LLM; simulator can be untrusted; eval-aware models; running attacks safely; no real deployment; no comparison to unpublished lab numbers; no "safety proof"; licensing/data; human subjects if any; do not claim "we evaluated Claude/GPT" without access and protocol.

**Effort/sequence.** 4–8 weeks for a pilot with open models/open settings; 2–3 months for a credible paper with collaborators. **Highest frontier-lab attention; requires external collaboration and careful ethics.**

---

### Fusion ranking

| Fusion | Novelty (my view) | Build cost | Frontier attention | Risk | Recommendation |
|---|---|---|---|---|---|
| **F1 ETX** | Medium-high in evidence/benchmark; low in transaction idea | Medium | Medium-high (agent reliability/containment) | Medium (semantics overclaim) | **Do first**; anchor the paper |
| **F2 PCE** | Medium-high (verdict/finding certificates; small checker) | Low-medium | Medium-high (verifiability, audit) | Medium (policy/spec correctness) | **Do first**; bundles with F1 |
| **F3 EMC** | High (observed-effect capability synthesis) | Medium | Medium (agent security; enterprise) | Medium (overfit/false denials) | **Do second**; check IAM prior art |
| **F4 Replay-as-Oracle** | Medium (differential oracle + evidence; agrepl/SCE prior) | Medium | Medium-high (time compression) | Medium-high (fidelity claims) | **Do in parallel**; keep claims narrow |
| **F5 CPA** | Medium (signed settled graph; responsibility tensor prior) | Medium | Medium (incident/dispute) | Medium (provenance overclaim/privacy) | Do as demo/section |
| **F6 Shadow-Trial Promotion** | Low-medium (promotion protocol) | Low-medium | Medium (eval methodology) | Medium (overfit/auto-deploy) | Evaluation section; no headline |
| **F7 Tamper-Costly Finality** | High (evidence + audit + bonds model) | Low (paper) / high (pilot) | High to policy/econ audience; lower to labs | High (legal/econ/token) | Research paper only; no product |
| **F8 ECCE** | Medium-high (evidence-carrying hybrid control eval) | Medium-high | **Highest to frontier labs** | High (collab/ethics/fidelity) | **Flagship with external partners** |

---

## 6. Traps and the sharp "do not do" list

The list is deliberately blunt. Each item has a why and a safer alternative. If QAT does only ten things on this list, do these: **1, 2, 3, 5, 6, 8, 9, 12, 15, 19.**

### A. Novelty and claims

1. **Do not claim the architecture is novel, "first", or "the only".** Cordon, Atomix, SagaLLM, AGAC, DelegateGuard, OSAP, RBC, SCITT/AAC, agrepl, SCE and others occupy adjacent pieces. A reviewer will find them. *Instead:* cite them, state the delta ("evidence-carrying settlement + measurement"), and make no priority claim.
2. **Do not claim "trustless", "unhackable", "zero-trust", "immutable", "complete", "provably safe", "compliant", "audit-ready", "insurance-grade"** without a defined, evidenced scope. Memo 06's claim discipline is the brand. *Instead:* state the property, the assumptions, and what was not checked.
3. **Do not call "time-skipping" or "10–100x" a result.** It is an internal strategy term. *Instead:* define a denominator (e.g., replay wall-clock per trace, eval episodes per hour) and report it.
4. **Do not let a vendor/draft/blog claim stand in for a measurement.** OSAP is an individual draft; AGAC is a model without deployed measurement; RBC is a working paper; SCE/agrepl numbers are author-reported; "TEE-secured" is a vendor/attestation claim. *Instead:* label and qualify.

### B. Transaction/settlement semantics

5. **Do not claim ACID, serializability, exactly-once, or atomic commit across files/APIs/payments.** No global coordinator; external services do not participate; sagas are not rollback; compensation residue exists; unknown states exist. *Instead:* publish weaker named properties (optimistic local commit, at-most-once with idempotency keys, best-effort compensation) and an anomaly taxonomy.
6. **Do not call rollback/compensation "undo" for external effects.** Payments, messages, and third-party side effects may be irreversible. *Instead:* risk-classify effects; require approval for irreversible; record residue.
7. **Do not hide the "unknown".** If an external call times out after sending, the outcome is unknown; retrying may duplicate. *Instead:* make `unknown` a first-class receipt state, use idempotency keys, reconciliation, and human/Oracle resolution.
8. **Do not claim transaction coverage across unmediated tools.** Aegis/Probe/Oracle only see what crosses them. *Instead:* coverage declaration, dual-sided receipts where possible, and no completeness claim.

### C. Cryptography, privacy, and trust roots

9. **Do not build a general zkML/zkVM/SNARK pipeline for agent logs or "prove the model was honest".** zkVMs have had soundness/completeness bugs (Arguzz: 11 in 3 of 6, $50k bounty after audits); proving cost is high; the predicate must be right. *Instead:* signed receipts + recomputable certificates; use ZK only for a narrow, audited hidden predicate after a cost/benefit case.
10. **Do not call hashed/salted redaction "zero-knowledge" or "anonymous".** QAT's redaction is commitment-based; low-entropy hashes are not anonymization. *Instead:* say "selective disclosure with salted commitments", publish the threat model.
11. **Do not make a TEE the trust root or claim "confidential computing = private/trustless".** Attestation proves measurement on a genuine platform; 2026 physical/side-channel attacks; operator honesty and code correctness are separate. *Instead:* optional attested recorder/witness, independent anchoring, explicit TCB.
12. **Do not build a new receipt format/chain/consensus/witness network as the moat.** Formats are commoditising; SCITT/PQ/registration detail is in memo 01; signed decision receipts already have negative test vectors and multiple implementations. *Instead:* interop, be the best offline verifier, anchor externally. **No chain.**
13. **Do not build general MPC/FHE audit pipelines now.** SoK finds no dominant family; every scheme has side-channel gaps; there is no standard for MPC audit logs. *Instead:* threshold signatures/HSM for witnesses; redaction/selective disclosure; MPC only for a specific aggregate statistic if legal constraints demand it.
14. **Do not accept embedded verification keys or self-asserted timestamps.** Signed Decision Receipts added explicit rejection after a stress test; key provenance and non-equivocation matter. *Instead:* pin keys through an independent channel; anchor time.

### D. AI control and evaluation

15. **Do not put an LLM judge in the verdict slot, or call a control evaluation a safety proof.** Judges are injectable/biased/backdoorable (memo 04); SCE uses an LLM attack-success judge and calls out untrusted simulators; control evals are statistical estimates. *Instead:* deterministic oracles; LLM as monitor under test; pre-register protocols; report utility/safety/CIs.
16. **Do not claim QAT implements AI control, alignment, monitorability, or prompt-injection immunity.** QAT is evidence/containment infrastructure. *Instead:* "we provide an environment/evidence substrate that control evaluations can use".
17. **Do not auto-deploy learned rules from Probe ("immune system").** Auto-evolution overfits, creates false blocks, and is gameable. *Instead:* shadow-trial promotion with held-out validation, FP budget, human approval, rollback, receipts.
18. **Do not use a single attack-success number or average without tails.** Redwood's SCE notes high environment variance and attack selection; a clean average can hide the cases that matter. *Instead:* report per-environment/tail results, CIs, and coverage limits.
19. **Do not pretend simulated tool outputs are real execution, or hide the simulator.** SCE's validation depends on simulator fidelity; untrusted simulators can collude. *Instead:* hybrid real/simulated with explicit labels; cross-check executable steps; state the assumption.
20. **Do not evaluate on the corpus you tuned on.** The 300-call `ordinary2.jsonl` holdout (memo 05) should be used once, frozen; the 229-attack list is already used. *Instead:* new independent holdouts, pre-registration, and report all runs.

### E. Economics, liability, and institutions

21. **Do not become an insurer, underwriting agent, escrow agent, money transmitter, custodian of funds, certification body, or token issuer.** Memo 06's analysis holds. *Instead:* sell evidence/review; partner with licensed entities; supply underwriting data.
22. **Do not claim liability transfer, compliance, or "insurance-grade".** A receipt is not a legal instrument; courts/insurers ask who held the key, what was not recorded, and who can testify. *Instead:* "evidence for review"; a narrow verification warranty only after audit, insurance, counsel, and claims protocol.
23. **Do not launch staking/bonding products or a token.** Bonds require legal/regulatory/actuarial design; "stake = truth" is false; customer funds create licensing/conduct risk. *Instead:* simulate; pilot with a licensed partner only after counsel; no consumer funds.
24. **Do not rely on humans for every tool call.** Human review is slow, expensive, subject to automation bias and rubber-stamping; it is not a safety boundary. *Instead:* risk-tiered thresholds, two-person high-stakes review, post-incident/claims review, measure error rates.
25. **Do not sell "QAT-certified", badges, or a new standards body.** Self-certification is a conflict of interest; a zero-member alliance is not a moat. *Instead:* contribute mappings/test vectors; partner with AIUC/auditors; let licensed parties certify.

### F. Engineering and scope

26. **Do not rebuild containment (hypervisor, kernel module, sandbox, WASM runtime, eBPF LSM) or verify the whole workspace.** Use OS primitives; verify only the trust spine (memo 02/03). *Instead:* buy/use; write the glue and tests; fix fail-closed defaults.
27. **Do not restore untrusted checkpoints/snapshots or use CRIU-style restore as rollback.** Restoring a snapshot reconstructs credentials/capabilities; CRIU requires trusted input; CRI-O ended container restore (memo 02). *Instead:* gVisor/Firecracker with signed/encrypted snapshots and re-applied policy; or workspace trial copy.
28. **Do not claim native/Windows deterministic replay.** rr/Replay.io/agrepl/Temporal have platform/workload limits; model sampling is not deterministic. *Instead:* L0 evidence replay now; deterministic harness for tools; Linux native lane only; state scope.
29. **Do not treat eBPF verifier acceptance as a formal proof or a cross-platform boundary.** Verifier bugs exist; Linux-only; privileged. *Instead:* use as observation/enforcement with fail-closed policy; don't make it the sole trust anchor.
30. **Do not instrument everything or store full prompts by default.** Privacy/PII, legal, and storage risk. *Instead:* data-admission tiers (clear/digest/never), redaction, retention policy, consent, and coverage declaration.

### G. Metaphors and narrative

31. **Do not use "agent OS", "immune system", "kernel", "autonomous defense", "self-healing", "digital immune system", "trust rail", "sovereign evidence room" as public claims.** They are unfalsifiable and invite the wrong comparisons. *Instead:* "reference monitor", "shadow-trial promotion", "evidence layer", "verifier", "anchoring".
32. **Do not lead with cryptography.** The scarce assets are independent verification, deployment, human/organisational acceptance, and loss data. *Instead:* lead with the effect settlement and the verifier; cryptography is plumbing.
33. **Do not make the paper about Anthropic/OpenAI comparisons you cannot run.** You do not have their models/protocols; don't claim "protects Claude/Codex". *Instead:* open models/open settings; invite labs to reproduce; report negative results.

---

## 7. Research-paper outline

### 7.1 Primary paper (recommended)

**Title (working):** *Evidence-Carrying Effect Transactions: Reproducible Containment and Control Evaluation for Tool-Using Agents*

**Alternative titles:**
- *From Sandbox to Settlement: Evidence-Carrying Transactions for Agentic AI*
- *Proof-Carrying Verdicts: Reproducible Evidence for Agent Containment*
- Avoid: "Agent OS", "Trustless Agents", "Immune Agents", "Verifiable AI Safety".

**One-sentence thesis.** Existing agent-containment systems decide or log, but do not produce settlement-grade evidence that a third party can recompute; we define evidence-carrying effect transactions, implement a reference system with an independent verifier, and measure transaction anomalies, replay/control-evaluation fidelity, probe soundness, and audit mechanisms — reporting where the approach fails.

**Abstract (draft, 180–220 words; numbers to be filled only after measurement).**
> Tool-using agents act through files, APIs, payments, and human approvals, yet current defences either gate a call before execution or record a log after it. Neither ties authority, policy decision, observed effect, settlement, and approval into an artifact a third party can verify without trusting the runtime. We present **evidence-carrying effect transactions (ETX)**: a model and reference implementation (QAT Aegis/Probe/Oracle) in which a task-scoped transaction records intent and authority, executes under OS confinement in a trial copy or staged outbox, diffs the observed effects, applies a declarative policy, optionally commits with optimistic preconditions or compensates, and emits an offline-verifiable receipt. We add **proof-carrying evaluations**: policy verdicts and probe findings carry certificates an independent checker can recompute. We evaluate with (i) an AgentJepsen fault-injection benchmark for effect anomalies, (ii) differential replay and hybrid simulated control evaluations against executed ground truth, (iii) canary-based probe soundness, and (iv) a simulation of sampled audits and bonds. We report measured effects, negative results, and explicit non-claims: ETX does not provide ACID, exactly-once, rollback of external effects, or agent alignment.

**Contributions (five; each must be defensible).**
1. **Model/semantics:** define ETX — effect classes, authority, intent, isolation/trial, settlement (commit/compensate/unknown), evidence classes, receipt — and state weaker named properties (intent-durable, optimistic local commit, compensation-completeness, receipt-verifiability, no-completeness claim). Include an **anomaly taxonomy** for agent effects.
2. **Reference implementation:** Aegis (trial/diff/policy/commit/compensate/receipt), Probe (canary PoF), Oracle (signed human escalation), ledger/DAG, independent Rust/WASM/browser verifier, and policy/finding certificates.
3. **Proof-carrying evaluation protocol:** certificate schemas, small checker, differential testing across implementations, soundness statement relative to the policy engine/specification, explicit limits (policy correctness not proved).
4. **Evidence-carrying control evaluations (ECCE):** hybrid real/simulated harness, receipts and replayable transcripts, third-party verification, and a fidelity/auditability comparison with executed/simulated baselines (in collaboration where possible).
5. **Evaluation + artifact:** AgentJepsen benchmark, frozen datasets, seeds, scripts, raw results, negative results, and a reproduction guide. Maybe a sixth: **effect-mined capabilities** as a measured authority-reduction study (if time).

**Paper structure (target ~12 pages + appendices).**
1. **Introduction** — the settlement gap; two motivating incidents (one where a signed log exists but no effect evidence; one where a trial copy misleads because reads changed / external effect was unknown); contributions; non-claims.
2. **Related work** — transaction processing; agent tx runtimes (Cordon/Atomix/SagaLLM); capability/effect authorization (AGAC, DelegateGuard, OSAP, IGAC, CaMeL/MAP); receipts/evidence (SCITT, AAC/OTel, Signed Decision Receipts, RBC, PCO); verified policy (Cedar); provenance (PROV-O, semiring, AgentSight, OTel); control evaluation (Ctrl-Z, ControlArena, SCE, AI-Control Games); durable execution/replay (Temporal, DBOS, agrepl, FDB/TigerBeetle). State the delta in one table.
3. **Model** — actors, authority, effects, transactions, receipts, verifier; definitions and properties; threat model (honest-but-curious operator, compromised host, malicious tool, untrusted model, curious counterparty); assumptions (crypto, keys, anchoring, OS confinement, policy authorship).
4. **System** — Aegis architecture (snapshot/trial/diff/policy/commit/compensate/receipt), Probe, Oracle, ledger, anchoring, verifier; data formats; transaction/anomaly records; external effect adapters (outbox/idempotency); policy certificate; browser verifier; confinement and fail-closed behaviour.
5. **Proof-carrying evaluations** — certificate definitions, checker algorithm, soundness relative to policy semantics, differential testing, tamper/mutation tests, limits (policy correctness, spec, TOCTOU, privacy).
6. **Implementation and security analysis** — TCB, key custody, canonicalization, TOCTOU, concurrency, crash points, symlink/path edge cases, redaction/preview privacy, coverage; summarize red-team results (memo 08 if/when available; do not claim before it exists); known open bugs.
7. **Evaluation** — RQ1 ETX anomalies/reliability; RQ2 replay/ECCE fidelity and auditability; RQ3 Probe soundness/canary; RQ4 PCE correctness/overhead; RQ5 authority mining (if included); RQ6 mechanism simulation; RQ7 external validity/utility. Tables with raw counts, CIs, ablations, negative results.
8. **Discussion** — what is proved vs assumed vs measured; where the design fails; deployment lessons; when *not* to use ETX (e.g., simple read-only calls, fully mediated low-stakes workflows); relation to insurance/underwriting (evidence, not liability).
9. **Limitations and threats to validity** — small team, self-authored benchmarks, single-operator deployment, no real insurer/claims data, model/version drift, workload coverage, simulator assumption, no formal end-to-end proof.
10. **Ethics and disclosure** — no real harm; safe fixtures; no customer data; vulnerability disclosure; no offensive tooling; no claims about named labs/models without agreement.
11. **Artifact appendix** — build/run, seeds, environment, raw data, verification commands, conformance vectors, reproduction steps.
12. **References.**

**Claim → evidence matrix (must be filled before submission).**

| Claim | Evidence type | Measurement | What it does not show |
|---|---|---|---|
| ETX receipts are offline-verifiable | Deterministic verifier + independent JS/Rust implementations + tamper corpus | Verification pass/fail on N receipts; tamper detection; verify time | That the recorder was honest; that no effect was hidden |
| ETX reduces a class of effect failures | Fault-injection benchmark | Anomaly rate by class vs baselines; CIs | General safety; performance on all workloads |
| Policy verdicts are independently recomputable | Certificates + differential testing | Agreement rate; mutation detection; checker size/time | Policy correctness; legal compliance |
| Probe findings are observed, not judged | Canary oracle + hardened fixtures + mutation | Confirmed findings; FP/FN on fixtures; re-run reproducibility | Absence of other vulnerabilities; scanner completeness |
| Replay fidelity is measured | Differential replay | Effect-set equality; mismatch taxonomy; time compression | Bit-identical model/native replay |
| ECCE preserves fidelity while improving auditability | Hybrid vs executed vs simulated | Safety estimate error; verification time; reproduction rate | Real-deployment safety; lab-level generalization |
| Sampled audits/bonds can deter | Analytic + simulation | Expected gain conditions; sensitivity; collusion | Legal enforceability; real market behaviour |
| Effect-mined capabilities reduce authority | Mining benchmark | Authority/over-grant reduction; false denials; task success | Robustness to arbitrary distribution shift |

**Venue and timing strategy.**
- **Fast feedback:** IASEAI 2027 / NeurIPS Datasets & Benchmarks / AISafety-style workshop / arXiv. The control-eval and agent-evidence audiences are there; a workshop paper with an artifact and one strong evaluation is better than a premature main-conference submission.
- **Archival systems/security:** USENIX Security, ACM CCS, IEEE S&P — require a mature system, strong evaluation, and independent comparison. Aim for the following cycle after the artifact and one external reproduction.
- **Policy/economics:** a separate paper on F7 (tampered-costly finality) for a mechanism-design/economics venue; do not cram it into the systems paper.
- **Strategy:** publish the artifact and negative results early; invite Redwood/UK AISI/academic collaborators; do not wait for a "complete" system. Credit prior art generously; it increases rather than reduces credibility.

**What would earn serious frontier-lab attention (and what would not).**
- *Earns it:* a **reproducible evaluation methodology** they can run on their own monitors/environments; an artifact that makes their control evals auditable; honest reporting of where it fails; a hybrid real/simulated approach that addresses SCE's stated open problems; pre-registration and third-party reproduction; a small, auditable TCB; a clear non-claim that it is not a safety proof.
- *Does not earn it:* "we can prove your model is honest"; a new receipt format; ZK/MPC/chain plumbing; claims about Claude/GPT without access; comparisons to unpublished lab numbers; a product pitch; a new standards body; "immune system" language; hiding negative results; running attacks on real lab infrastructure without permission.

**Alternative paper framings (if the primary stalls).**
1. **Systems paper:** "Effect Transactions for Tool-Using Agents" — deeper on semantics, Cordon/Atomix comparison, AgentJepsen, crash/concurrency, external adapters. Target USENIX Security/CCS.
2. **Evaluation paper:** "Evidence-Carrying Control Evaluations" — hybrid harness, SCE fidelity, reproducibility, untrusted-simulator checks. Target NeurIPS D&B / IASEAI / control-eval workshop.
3. **Mechanism-design paper:** "Tamper-Costly Finality: Sampled Audits and Bonds for Agent Evidence" — formal model + simulation; target EC/AAMAS/AAAI or a policy workshop. High risk; no token.
4. **Position/short paper:** "From Logs to Settlement: What Agent Accountability Needs from Transaction Processing" — workshop; cite saturation; define ETX; small prototype; invite collaboration.
5. **Standards contribution:** extend the `-00` IETF-style spec (task-12) with ETX records and certificates; feed into SCITT/AAC/OSAP; not a substitute for a paper.

**What would sink the paper.** Overclaiming novelty/safety; no external reproduction; toy-only workloads; an LLM judge in the evidence path; a security bug in the verifier; a privacy leak in traces; unverifiable "first" claims; ignoring Cordon/Atomix/AGAC; claiming legal/insurance effect; inconsistent numbers; un-reproducible artifacts.

---

## 8. Evaluation plan

### 8.1 Principles

1. **Pre-register** questions, conditions, metrics, analysis plan, and exclusions before running. Where a pilot is exploratory, label it.
2. **Freeze** datasets and corpora; keep a holdout never used for tuning; record hashes. (Memo 05's unused `ordinary2.jsonl` is a candidate benign holdout; verify with the lead and use once.)
3. **Independent replication** by at least one external group before any strong claim. Publish raw logs, seeds, versions, and a one-command reproduction.
4. **Safety and utility together.** Always report benign task success, false blocks, and latency/cost alongside attack coverage or anomaly reduction. A containment system that blocks everything is not a success.
5. **Deterministic oracles first.** LLM judges/monitors are objects under test, not ground truth. If an LLM judge is unavoidable (e.g., SCE-style attack success), report its prompt/model/version and calibration, and cross-check on a human-labeled subsample.
6. **No absence claims.** "No finding" ≠ "no vulnerability". Probe/ECCE results are bounded by their oracle, corpus, and environment.
7. **Legal/ethical review** for human-subject reviewer studies, real API/payment tests, and any use of third-party traces. No production secrets, no real funds, no live attacks without authorization.

### 8.2 Evaluation matrix

| ID | Question | Design | Arms / conditions | Primary metrics | Sample-size guidance | Main threats |
|---|---|---|---|---|---|---|
| **E1 AgentJepsen** | Does ETX reduce effect anomalies? | Fault-injection harness on Aegis + mock external API; randomized crash points, concurrent writers, duplicate delivery, compensation failure | A policy-only; B trial+commit; C +intent/outbox/idempotency; D +compensation records | Anomaly rate by taxonomy class; receipt verification pass; residue; latency p50/p95; false allow/deny | ≥1,000 trials/arm if anomalies ~1–5%; exact binomial CIs; pilot to estimate | Benchmark validity; mock API fidelity; self-authored faults; rare-event underpowering |
| **E2 Receipt verifier** | Can a third party recompute the receipt? | Tamper corpus: mutate every field, node link, tree hash, policy verdict, commit record; verify in Rust/WASM/JS | Valid receipts; single-field mutations; structural mutations; wrong-key; replayed receipt | Detection rate; false accept; verify time; bundle size; cross-impl agreement | 100+ receipts; all single-field mutations; property-based generation | Self-authored verifier; canonicalization blind spots; key-pin assumptions |
| **E3 PCE certificates** | Do verdict/finding certificates allow independent recomputation? | Differential testing + mutation + adversary attempts | Certificates vs signed-only; Rust vs JS verifier; policy rule mutations; forged witnesses | Agreement rate; tamper detection; verifier LOC; verify time; unverifiable rate | 10k generated policy/effect cases; exhaustive small-policy enumeration where possible | Policy engine/spec mismatch; certificate leakage; hidden facts; verifier bug |
| **E4 Probe soundness** | Are confirmed findings actually observed? | Vulnerable/hardened MCP fixtures; canary oracle; mutation of probe corpus; compare scanners; re-run PoF | Probe; scanner baselines; hardened fixture; canary/no-canary | Confirmed findings; FP rate on hardened; FN on mutated vulnerable; reproducibility; time | ≥3 fixtures; 100+ probe variants; independent corpus | Fixture design; canary oracle scope; corpus overfitting; no absence claim |
| **E5 Replay/DST** | How faithfully can recorded traces replay, and what do mismatches reveal? | Scripted sessions + recorded open-model sessions; replay on different host/date; deterministic mocks; classify mismatches | Live vs deterministic harness; same-host vs cross-host; with/without environment record | Effect-set equality; field-level mismatch; mismatch classes; time compression; cost | 20–100 traces; 3 seeds; power analysis for fidelity | Workload representativeness; simulated vs real service fidelity; model-version drift |
| **E6 ECCE** | Does evidence-carrying hybrid control evaluation preserve fidelity and improve auditability? | Pilot on open models/open settings; executed vs simulated vs hybrid; receipts/replay; compare safety/usefulness estimates | Executed; SCE-style simulated; hybrid Aegis-executed; with/without receipts | Safety estimate error vs executed; audit verification time; reproduction success; simulator-error detection | Pilot: 5–10 settings × 20–50 trajectories; power analysis; larger with partners | SCE assumptions; LLM judge; eval-aware models; attack safety; no lab access |
| **E7 Human reviewers** | Does mechanism design improve review accuracy/independence? | Synthetic/redacted cases with known answers; reviewer study (IRB/consent) | Flat fee; proper scoring; two-person; random audit; bond (simulated) | Accuracy; agreement; time; confidence calibration; rubber-stamp rate; cost/case | 12–24 reviewers × 50–100 cases (if feasible); otherwise simulation only | Small n; artificial cases; reviewer selection; deception/ethics; generalizability |
| **E8 Tamper-costly finality** | Under what conditions do audits/bonds deter falsification? | Analytic model + simulation; sensitivity; collusion scenarios | Universal review; random audit; bond-only; hybrid; varying p, d, B, G, capital cost | Expected gain from fraud; honest participation; cost per receipt; false accusations; detection threshold | Grid/sensitivity; Monte Carlo with 10k+ runs; no real funds | Model assumptions; rational-actor simplification; collusion; legal enforceability |
| **E9 External validity** | Does it work outside QAT fixtures? | AgentDojo, ControlArena/LinuxArena/BashArena (where permitted), MCP snapshots, public agent traces | QAT-mediating integrations; baselines | Task success; attack/coverage; coverage declaration; failure classes | Per benchmark norms; pre-register subset | Access/licensing; benchmark contamination; environment mismatch |
| **E10 EMC (if included)** | Do effect-mined capabilities reduce over-grant? | 50–100 task instances; repeated runs; k-run mining; authority-miss expansion | Broad static; hand-minimal; mined-1; mined-k | Authority/over-grant reduction; false denials; task success; consent time; evasion | 50–100 instances × 3 seeds; small user study n≈10–20 | Distribution shift; IAM prior art; consent UI confound; sample selection |

### 8.3 Metrics definitions (avoid denominator games)

- **Anomaly rate:** anomalies in class c / trials in that arm; report raw counts and Wilson 95% CI. Do not aggregate classes without a pre-declared weighting.
- **Receipt verification pass rate:** valid receipts that verify / valid receipts tested; **tamper detection:** mutated receipts rejected / mutations tested.
- **Certificate agreement:** cases where independent checker verdict = reference verdict / cases; report disagreements by category (policy semantics vs canonicalization vs implementation bug).
- **Probe FP/FN:** FP = confirmed findings on hardened/no-canary fixtures / findings; FN = missed planted vulnerabilities / planted vulnerabilities. Report fixture-level and probe-level.
- **Replay effect-set fidelity:** traces whose observed effect set (create/modify/delete + external calls) matches / traces replayed; separately report field-level mismatch rates and `unknown`.
- **Time compression:** live wall-clock / deterministic-harness wall-clock for the same trace set, with hardware/versions; do not extrapolate to "months".
- **Control-eval safety/usefulness:** define safety as probability the monitor catches an attack before undetected success; usefulness as benign task success (or 1 − false-block rate); report the Pareto curve, not one point.
- **Audit cost:** verifications + human minutes per 1,000 receipts; false-accusation rate; honest participation.
- **Authority reduction:** granted permissions count/entropy and unused permissions, at equal task success; report false-denial rate; no single "least privilege score".

### 8.4 Statistical and reporting discipline

- Pre-register primary outcomes; label everything else exploratory.
- Use exact/Wilson CIs for proportions; bootstrap for paired comparisons; report effect sizes, not only p-values.
- For control evals, report per-environment and tail results; the Redwood SCE work notes high between-environment variance and attack selection; averages can mislead.
- Include all runs, including failures; do not drop crashed/aborted trials. Report `unknown` separately.
- Report hardware, OS, tool versions, seeds, commit hashes, and dates.
- Publish negative results and null findings. A well-run null is valuable; a hidden null is a credibility risk.
- Have an external reviewer check the analysis plan before unblinding; share raw data under a redaction protocol.

### 8.5 Benchmarks and collaborations

- **MCP fixtures:** existing vulnerable/hardened `qat-probe` fixtures, expanded for ETX/replay experiments; no third-party servers without authorization.
- **AgentDojo:** established prompt-injection benchmark for utility/safety trade-offs (used by CaMeL, Task Shield, IGAC; memo 04). Use as an external validity check, not as proof of the whole system.
- **ControlArena / LinuxArena / BashArena:** open control-eval settings; use only under their terms and with permission for any hosted infrastructure. Partner with Redwood/UK AISI for protocol design.
- **SCE:** do not copy results; aim to test the *hybrid + evidence* extension on open settings. If collaboration is not possible, publish the protocol and a small open-model pilot.
- **Public agent traces:** only with clear licensing/consent and redaction; synthetic traces are acceptable for early work but limit external validity.
- **Insurance/claims data:** none now; do not use real claims or PII. If a partner provides anonymised data later, pre-register and get legal/DPIA review.

### 8.6 Independent reproduction and artifact

- Two independent verifier implementations (Rust + browser JS; optionally a third language) with shared conformance vectors; memo 01's recommendation.
- An artifact evaluation package: build instructions, pinned dependencies, container/image, seeds, raw logs, scripts to regenerate every table/figure, and a "what is not reproduced" section.
- Invite at least one external group (academic or Redwood/UK AISI-adjacent) to reproduce E1/E4/E6; pay for their time if possible; publish their report even if negative.
- Bug bounty / disclosure process for the verifier and sandbox; no claims of "audited" until an independent audit exists.

### 8.7 What this evaluation will not claim

- That QAT is safe, aligned, or prompt-injection-proof.
- That ETX receipts prove the world matched; that the recorder was honest; that no unmediated action occurred.
- That policy certificates prove the policy is correct or lawful.
- That control evaluations prove monitor safety in deployment; that simulated environments equal real ones.
- That bonds/audits are enforceable or that insurers will accept them; that reviewer accuracy generalizes from a small study.
- That results on open models/settings transfer to frontier labs or production.

### 8.8 Timeline (estimate; not a promise)

- **Weeks 0–4:** E1, E2, E3 v0; E4 expansion; pre-registration for E5/E6.
- **Weeks 5–8:** E5 pilot; E10 pilot; independent replication plan; paper draft (model/system/eval skeleton); red-team (memo 08 integration).
- **Weeks 9–12:** E6 pilot (open settings); E7 protocol/IRB if feasible; E8 simulation; arXiv/workshop submission; artifact v0; external feedback.
- **Months 4–6:** E6/E9 with partners; E7 if approved; paper main submission; two independent verifier implementations; public witness/anchoring pilot.
- **Months 7–12:** external reproduction; archival submission; F7 economics paper; standards contributions.

---

## 9. 90-day plan and kill criteria

### 9.1 Build (in order)

1. **ETX record schema + semantics (Aegis).** Add `intent`, `effect_class`, `compensation`, `unknown`, `settlement` fields to receipts/ledger; define the anomaly taxonomy; version the receipt schema. Keep the existing receipt verifier working; add compatibility tests.
2. **AgentJepsen v0.** Crash points, concurrent writers, duplicate delivery, compensation failure, mock external API; four arms; raw counts. This is the most defensible evaluation and can be built without external dependencies.
3. **Policy verdict trace + PCE-lite.** Emit rule/fact trace; browser/Rust re-evaluation; mutation tests. Build on existing `qat-aegis` policy engine; do not wait for Lean/Cedar.
4. **Probe certificate + corpus.** Wrap existing canary PoF in a finding certificate; mutation tests; frozen benign holdout (`ordinary2.jsonl` if confirmed unused); do not tune on holdout.
5. **ECCE v0.** Replay/harness over MCP fixtures; record environment fields; differential replay report; design the hybrid protocol and pre-register; reach out to Redwood/UK AISI/academics.
6. **Minimal causal DAG (CPA v0).** Nodes for intent/decision/effect/settlement/approval; two or three provenance queries; synthetic incident scenarios.
7. **Oracle review protocol.** Map R0–R3 to effect classes; two-person rule for R3; consent receipt fields; reviewer calibration plan; no bonds/money.
8. **Paper + artifact.** Write the model/system/eval sections early; publish conformance vectors and raw logs; invite reproduction.

### 9.2 Do not start in the first 90 days

- ZK/zkVM circuits; MPC prototypes; FHE; TEE attestation.
- A new receipt format; a chain/consensus; a public witness network (partner/use existing).
- Auto-evolving "immune" policies; any auto-deploy.
- Bond/staking/token/insurance product; any customer funds.
- A custom sandbox/hypervisor; whole-workspace formal verification; CRIU/snapshot-restore.
- Broad "agent OS" claims; comparisons to Anthropic/OpenAI/Claude/Codex.

### 9.3 Success criteria at 90 days

- ETX schema implemented and documented; v0 receipt verifies; schema versioned.
- E1 pilot run with raw data and a pre-registered analysis plan; at least one measurable anomaly class difference or a well-explained null.
- PCE-lite certificate generated for every Aegis policy decision in the test corpus; independent JS/Rust checker agrees on ≥99.9% of generated cases (or disagreements explained).
- Probe finding certificate + canary tests; mutation tests pass.
- E5/E6 protocol pre-registered; at least one external conversation (Redwood/UK AISI/academic) started.
- Paper draft + artifact v0; no safety/novelty overclaims; claims matrix filled with "to be measured" where needed.
- Red-team findings addressed or disclosed (memo 08); no unpatched critical verifier/sandbox issue.

### 9.4 Kill criteria (be willing to stop)

- **E1:** no measurable ETX benefit on the anomaly suite after a fair baseline; or the benefit is entirely explained by existing policy checks. → Narrow to audit/PCE; do not market ETX.
- **E2/E3:** independent verifier cannot reproduce verdicts, or mutations pass, or the checker is as large/complex as the runtime. → Redesign certificate; do not claim independent verification.
- **E4:** Probe findings require an LLM judge or cannot be reproduced from evidence. → Stop; findings are not settlement-grade.
- **E5/E6:** replay/ECCE fidelity is not better than existing baselines, or untrusted-simulator risk is unmanageable. → Publish negative results; pivot to deterministic fixtures only.
- **External:** no external group will reproduce or use the verifier within 6 months; no design partner for evidence review; insurers/auditors show no interest. → Fall back to verifier/tooling, or a focused research artifact; do not scale institutional play.
- **Security:** a critical break in receipts/verifier/sandbox that cannot be fixed quickly. → Pause claims; disclose; audit; rebuild trust (memo 06's claim discipline).

### 9.5 Decisions requested from the lead

1. **Approve ETX + PCE as the 90-day research core**, with ECCE as the partner-dependent flagship; defer ZK/MPC/TEE/immune/auto-evolve.
2. **Freeze the claim register** for this wave: no "first", no "ACID", no "immune", no "agent OS", no "liability", no "zero-knowledge"; require citations to Cordon/Atomix/AGAC/OSAP/SCITT/RBC in any public note.
3. **Authorize the holdout policy:** `ordinary2.jsonl` used at most once as a frozen benign set; all new evaluation sets pre-registered; no tuning on holdout.
4. **Authorize an external collaboration budget/outreach** (Redwood, UK AISI, one academic group; artifact review) and a small independent reproduction fund if possible.
5. **Decide the human-subject and legal boundary:** reviewer study with IRB/consent; no real funds; no legal/insurance claims; counsel review before any witness/audit pilot.

---

## 10. Open questions and watchlist

### 10.1 Questions QAT should answer before scaling

1. **ETX:** Which anomaly classes actually occur in agent workloads, and which are already prevented by a simple policy gate? Does intent logging help when external APIs are not idempotent? What is the right `unknown`-state protocol with a non-cooperative external service? Can receipts remain compact when effect sets are large (trees, databases, object stores)?
2. **PCE:** What is the smallest honest TCB for a verdict checker — a few hundred lines of Rust, a Datalog engine, Cedar, or Lean? Can policy correctness be tested rather than proved (property-based tests, mutation, differential testing)? How do certificates handle hidden facts, privacy, and redaction? What is the cost/latency in the gate path?
3. **EMC:** Does effect-mined least authority survive task distribution shift and model/tool updates? What is the prior art in cloud IAM policy mining, and how does EMC differ? Is consent comprehension improved by a diff, or does it increase approval fatigue? Can authority be *delegated* to subagents with the same guarantees?
4. **Replay/ECCE:** Which dependencies remain unrecorded in real agent stacks (DNS, CDN, time zones, model serving, nondeterministic kernels)? Can a simulator be audited or challenged by a third party? Does evidence-carrying add fidelity or only auditability? What is the right hybrid split: which steps must execute for attack success to be credible?
5. **CPA:** What is the minimal provenance graph that answers real incident questions without exploding? Can it support "minimal witness" and "counterfactual" queries with verifiable answers? How to avoid implying legal blame while remaining useful to insurers/auditors?
6. **Mechanism design:** What is the actual error rate and automation-bias profile of human reviewers of agent evidence? Can proper scoring improve it without perverse incentives? What bond size would deter a rational operator, and can an attacker with capital simply post it? Who is the auditor of the auditor?
7. **Economics:** Which of the moat elements actually converts — verifier adoption, deployment, loss data, insurer acceptance, or neutrality? What would a design partner pay for, and for which artifact? What is the cost of an independent reproduction?
8. **Standards:** Will SCITT/AAC/OSAP/Signed Decision Receipts converge, or remain a zoo? Should QAT adopt one profile now or stay format-agnostic? What does the OTel GenAI stabilization timeline look like? How should PQ agility be planned (memo 01)?
9. **Security:** What breaks when an attacker controls the tool, the host, or the key? What is the residual risk after a verifier bug? How does QAT handle a compromised operator or witness? What is the incident-response and disclosure plan?
10. **Legal/ethical:** Is a signed receipt admissible, and under what foundation? What are the cross-border data issues? How should human-subject review studies be designed to avoid coercion or deception? What can QAT say about liability without giving legal advice?

### 10.2 Watchlist (re-check before committing)

- **Agent transactions:** follow-ups to Cordon/Atomix/SagaLLM; any peer-reviewed evaluation or production deployment; new work on effect isolation/outbox/idempotency.
- **Agent authorization:** AGAC deployment measurements (if any); DelegateGuard/OSAP/ACT/SCITT profile adoption; OSAP companion consent-receipt document; IETF WIMSE/SCITT work on agent identity and delegation.
- **Receipts/evidence:** revisions of Signed Decision Receipts, AAC, AAC+OTel; negative test vectors and verifier bugs; Rekor/SCITT witness adoption; selective-disclosure proposals.
- **Control evaluation:** Redwood SCE follow-ups (hybrid, untrusted simulator, multi-agent); ControlArena updates; UK AISI/Anthropic monitor evaluations; AI-Control Games applications; attack-selection/tail methodology.
- **Deterministic systems:** TigerBeetle/FDB DST write-ups; agrepl follow-ups; deterministic simulation for agent stacks; durable execution for AI agents (Temporal/DBOS/Inngest).
- **Cryptography:** zkVM audits/bugs (Arguzz follow-ups); TEE attack record (memo 01); FHE/MPC deployment for AI; threshold signatures/witness adoption; PQ migration advisories.
- **Mechanism design/insurance:** random audit/bond experiments; UMA/Kleros evolution; AI liability insurance capacity and exclusions; mutual insurance proposals; regulator guidance; AIUC-1 independent evaluator pilot (memo 06).
- **Market/strategy:** gateway/platform bundling of evidence; insurer acceptance of third-party evidence; buyer willingness to pay; competitor moves (memo 06 watchlist).

### 10.3 What would change the conclusions

- A peer-reviewed **independent evaluation** of Cordon/Atomix showing they already produce portable evidence or that their runtime approach removes the anomalies QAT targets. → Re-scope ETX to evidence/benchmark only.
- **Independent verifier reproduction** by a credible external group. → Raises confidence; could make QAT the reference implementation.
- A **serious break** in QAT's receipts/verifier/sandbox or a demonstrated forgery. → Pause claims, fix, audit; the credibility cost is larger than any feature gain.
- **Frontier lab collaboration** on ECCE. → Doubles the value of the evaluation paper; changes priority from F1/F2 to F8.
- **Standards convergence** (SCITT/AAC/OSAP/OTel) that makes QAT's format redundant. → Be the verifier/integrator; do not fight.
- **Insurer/auditor acceptance** of QAT evidence in a real claim. → Changes the institutional play from "explore" to "scale"; invest in loss data.
- **Legal/regulatory change** on agent liability/insurance. → Adjust F7/06; not a technical trigger.
- **Security/trust incident** in the broader agent ecosystem (e.g., a widely used MCP server breach with signed receipts). → Raises demand for evidence; QAT must be ready with honest, verified artifacts, not opportunistic claims.

---

## Appendix A — Primary sources

All URLs accessed **2026-12-26** unless the source states a different date. Labels as defined at the top. I include sources cited via prior memos where I did not re-fetch them; those are marked `(via memo 0x)`.

### A.1 QAT internal (not external evidence)

- [research/01 — Frontier Cryptography and Agent Receipts](01-frontier-cryptography-and-receipts.md)
- [research/02 — Sandbox, Blackbox, and Time-Travel Replay](02-sandbox-replay-blackbox.md)
- [research/03 — Verification and Changelog Engine](03-verification-and-changelog-engine.md)
- [research/04 — Agent Security, MCP Fuzzing, and AI Control](04-agent-security-and-mcp-fuzzing.md)
- [research/05 — Local Shiny Hunt](05-local-shiny-hunt.md)
- [research/06 — Strategy and Moat](06-strategy-and-moat.md)
- [research/07 — Sandbagging Audit](07-sandbagging-audit.md)
- [`crates/qat-aegis/src/lib.rs`](../crates/qat-aegis/src/lib.rs) — Aegis module documentation and honest-boundary statements.
- Shared task definitions task-9 (Probe) and task-10 (Oracle); task-14 (this memo). Task statements are internal; not independent evidence.

### A.2 Transaction processing, databases, durable execution

- [Garcia-Molina & Salem, "Sagas", SIGMOD 1987](https://dl.acm.org/doi/10.1145/38713.38742) `[PEER]`
- [Mohan et al., "ARIES", ACM TODS 1992](https://dl.acm.org/doi/10.1145/128765.128770) `[PEER]` (metadata/DOI; ACM page blocked full text)
- [Kung & Robinson, "On Optimistic Methods for Concurrency Control", ACM TODS 1981](https://dl.acm.org/doi/10.1145/319566.319567) `[PEER]` (classic OCC reference; cited via title/metadata)
- [Ports & Grittner, "Serializable Snapshot Isolation in PostgreSQL", VLDB 2012](http://vldb.org/pvldb/vol5/p1850_danrkports_vldb2012.pdf) `[PEER]`
- [PostgreSQL, "Transaction Isolation"](https://www.postgresql.org/docs/current/transaction-iso.html) `[SHIPPED]`
- [Thomson et al., "Calvin", SIGMOD 2012](https://dl.acm.org/doi/10.1145/2213836.2213838) `[PEER]`
- [FoundationDB paper](https://www.foundationdb.org/files/fdb-paper.pdf) `[SHIPPED/paper]`
- [FoundationDB, "Client Testing" (simulator)](https://apple.github.io/foundationdb/client-testing.html) `[SHIPPED docs]`
- [Jepsen consistency models](https://jepsen.io/consistency) `[SECONDARY]`
- [SagaLLM, arXiv:2503.11951](https://arxiv.org/abs/2503.11951) `[PREPRINT]`; [PVLDB vol. 18 PDF](https://www.vldb.org/pvldb/vol18/p4874-chang.pdf) `[PEER]`
- [Atomix, arXiv:2602.14849](https://arxiv.org/abs/2602.14849) `[PREPRINT]`
- [Cordon, arXiv:2606.17573](https://arxiv.org/abs/2606.17573) `[PREPRINT]`
- [AGAC, arXiv:2611.40914](https://arxiv.org/abs/2611.40914) `[PREPRINT]`
- [Temporal, "Workflows"](https://docs.temporal.io/workflows) `[SHIPPED docs]`
- [Temporal blog, "Of course you can build dynamic AI agents with Temporal"](https://temporal.click/blog/of-course-you-can-build-dynamic-ai-agents-with-temporal) `[BLOG]`
- [DBOS, "What Is Durable Execution?"](https://www.dbos.dev/durable-execution) `[SHIPPED docs]`
- [TigerBeetle, "Protocol-Aware Deterministic Simulation Testing" (2026-08-20)](https://tigerbeetle.com/blog/2026-08-20-protocol-aware-dst/) `[BLOG]`
- [Antithesis, "What is Antithesis?"](https://antithesis.com/product/what_is_antithesis/) `[VENDOR]` (linked from TigerBeetle post; not independently evaluated)

### A.3 Deterministic replay, agent transactions, agent authorization

- [agrepl, "Deterministic Replay for AI Agent Systems", arXiv:2607.16200](https://arxiv.org/abs/2607.16200) `[PREPRINT]`
- [DelegateGuard, arXiv:2610.16005](https://arxiv.org/abs/2610.16005) `[PREPRINT, workshop]`
- [Intent-Governed Tool Authorization, arXiv:2606.22916 (v5)](https://arxiv.org/abs/2606.22916) `[PREPRINT]`
- [OSAP, "Capability Tokens for Local Agent Delegation", draft-zeng-osap-capability-tokens-00](https://datatracker.ietf.org/doc/draft-zeng-osap-capability-tokens/00/) `[DRAFT, individual, 2026-11-20]`
- [Receipt-Bound Capabilities, Zenodo 18601631 (2026-02-10)](https://zenodo.org/records/18601631) `[WORKING PAPER]`
- [Agent Capability Control, Zenodo 18704577 (2026-02-19)](https://zenodo.org/records/18704577) `[WORKING PAPER — low quality; cautionary example only]`
- [Dennis & Van Horn, "Programming Semantics for Multiprogrammed Computations", CACM 1966](https://doi.org/10.1145/365230.365252) `[PEER]`
- [Saltzer & Schroeder, "The Protection of Information in Computer Systems", 1975](https://doi.org/10.1109/PROC.1975.9939) `[PEER]`
- [Miller, "Robust Composition" (PhD, 2006)](https://jscholarship.library.jhu.edu/server/api/core/bitstreams/c2c3ea50-2613-47a7-b33c-9383c706ee63/content) `[PEER thesis]`
- [Birgisson et al., "Macaroons", NDSS 2014](https://www.ndss-symposium.org/ndss2014/ndss-2014-programme/macaroons-cookies-contextual-caveats-decentralized-authorization-cloud/) `[PEER]`
- [Biscuit authorization tokens](https://www.biscuitsec.org/) `[SHIPPED docs]`
- [Klein et al., "seL4: Formal Verification of an OS Kernel", CACM 2010](https://doi.org/10.1145/1743546.1743574) `[PEER]`
- [CaMeL, arXiv:2503.18813](https://arxiv.org/abs/2503.18813) `[PREPRINT]` (via memo 04)
- [MAP, arXiv:2611.35948](https://arxiv.org/abs/2611.35948) `[PREPRINT]` (via memo 04)
- ["Signed, Sealed, Leaked", arXiv:2611.06585](https://arxiv.org/abs/2611.06585) `[PREPRINT]` (via memo 04)
- ["Attenuation, Not Approval", CACM blog](https://cacm.acm.org/blogcacm/attenuation-not-approval/) `[BLOG]` (search-indexed; not fetched in full)

### A.4 Proof-carrying code, verified policy, formal methods

- [Necula, "Proof-Carrying Code", POPL 1997](https://dl.acm.org/doi/10.1145/263699.263712) `[PEER]`
- [Appel & Felten, "Proof-Carrying Authentication", CCS 1999](https://dl.acm.org/doi/10.1145/319709.319718) `[PEER]`
- [Avni et al., "Super-intelligence Survival Guide: Verification via Proof-Carrying Output", ePrint 2026/994](https://eprint.iacr.org/2026/994) `[PREPRINT]`
- [Cedar, "Security of Cedar"](https://docs.cedarpolicy.com/other/security.html) `[SHIPPED docs]`
- [AlphaProof Code, arXiv:2612.26424](https://arxiv.org/abs/2612.26424) `[PREPRINT]` (via memo 03)
- [Klein et al., seL4](https://doi.org/10.1145/1743546.1743574) `[PEER]`

### A.5 Provenance and observability

- [W3C, "PROV-O: The PROV Ontology" (2013)](https://www.w3.org/TR/prov-o/) `[STANDARD]`
- [Green, Karvounarakis, Tannen, "Provenance Semirings", PODS 2007](https://dl.acm.org/doi/10.1145/1265530.1265535) `[PEER]`
- [Cheney, Chiticariu, Tan, "Provenance in Databases: Why, How, and Where" (2009)](https://doi.org/10.1561/1900000006) `[PEER survey]`
- [Lamport, "Time, Clocks, and the Ordering of Events in a Distributed System", CACM 1978](https://doi.org/10.1145/359545.359563) `[PEER]`
- [OpenTelemetry GenAI semantic conventions repository](https://github.com/open-telemetry/semantic-conventions-genai) `[SHIPPED, unstable]`
- [Palanisamy & Mih, "OpenTelemetry Correlation Extension for Agent Action Capsules", draft-palanisamy-scitt-aac-otel-00 (2026-10-02)](https://datatracker.ietf.org/doc/draft-palanisamy-scitt-aac-otel/00/) `[DRAFT, individual]`
- [AgentSight, ACM workshop 2026](https://doi.org/10.1145/3766882.3767169) `[PEER, workshop; abstract only, ACM page blocked]`
- [Hu et al., "Responsible Agentic AI Requires Explicit Provenance", arXiv:2605.17169](https://arxiv.org/abs/2605.17169) `[PREPRINT, under review]`
- [OpenLineage, "Toward More Precise Lineage: Explicit Lineage Facets"](https://openlineage.io/blog/explicit-lineage/) `[BLOG]`

### A.6 Receipts, transparency, cryptography, TEE, zk/MPC

- [IETF RFC 9942 — COSE Receipts](https://www.rfc-editor.org/rfc/rfc9942.html) `[STANDARD, June 2026]`
- [IETF RFC 9943 — SCITT Architecture](https://www.rfc-editor.org/rfc/rfc9943.html) `[STANDARD, June 2026]`
- [IETF RFC 8785 — JSON Canonicalization Scheme (JCS)](https://www.rfc-editor.org/rfc/rfc8785.html) `[STANDARD]`
- [IETF RFC 8032 — Edwards-Curve Digital Signature Algorithm (EdDSA)](https://www.rfc-editor.org/rfc/rfc8032.html) `[STANDARD]`
- [Farley, "Signed Decision Receipts for Machine-to-Machine Access Control", draft-farley-acta-signed-receipts-01 (2026-04-25)](https://datatracker.ietf.org/doc/draft-farley-acta-signed-receipts/01/) `[DRAFT, individual; later revisions exist]`
- [Arguzz, "Testing zkVMs for Soundness and Completeness Bugs", arXiv:2509.10819](https://arxiv.org/abs/2509.10819) `[PREPRINT]`
- [SoK: Confidential Transformer Inference and Retrieval-Augmented Generation, ePrint 2026/1544](https://eprint.iacr.org/2026/1544) `[PREPRINT]`; [IACR news item 29134 (2026-08-03)](https://iacr.org/news/item/29134) `[ANNOUNCEMENT]`
- [IETF RFC 9591 — FROST](https://datatracker.ietf.org/doc/rfc9591/) `[STANDARD]`
- [MP-SPDZ documentation](https://mp-spdz.readthedocs.io/) `[SHIPPED docs/research framework]`
- [C2SP `tlog-witness` v1.1.0 (2026-10-07)](https://c2sp.org/tlog-witness) `[SHIPPED spec]` (also in memo 01; I fetched the spec page)
- [Sigstore Rekor](https://docs.sigstore.dev/logging/overview/) `[SHIPPED docs]` (via memo 01)
- TEE attack record (TEE.fail, DDRrop, Battering RAM, WireTap), Apple PCC, FlashProve, PCO details, SD-JWT/BBS, C2PA, AP2/x402/ACP, PQC: **see memo 01**, not re-fetched here.

### A.7 AI control and harness design

- [Greenblatt et al., "AI Control: Improving Safety Despite Intentional Subversion", arXiv:2312.06942](https://arxiv.org/abs/2312.06942) `[PREPRINT]`
- [Ctrl-Z, arXiv:2504.10374](https://arxiv.org/abs/2504.10374) `[PREPRINT]`; [Redwood blog](https://blog.redwoodresearch.org/p/ctrl-z-controlling-ai-agents-via) `[BLOG]`
- [ControlArena](https://control-arena.aisi.org.uk/) `[SHIPPED docs]` (UK AISI/Redwood)
- [Redwood, "Simulated Control Evaluations" (2026-10-24)](https://www.redwoodresearch.org/blog/simulated-control-evaluations) `[BLOG]`; [paper arXiv:2610.31593](https://arxiv.org/abs/2610.31593) `[PREPRINT]`
- [Griffin, Thomson, Shlegeris, Abate, "Games for AI Control", IASEAI 2026](https://doi.org/10.1609/iaseai.v2i1.43025) `[PEER]`
- [Anthropic, "Harness design for long-running apps" (2026)](https://www.anthropic.com/research/harness-design-long-running-apps) `[BLOG]`
- [Anthropic, "Effective harnesses for long-running agents"](https://www.anthropic.com/engineering/effective-harnesses-for-long-running-agents) `[BLOG]`
- MCP security, judge attacks, Guardian, control-eval details: **see memo 04**.

### A.8 Mechanism design, liability, insurance

- [Gneiting & Raftery, "Strictly Proper Scoring Rules, Prediction, and Estimation", JASA 2007](https://doi.org/10.1198/016214506000001437) `[PEER]`
- [Miller, Resnick, Zeckhauser, "Eliciting Informative Feedback: The Peer-Prediction Method", Management Science 2005](https://doi.org/10.1287/mnsc.1050.0381) `[PEER]`
- [IJCAI 2023 survey, "Game-theoretic Mechanisms for Eliciting Accurate Information"](https://www.ijcai.org/proceedings/2023/740) `[PEER survey]`
- [PCAOB economic/risk analysis conference paper on random inspections](https://assets.pcaobus.org/pcaob-dev/docs/default-source/economicandriskanalysis/conference/conference---spring/session_2_aobdia_castellani_richardson.pdf?sfvrsn=9b5972fd_1) `[SECONDARY/professional]` (PDF; not fetched in full)
- [Huang et al., "BE-CTDE: Blockchain-Enabled Multi-Agent Reinforcement Learning with Anomaly Detection and Token Economics", arXiv:2610.34121](https://arxiv.org/abs/2610.34121) `[PREPRINT, submitted]`
- [UMA documentation — optimistic oracle and DVM](https://docs.uma.xyz/faqs) `[SHIPPED docs]`
- [Gabison & Xian, "Inherent and emergent liability issues in LLM-based agentic systems: a principal-agent perspective", REALM 2025](https://aclanthology.org/2025.realm-1.9/) `[PEER, workshop]`
- [Bertsimas & Orfanoudaki, "Algorithmic Insurance", arXiv:2106.00839 (v1 2021; v4 Nov 2026)](https://arxiv.org/abs/2106.00839) `[PREPRINT]`
- [Afroze, "When Algorithms Sail Without Owners: Insurance Design for Agentic AI Harm", AAAI Spring Symposia 2026](https://doi.org/10.1609/aaaiss.v8i1.42536) `[PEER, abstract/metadata; not full text]`
- [Parasuraman & Riley, "Humans and Automation: Use, Misuse, Disuse, Abuse", Human Factors 1997](https://doi.org/10.1518/001872097778543886) `[PEER]`
- Armilla, Cowbell, AIUC-1, DLA Piper, Kleros, Aqaba, market/insurance facts: **see memo 06**; not re-fetched here.

---

## Appendix B — Verification log and limits

**What I did.**
- Read the seven prior memos at least at the level of headings and executive summaries, and read key sections of 01–06 in more depth; I did not read memo 07 in full. I read the in-flight Aegis module documentation and inspected the Probe/Oracle crate stubs and task definitions.
- Searched and fetched primary pages for the 2025–2026 sources listed in Appendix A: arXiv abstracts/HTML, IETF Datatracker drafts, RFC pages, ACL Anthology, AAAI/OJS pages, Zenodo records, official docs (Temporal, DBOS, FoundationDB, PostgreSQL, Cedar, OpenTelemetry, UMA, MP-SPDZ), and foundation blogs (Anthropic, Redwood, TigerBeetle, IACR).
- Recorded source labels, dates, and the fact that several 2026 items are preprints/drafts/working papers.

**What I did not do.**
- I did not run QAT code, `cargo test`, the Aegis demo, the browser verifier, or any Probe/Oracle tests. No benchmark, crash, replay, audit, or proof was reproduced.
- I did not read the full text of every paper. For Cordon, Atomix, AGAC, DelegateGuard, IGAC, SCE, agrepl, BE-CTDE, and several others, I relied on the abstracts (and, for a few, search-indexed excerpts). Full-text claims about evaluation details may differ.
- I did not read the full text of "When Algorithms Sail Without Owners" (AAAI) or AgentSight beyond the abstract/metadata.
- I did not verify the cryptographic constructions, the SCITT RFCs' test vectors, or any implementation claims (e.g., Signed Decision Receipts' 11 implementations).
- I did not re-fetch the 2026 market/insurance facts; those rely on memo 06 (dated 2026-12-26).
- I did not inspect files outside `research/` beyond read-only listings and the Aegis/Probe/Oracle crates; I did not read `research/10-repo-hunt.md` (it appeared during my run and was not required).

**Access failures and partial reads.**
- The ACM Digital Library ARIES DOI page returned HTTP 403 (Cloudflare); Calvin was read through DOI metadata and the search-indexed abstract. I did not read the full papers.
- The SSI PDF host redirected; I cite the VLDB URL from the researchr record and the PostgreSQL mailing-list note; I did not read the PDF full text.
- The FoundationDB paper is a PDF; my fetch tool did not support `application/pdf`, so I relied on the TigerBeetle blog's characterization, the FDB client-testing docs, and the known paper. Treat details as unverified.
- AgentSight's ACM page returned HTTP 403; the abstract came from the search result.
- ACL Anthology and the AI-Control Games page were fetched; the Afroze AAAI page was not fetched, and only metadata plus a search-indexed abstract were available.
- I read the capability-token draft, OSAP draft, AAC OTel draft, and Signed Decision Receipts at the revisions named; later revisions may change details. Specifically, Signed Decision Receipts has revisions beyond -01; the AAC OTel extension has a -01 listed. I did not review the later revisions.
- Dates are as presented by the sources; I report them as accessed on 2026-12-26. I did not independently confirm publication dates beyond the pages.

**Source-quality flags (important).**
- **Low quality:** Agent Capability Control (Zenodo 18704577) asserts formal properties with no proofs, implementation, or experiments, and several of its claims are not supported by the works it cites; use only as a warning. Some 2026 "agent framework" preprints have similar issues. Do not cite them as evidence.
- **Conceptual only:** RBC (single-author working paper); "Responsible Agentic AI Requires Explicit Provenance" (under review); responsibility tensor; "immune system" metaphors.
- **Author-reported numbers:** agrepl (F=1.0, 98.3%), SCE (3.6 pp/10.1 pp, 4.6%), Ctrl-Z (58%→7%), DelegateGuard (leakage 0.844→0.20), IGAC (attack counts; with withdrawn v4 claims), BE-CTDE (MARL results), TigerBeetle/DST (qualitative). I did not reproduce any.
- **Drafts, not standards:** OSAP, AAC+OTel, Signed Decision Receipts, SCITT AI-agent profiles. RFC 9942/9943 are standards; their security properties still depend on log/witness/key assumptions.
- **Model without deployment measurement:** AGAC explicitly says it specifies the layer and does not yet measure deployed operation.
- **Vendor/self-interest:** Anthropic harness posts, Redwood blogs, TigerBeetle, UMA; useful but not independent.

**What would change the conclusions.**
- Full-text review showing Cordon/Atomix already provide portable evidence or a comparable anomaly benchmark. → Reduce ETX novelty to measurement/evidence integration.
- A peer-reviewed independent evaluation of AGAC/DelegateGuard/OSAP-style systems in real deployments. → Update maturity and mapping; QAT may become an implementation/verifier rather than a research contributor.
- Independent reproduction of SCE/agrepl numbers, or a demonstration that LLM simulators are untrustworthy for effect-critical steps. → Changes F4/F8 design.
- A break in QAT Aegis/Probe/Oracle (memo 08) or in the browser verifier. → Security conclusions change; claims must be paused.
- Standards convergence or a dominant receipt format. → QAT should stop format work and focus on verifier/anchoring.

---

## Appendix C — Safe claim language

Use the left column only when the evidence supports it; the right column is a safer formulation for the same artifact. (Also see memo 01 §9.2 and memo 06's claim discipline.)

| Avoid | Prefer | Evidence / condition |
|---|---|---|
| "Proves what the agent did" | "Attests what the recorder observed at a mediated boundary, under key/anchor assumptions" | Signed receipt + coverage declaration; no unmediated completeness |
| "Immutable / tamper-proof" | "Tamper-evident; append-only relative to key custody and anchoring" | Hash chain + signatures + external anchor; key compromise defeats it |
| "Rollback / undo" | "Optimistic local commit with rollback on detected failure; best-effort compensation for external effects" | Aegis honest boundary; no ACID/2PC across services |
| "ACID / serializable / exactly-once" | "Per-workspace optimistic preconditions; at-most-once where receiver idempotency keys exist; no cross-agent serializability" | Do not claim without a transaction manager/protocol |
| "Sandbox" for the copy trial | "Trial copy; OS confinement is enforced only when the backend reports `enforced: true`" | Aegis docs; check backend |
| "Proves policy compliance" | "Recomputable verdict under policy hash X; policy correctness and legal compliance are not proved" | Certificate + policy version; policy tests |
| "Human-validated / human-approved" | "Signed human decision; competence, independence and legal authority are not attested" | Oracle signatures + role/TTL; reviewer mechanism separate |
| "QAT implements AI control" | "QAT provides an evidence/containment substrate that control evaluations can use" | ECCE design; no protocol/monitor claim |
| "Immune / self-healing / autonomous defense" | "Shadow-trial promotion with held-out validation, false-positive budget, human approval and rollback" | F6 protocol; no auto-deploy |
| "Zero-knowledge / private" (for redaction) | "Salted-commitment selective disclosure; not a zero-knowledge proof" | Memo 01; no circuit |
| "Trustless" | "Trust-minimised under named assumptions (keys, log, witnesses, OS, policy)" | Threat model; TCB |
| "Causal proof / responsibility" | "Provenance over recorded artifacts; causal claims are model-dependent; no legal blame" | CPA scope; self-reported spans flagged |
| "Insurance-grade / audit-ready / compliant" | "Structured evidence for review; acceptance by insurers/auditors is not established" | Memo 06; no insurer acceptance yet |
| "Certified" | "Verifier accepted this bundle under pinned key, policy and verifier version" | Verifier report; no certification body |
| "End-to-end" | "Mediated effects within the declared coverage" | Coverage declaration; unmediated tools excluded |
| "Deterministic replay / bit-identical" | "Differential replay report; native/model replay is not bit-identical" | F4; recorded inputs; no general claim |
| "10–100x / time-skipping" | Report the measurement with denominator, workload, hardware and dates | §1; no slogan |
| "First / only / unique" | "To our knowledge, we did not find X in the sources sampled; prior art includes …" | Cite Cordon/Atomix/AGAC/OSAP/SCITT/RBC/agrepl/SCE etc. |

**Never say** (unless and until independently evidenced): "unhackable", "trustless", "provably safe", "guarantees safety", "prevents prompt injection", "alignment", "AI control system", "liability transfer", "insurance-grade", "audit-ready", "compliance", "certified", "immutable", "zero-knowledge" (for hashes), "agent OS", "digital immune system", "self-healing", "autonomous defence", "first", "only".

---

*End of memo 09. Constraints: only this file was written. The memo is a research synthesis, not a legal, insurance, or investment opinion; all numbers from external sources are author-reported unless stated otherwise; no external benchmark was reproduced.*


