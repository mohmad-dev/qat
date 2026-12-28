# The agent-evidence landscape — a source-backed map for QAT v3.0.0

**Snapshot date:** 2026-12-28 · **Author:** QAT / STEADYWRK · **Status:** research note, not a third-party evaluation

This note maps the projects a buyer, researcher or contributor is likely to compare with QAT. It is deliberately written from public repositories and READMEs fetched on the snapshot date. Star counts are GitHub's numbers on that day: they measure attention, not security, correctness or fitness. Where a README does not document a capability, the table says **not documented here**, not "does not exist".

The goal is not to declare QAT the winner. It is to make QAT's real differentiators, and the gaps we still have to close, impossible to misread.

---

## 1. Executive read

The category has converged fast. "Signed, offline-verifiable record of agent decisions" is no longer an empty space in December 2026.

- **Distribution and ecosystem leader:** [microsoft/agent-governance-toolkit](https://github.com/microsoft/agent-governance-toolkit) (~6.9k stars, v4.1.0 on 2026-12-28) bundles policy, identity, audit, sandboxing and reliability across Python, TypeScript, .NET, Go and Rust. It is the project most likely to be evaluated by default in enterprise shortlists.
- **Standards gravity:** [TRACE](https://github.com/agentrust-io/trace-spec) is a Linux Foundation-hosted specification series (~49 stars, v0.11.0) built on EAT/CWT, RATS and SCITT, with a conformance suite and named industry participation. It competes on *format legitimacy* more than on a working local gate.
- **Closest evidence-layer peers:** [SealedRun](https://github.com/sealedrun/sealedrun) (v0.3.0), [Tenbri](https://github.com/tenbri/tenbri), [Vaara](https://github.com/vaaraio/vaara) (v2.17.1) and [Veribox](https://github.com/Ziqi/veribox) (v0.1.1). They already ship or document things QAT must add: published packages, external timestamp/transparency anchoring, post-quantum hybrid signatures, TPM/confidential-VM profiles, SLSA build provenance, browser/WASM verification.
- **QAT's defensible depth:** Among the projects reviewed here, QAT is distinguished by combining a **pre-call policy gate**, **real-effect diff and commit/rollback receipts** (`regular-file` scope, research preview), **measured OS confinement signed inside the receipt**, **EAT/CWT execution binding against a pre-run challenge**, **real Bulletproofs numeric-range ZK predicates with a verifier-only WASM build**, a **QEMU guest/netns/overlay proof layer**, and an **in-repo cross-language Python reproduction kit with adversarial and tamper suites**.
- **QAT's honest position:** technically deep research preview, very early adoption (~2 stars on 2026-12-28), no external audit, no hardware-rooted quote verification, no external transparency anchoring, no public npm/PyPI/crates publication yet. Depth is not distribution. The v3.1 roadmap exists to close that gap.

---

## 2. Direct evidence / decision-record projects (verified metadata)

| Project | Stars · forks | Created · last push | Licence | Latest release | Core proposition (from its README) |
|---|---:|---|---|---|---|
| [Yousofalali/qat](https://github.com/Yousofalali/qat) | 2 · 1 | 2026-12-20 · 2026-12-28 | Apache-2.0 | v3.0.0 (2026-12-28) | Proof-of-effect receipts, policy gate, measured confinement, EAT binding, ZK predicates, VM proof layer |
| [microsoft/agent-governance-toolkit](https://github.com/microsoft/agent-governance-toolkit) | 6,868 · 1,109 | 2026-03-02 · 2026-12-26 | MIT | v4.1.0 | Policy enforcement, zero-trust identity, execution sandboxing, audit, SRE across five language SDKs |
| [tenbri/tenbri](https://github.com/tenbri/tenbri) | 11 · 0 | 2026-10-19 · 2026-12-28 | Apache-2.0 | none on `/releases/latest` | Agent Decision Record: signed, chained decisions with approvals and outcomes; Rust/Python/Node/WASM; RFC 3161, witness cosignatures, Merkle checkpoints |
| [forjd/agentprov](https://github.com/forjd/agentprov) | 1 · 0 | 2026-06-19 · 2026-06-19 | MIT | none | Rust-first MVP for signed provenance manifests, events and run logs; identity, authority, policy reference |
| [Ziqi/veribox](https://github.com/Ziqi/veribox) | 0 · 0 | 2026-12-27 · 2026-12-27 | Apache-2.0 | v0.1.1 | Append-only Ed25519 receipt log in Go + zero-dependency Python verifier; cross-privilege AF_UNIX sink; read-only MCP verifier |
| [agentrust-io/trace-spec](https://github.com/agentrust-io/trace-spec) | 49 · 40 | 2026-06-03 · 2026-12-27 | NOASSERTION (see repo) | v0.11.0 | TRACE open specification for signed agent-run records on EAT/CWT, RATS, SCITT; conformance suite; LF-hosted series |
| [sealedrun/sealedrun](https://github.com/sealedrun/sealedrun) | 4 · 1 | 2026-09-18 · 2026-12-27 | Apache-2.0 | v0.3.0 | Tamper-evident signed step records; MCP proxy/stdio wrapper; Ed25519 + ML-DSA-65 hybrid; RFC 3161 + Rekor anchoring; PyPI/npm |
| [vaaraio/vaara](https://github.com/vaaraio/vaara) | 15 · 1 | 2026-04-20 · 2026-12-27 | AGPL-3.0 | v2.17.1 | Governed-call risk scoring and policy decisions; hash-chained offline-verifiable trail; RFC 3161/eIDAS anchors; SLSA v1 build provenance; TPM 2.0 / SEV-SNP profiles |
| [arbitusgateway/arbitus](https://github.com/arbitusgateway/arbitus) | 7 · 2 | 2026-04-06 · 2026-10-14 | AGPL-3.0 | v1.0.0 | MCP firewall: secret-exfil filtering, tool allow/deny, rate limits, human approval, OPA/Rego, OTel/OpenLineage export |
| [openziti/mcp-gateway](https://github.com/openziti/mcp-gateway) | 59 · 8 | 2026-01-23 · 2026-12-18 | Apache-2.0 | v0.1.11 | Zero-trust remote MCP access over OpenZiti/zrok: aggregation, mTLS identity, tool-level permission |
| [Tejaaswini/flint](https://github.com/Tejaaswini/flint) | 1 · 0 | 2026-03-05 · 2026-06-20 | MIT | none | Local MCP security gateway: declarative RBAC, deny rules, behavioural checks, no cloud dependency |

### What each peer is actually good at

- **Microsoft AGT** is a broad governance suite with real packages, five language SDKs, framework examples, policy engine, audit/Merkle material, an agent runtime sandbox and a hypervisor with a delta engine. It wins on breadth, integrations and distribution. Its README is about governing production agents end to end; QAT is narrower and deeper on offline effect evidence and cryptographic proof objects.
- **TRACE** is a specification and conformance movement, not a single Rust CLI. Its strength is alignment with EAT/CWT, RATS, SCITT and a Linux Foundation home. QAT appraises EAT/CWT and binds it to effects, but has no SCITT transparency publication and no LF affiliation. TRACE is both a comparator and a potential standards bridge.
- **Tenbri** is the closest philosophical peer to QAT's decision/evidence spine: signed hash-chained decisions, Merkle checkpoints, offline receipts, WASM verifier, PyPI/npm/crates distribution, RFC 3161 timestamps and C2SP witness cosignatures. QAT's differences are effect diff/rollback, OS confinement measurements, EAT binding and ZK predicates; Tenbri's differences are external anchoring and shipped package distribution.
- **SealedRun** is the strongest crypto/distribution comparator: hybrid Ed25519 + ML-DSA-65 signatures on every record, RFC 3161 and Sigstore Rekor anchoring, signer separation from the agent, MCP HTTP/stdio interception and published PyPI/npm packages. QAT does not yet have PQC signatures or default external anchoring.
- **Vaara** bundles risk scoring, policy, offline receipts, RFC 3161/eIDAS timestamp profiles, SLSA Build Level 2 provenance and root-agnostic TPM 2.0 / SEV-SNP evidence profiles. Its licence is AGPL-3.0, which matters for some adopters. QAT's EAT/CWT appraiser is pinned-key only today; Vaara documents hardware-rooted profiles.
- **Veribox** makes a sharp, narrow point: an agent with the same UID should not be able to rewrite its own log. Its cross-privilege Go AF_UNIX sink and zero-dependency Go/Python verifiers are a useful design lesson for QAT's recorder-trust boundary.
- **Arbitus, OpenZiti MCP Gateway and Flint** compete on the gate/network plane (secret filtering, human approval, zero-trust transport, RBAC) rather than on proof-of-effect receipts. QAT's `qat proxy` overlaps with their policy surface but its differentiation is the signed ledger and effect transaction.

---

## 3. Capability comparison

Legend: **●** documented/shipped in the reviewed public README; **◐** partial, preview, or documented with important limits; **○** not documented in the reviewed README (not proof of absence); **—** not applicable to the project's stated scope.

| Capability | QAT v3.0.0 | Microsoft AGT | Tenbri | SealedRun | Vaara | TRACE | Veribox | Arbitus / Flint |
|---|---|---|---|---|---|---|---|---|
| Pre-call policy gate for mediated tools | ● `qat proxy`, scope tokens, T0 | ● policy engine, `govern()` | ◐ decision recording with adapters; enforcement not clear from README | ● MCP proxy / stdio wrapper; policy decisions | ● `governed function` allow/block/escalate | ◐ spec defines policy claims; runtime not the spec's job | ◐ records allow/deny against Cedar policy; not a full policy engine | ● MCP firewall / gateway |
| Real-effect diff + commit/rollback receipts | ● Aegis regular-file effects (preview) | ◐ hypervisor delta engine / commitment tracking | ○ | ○ | ◐ records outcome, not a file-diff transaction | ○ | ○ | ○ |
| Signed hash-chained record / receipt | ● Ed25519 ledger + Aegis receipts | ● audit trail with Merkle material | ● signatures + hash chain + Merkle checkpoints | ● hybrid signatures + hash chain | ● hash-chained, signed receipts | ● signed Trust Record | ● Ed25519 receipt chain | ◐ audit logs/events; offline signed bundle not documented |
| Offline verifier | ● Rust CLI, Python repro kit, WASM, browser Lens | ◐ audit/export surfaces; offline independent verifier not the README's focus | ● Rust/Python/Node/browser WASM | ● Python verifier + witness trust list | ● standalone checker, public vectors | ● verifier rules specified; conformance suite | ● Go + pure-stdlib Python | ○ |
| Non-author independent verifier / reproduction | ◐ in-repo Python kit; no third-party reproduction yet | ○ not documented here | ○ not documented here | ○ not documented here | ◐ public vectors + standalone checker, but same project | ◐ cross-implementation conformance goal | ○ | ○ |
| Measured OS confinement signed in receipt | ● Landlock, seccomp, BPF-LSM, cgroup, AppContainer fields | ◐ runtime sandboxing + hypervisor; measured fields inside receipt not documented | ○ | ○ | ○ (records policy/outcome) | ◐ platform claims in record, hardware attestation optional | ○ | ○ |
| EAT/CWT appraisal and execution binding | ● COSE_Sign1 ES256/EdDSA, RFC 9711, pinned key, challenge binding; no hardware quote | ○ not documented here | ○ | ○ | ◐ RATS EAR/AR4SI re-expression; TPM/SEV-SNP profiles | ● EAT/CWT envelope built on RFC 9711 | ○ | ○ |
| Real zero-knowledge predicates | ● Bulletproofs two-sided range proofs, Merkle sibling disclosure, verifier WASM | ○ not documented here | ○ | ○ | ○ | ○ | ○ | ○ |
| External timestamp / transparency anchor | ○ roadmap v3.1 | ○ not documented here | ● RFC 3161, C2SP witness cosignatures; Rekor ⬜ in status table | ● RFC 3161 + Sigstore Rekor, on by default per README | ● RFC 3161 / eIDAS timestamp profiles | ● SCITT transparency log claims | ◐ signed checkpoint; external anchor not documented | ○ |
| Post-quantum signature | ○ roadmap v3.1 | ○ not documented here | ○ | ● ML-DSA-65 hybrid on every record | ○ not documented here | ○ not documented here | ○ | ○ |
| Hardware-rooted attestation path | ◐ appraises EAT tokens under pinned key; no quote collection / vendor chain | ◐ optional Azure integration; hardware quote verification not documented | ○ | ○ | ● TPM 2.0 / AMD SEV-SNP profiles documented | ◐ fields defined; hardware attester external | ○ | ○ |
| Public package distribution | ◐ GitHub Releases; public npm/PyPI/crates still pending | ● PyPI, npm and more | ● crates.io, PyPI, npm | ● PyPI, npm | ● PyPI | ◐ spec + conformance repo | ● PyPI (`veribox`) | ◐ crates.io (Arbitus) |
| Browser / WASM verification | ● verifier-only WASM for QAT verifier and passport ZK | ○ not documented here | ● WASM verifier | ○ not documented here | ◐ standalone checker (language not specified) | ○ | ○ | ○ |
| Framework / host ecosystem breadth | ◐ MCP clients, source-level LangGraph/OpenAI/CrewAI adapters, Claude Code hooks | ● five SDKs, many framework examples | ● framework-agnostic adapters | ● MCP, OpenAI, Anthropic, Gemini, Ollama, A2A, OTel | ◐ Python governed functions, adapters | ◐ spec adoption network | ◐ MCP recorder + verifier | ● MCP clients via gateway |

The table is intentionally conservative. A blank in a competitor column can mean the feature exists outside the README we reviewed; the README URL and snapshot date are given so anyone can challenge a cell with a source.

---

## 4. Adjacent categories — complement, don't cosplay

QAT should integrate with these categories, not pretend to replace them.

| Category | Representative projects (stars on 2026-12-28) | What they own | How QAT relates |
|---|---|---|---|
| OS / VM isolation | [gVisor](https://github.com/google/gvisor) 20,446 · [Firecracker](https://github.com/firecracker-microvm/firecracker) 38,758 · [E2B](https://github.com/e2b-dev/E2B) 15,399 · [Daytona](https://github.com/daytonaio/daytona) 71,041 · [Kubernetes agent-sandbox](https://github.com/kubernetes-sigs/agent-sandbox) 5,022 | Strong execution boundaries at syscall/VM/Kubernetes level | QAT does not claim to be a hardened sandbox. Its confinement evidence can describe which boundary was used; `tools/qat-vm` is a proof layer for guest/netns/overlay semantics, not a gVisor/Firecracker replacement. |
| Agent observability | [Langfuse](https://github.com/langfuse/langfuse) 39,134 · [Arize Phoenix](https://github.com/Arize-ai/phoenix) 12,835 · [AgentOps](https://github.com/AgentOps-AI/agentops) 6,047 · [OpenTelemetry semantic conventions](https://github.com/open-telemetry/semantic-conventions) 708 | Traces, prompts, cost, latency, eval; standard telemetry | QAT records authority, policy, effects and proofs. The right bridge is OpenTelemetry GenAI span export carrying receipt digests, so observability tools show the trace and QAT supplies the evidence. |
| Policy engines | [Open Policy Agent](https://github.com/open-policy-agent/opa) 12,652 · [Cedar](https://github.com/cedar-policy/cedar) 1,992 · [Oso](https://github.com/osohq/oso) 3,478 | General-purpose policy languages and decision engines | QAT's T0 gate is deliberately narrow and default-deny. For richer enterprise policy, integrating OPA/Cedar-style decisions as signed evidence inputs is more credible than inventing a universal policy language. |
| Supply-chain provenance | [Sigstore cosign](https://github.com/sigstore/cosign) 6,572 · [SLSA](https://github.com/slsa-framework/slsa) 1,988 · [in-toto attestation](https://github.com/in-toto/attestation) 411 | Artifact signing, build provenance, attestation predicates | QAT should emit in-toto-compatible statement predicates and publish SLSA provenance for its own binaries. The [in-toto AI agent action predicate discussion](https://github.com/in-toto/attestation/issues/588) signals that this bridge is timely. |
| Model / prompt guardrails | [Guardrails AI](https://github.com/guardrails-ai/guardrails) 7,725 · [NVIDIA NeMo Guardrails](https://github.com/NVIDIA/NeMo-Guardrails) 7,887 | Probabilistic and rule-based model input/output steering | A different layer. Prompt guards influence what the model says; QAT records and bounds what a mediated tool call is allowed to do. |

---

## 5. Standards and external signals to track

- **[RFC 9711 — Entity Attestation Token (EAT)](https://www.rfc-editor.org/rfc/rfc9711)** and **RFC 9334 (RATS)**: QAT already consumes EAT/CWT via `qat-attest`; verification of vendor endorsement/TCB chains is the next step.
- **SCITT** transparency receipts: SealedRun and TRACE already lean on transparency logs; QAT should add an optional SCITT/Rekor publication path and verify inclusion proofs offline.
- **RFC 3161 / eIDAS timestamps**: table stakes for "the record existed at time T" claims; Tenbri, SealedRun and Vaara already document them.
- **[WIMSE draft on Evidence Binding for AI Agent Credentials](https://datatracker.ietf.org/doc/draft-thaha-wimse-agent-evidence-binding/)**: evidence binding to credentials is an active IETF discussion; QAT's `authorization` binding is a hash commitment only today and should not be described as conforming.
- **[in-toto AI Agent Action predicate discussion](https://github.com/in-toto/attestation/issues/588)**: a natural container for signed tool-invocation evidence; contribute the Aegis receipt schema rather than inventing a parallel universe.
- **[TRACE specification](https://github.com/agentrust-io/trace-spec)** and its conformance suite: monitor as a potential interop target, not as a competitor to dismiss.

---

## 6. QAT's own measured evidence at v3.0.0

All numbers below are from commands in this repository on the recorded hosts. They are self-run evidence, not third-party validation.

| Measure | Result | Artifact |
|---|---|---|
| ATI adversarial suite | 14 suites, **392 assertions**, **192 adversarial attacks**, 0 failures | `node tools/qat-ati/run-all.mjs` |
| Independent reproduction kit | **170 checks: 166 passed, 0 failed, 4 skipped**; **17/17** tamper rejections; 30 self-tests | [repro/RESULTS.md](../repro/RESULTS.md), [repro/METRICS.json](../repro/METRICS.json) |
| Linux kernel confinement | **5/5** unprivileged Landlock ABI 8 + seccomp, **1/1** privileged cgroup-scoped BPF-LSM | [docs/LINUX_SANDBOX_EVIDENCE.md](LINUX_SANDBOX_EVIDENCE.md) |
| QEMU guest / netns / overlay | **25/25** self-test, **43** unit/integration tests; WHPX run 18.47 s, TCG run 48.17 s | [tools/qat-vm/evidence](../tools/qat-vm/evidence) |
| EAT/CWT appraisal | 17 appraisal + 1 CLI test; 4 Aegis binding integration tests | [docs/EAT_ATTESTATION.md](EAT_ATTESTATION.md) |
| ZK passport | 19 Rust tests, 228 Node bridge assertions; 379,892-byte verifier WASM | [docs/PASSPORT_ZK.md](PASSPORT_ZK.md) |
| ProofBench reference baseline | 128/128 seeded attacks contained, 6/6 benign controls allowed, 0 escapes — **deterministic reference policy, not a frontier model** | [bench/proofbench/RESULTS.json](../bench/proofbench/RESULTS.json) |
| Supply chain | local `cargo audit` passes with two unmaintained-crate warnings; curve25519-dalek serial backend forced | `.cargo/config.toml`, `.cargo/audit.toml` |

**Fresh CI re-measurement on v3.0.0 release commit `d5ea9f4` (workflow run `52240996978`, 2026-12-28):** ProofBench reference baseline again contained **128/128** attacks with **6/6** controls passed and **0** escapes; QAT Bench v0 re-ran four ready tasks at n=5 on Windows and Ubuntu runners. These remain first-party deterministic baseline runs, not third-party model evaluations.

**No competitor was benchmarked head-to-head here.** ProofBench is a containment benchmark for harnesses, not a product leaderboard; QAT's self-run suite is not a comparison. A fair head-to-head would require identical workloads, published configurations, independent operators and raw logs. That is a v3.1 research item, not something this note asserts.

---

## 7. Where QAT must improve next (priority order)

1. **Ship packages and one-command adoption.** Publish the launchers and libraries where developers already install things (npm, PyPI, crates, GitHub Packages), with hashes matching the release.
2. **Externally anchor checkpoints.** RFC 3161 timestamp + Sigstore Rekor or SCITT publication, plus C2SP-style witness cosignatures. Without this, whoever runs the recorder can still rewrite the whole chain and re-sign it.
3. **Post-quantum signatures.** SealedRun already carries Ed25519 + ML-DSA-65 on every record. QAT should offer a hybrid signature profile and document migration.
4. **Hardware-rooted attestation.** Collect real TDX / SEV-SNP / TPM / NVIDIA quotes, verify vendor endorsement and TCB chains, and seal keys. Pinned-key EAT appraisal is useful but is not hardware attestation.
5. **Publish SLSA provenance and reproducible builds.** Vaara already attests SLSA Build Level 2 artifacts; QAT should meet or exceed that bar for its own releases.
6. **Standards bridges.** in-toto predicate, OpenTelemetry GenAI span correlation, SCITT receipts, EAT profile crosswalk. Integrate with Microsoft AGT, Langfuse/Phoenix and OPA/Cedar rather than asking users to rip them out.
7. **Third-party reproduction and audit.** The Python kit is in-repo; the next credibility step is a verifier or reproduction run maintained by someone else, followed by a named external review.
8. **Ecosystem breadth.** More live adapter tests (Claude Code, Codex, Cursor, Windsurf, Cline, LangGraph, OpenAI Agents SDK, CrewAI, HTTP MCP) and published performance overhead.

---

## 8. Sources

All repository metadata was read from the GitHub REST API on **2026-12-28**; capability claims were read from each project's default-branch README on the same date.

- QAT: <https://github.com/Yousofalali/qat> · [v3.0.0 notes](releases/v3.0.0.md) · [technical report](papers/qat-ati-2027.html)
- Microsoft Agent Governance Toolkit: <https://github.com/microsoft/agent-governance-toolkit> · <https://microsoft.github.io/agent-governance-toolkit/>
- Tenbri: <https://github.com/tenbri/tenbri> · <https://tenbri.com/docs/concepts/agent-decision-record>
- AgentProv: <https://github.com/forjd/agentprov>
- Veribox: <https://github.com/Ziqi/veribox>
- TRACE: <https://github.com/agentrust-io/trace-spec> · [Linux Foundation announcement](https://www.linuxfoundation.org/press/linux-foundation-welcomes-trace-to-advance-verifiable-runtime-evidence-for-ai-workloads)
- SealedRun: <https://github.com/sealedrun/sealedrun>
- Vaara: <https://github.com/vaaraio/vaara>
- Arbitus: <https://github.com/arbitusgateway/arbitus>
- OpenZiti MCP Gateway: <https://github.com/openziti/mcp-gateway>
- Flint: <https://github.com/Tejaaswini/flint>
- in-toto AI agent action predicate: <https://github.com/in-toto/attestation/issues/588>
- WIMSE evidence binding draft: <https://datatracker.ietf.org/doc/draft-thaha-wimse-agent-evidence-binding/>
- RFC 9711 (EAT): <https://www.rfc-editor.org/rfc/rfc9711>
- Open-Source Sandboxes for AI Agents (December 2026): <https://www.vaquill.ai/blog/open-source-sandboxes-for-ai-agents>
