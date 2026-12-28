# QAT Agent Trust Infrastructure — 2027 Manifest

**Date:** 2026-12-28 · **Operator:** Yousof Almalkawi / QAT / STEADYWORK

The shift: QAT stops being "an agent audit tool" and becomes the **Sigstore-for-AI-agents trust layer**: identity, effect proof, escrow, semantic intent gate, TEE/ZK attestation for closed models, a global transparency log and a realtime revocation network — cross-kernel, cross-boundary.

## The six pillars and their current status

| Pillar | What it is | Status 28 Dec 2026 | Artifact |
|---|---|---|---|
| 1. Sigstore-for-agents (Fulcio/Rekor/Cosign shape) | keyless agent identity + append-only transparency log + signed verification, composed from existing standards | **Design researched; Merkle log + STH prototype built and tested** | `research/B_sigstore_transparency_revocation.md`, `qat-agent-trust-infra/src/transparency.mjs` |
| 2. Global transparency log + realtime revocation | every effect receipt gets an inclusion proof and a signed tree head; revocation via signed periodic lists + realtime channel | **Prototype: RFC 9162-style log with inclusion proofs, forged/tamper rejection, Ed25519-signed STH** | `src/transparency.mjs` (27/27 suite) |
| 3. Cross-boundary agent-to-agent escrowed commerce | "Stripe/escrow for autonomous agents": hold/release/refund state machine, no rail has it today | **Spec + working prototype: 8 vectors, all pass** | `research/C_escrow_commerce.md`, `src/escrow.mjs`, `src/escrow-fixtures.mjs` |
| 4. Semantic intent-level interception | local-model judgment of intent vs mandate, deterministic rules floor, fails closed | **Working: live Ollama run allowed clean refund and blocked hidden destructive intent** | `src/intent-gate.mjs`, `src/intent-cli.mjs` |
| 5. ZK + TEE remote attestation for closed-source model providers | prove which model/inputs/policy ran without revealing weights | **Research in flight; attestation slot specified in wire format v3** | `research/A_zk_tee_attestation.md`, `spec/wire-format-v3.md §7` |
| 6. Aegis beyond local files: cross-kernel confinement + wire format v3 | Linux Landlock/seccomp/BPF-LSM + Windows AppContainer, signed kernel evidence, generalized effect kinds | **Kernel matrix researched from code + kernel docs; `/2` schema proposed; QAT 2.7.0 gaps named** | `research/D_confinement_matrix.md`, `spec/wire-format-v3.md` |

## Hard truths found this session (verified, not vibes)

- **No escrow semantics exist in AP2/ACP/x402/Verifiable Intent.** Only Stripe/Tempo MPP has a hold, and it is usage metering, not delivery-conditional release. ATDRP assumes funds already settled. QAT's escrow profile fills a real hole. (`research/C_escrow_commerce.md`)
- **The receipt lane is crowded** (ActaSeal `-04`, Asqav, Agent Receipts, Praesidia, Traceseal, GeoClear, ALDER3S, Google Confidential Agents). QAT wins only by supplying effect recomputation + intent + confinement evidence to their packets, not by shipping receipt format number twenty. (`QAT_RED_TEAM_REPORT_2026-12-28.md`)
- **QAT 2.7.0's signed receipt drops the kernel evidence it already measures** (landlock_abi, seccomp, bpf_lsm, cgroup, appcontainer_sid live in ConfinementReport but not the signed ConfinementSummary) and claims Windows per-op denial reporting it does not implement. Both are named fixes in the `/2` schema. (`research/D_confinement_matrix.md`)
- **NovaFabric's own v2 shows replay of file-writing agents failed 0/30** — effect recomputation is the unsolved, uncommoditized layer. QAT's Aegis file-effect path (48/48 tests, 25/25 attack range, real offline verification this session) is the seed for that layer.

## Working prototypes (this session, all green)

- `D:\SteadyWrk\logs\live\qat-recompute-demo` — 5 signed effect case files, CLI + zero-network browser verifier, 18/18 assertions; real QAT 2.7.0 Aegis allowed/blocked/tampered bundles verified (tamper → 5 named failures).
- `D:\SteadyWrk\logs\live\qat-agent-trust-infra` — escrow state machine (8 vectors), transparency log + STH, semantic intent gate (live local model), 27/27 assertions.
- `qat-agent-trust-infra/spec/wire-format-v3.md` — `qat-ati.receipt/2` schema with 8 mandatory test vectors.

## Next moves (in order)

1. Integrate remaining research (TEE/ZK, Sigstore architecture) into the `/2` spec and name the first real integration target.
2. Fix QAT 2.7.0's two truthfulness gaps (signed kernel evidence, Windows denial reporting) in the repo with a PR.
3. Wire the escrow prototype to a design partner's sandbox ledger (or a local SQLite adapter) so transitions touch a real resource.
4. Publish the transparency-log prototype's interop vectors and get one external reproduction.
