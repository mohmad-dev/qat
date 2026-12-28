# QAT v3.0.0 — ATI evidence upgrade launch kit

**Status:** ready to post. Research preview; not externally audited. Link the report or repo, not unverified claims. Card: [`docs/assets/ati-v3-card.png`](../assets/ati-v3-card.png). Technical report: <https://yousofalali.github.io/qat/papers/qat-ati-2027.html>.

## The one-liner

**Don't trust the log. Recompute the effect — then check whether the kernel, the attester and the zero-knowledge proof actually back it up.**

## Short post (280 chars)

QAT v3.0.0 is live: signed kernel-confinement evidence, real Linux Landlock+seccomp+BPF-LSM runs, pinned-key EAT/CWT appraisals bound to execution, real Bulletproofs ZK passport predicates, a QEMU guest/netns proof layer, and a project-run cross-language Python repro kit. Research preview; evidence + limits in repo.

## X / Twitter thread

1/ QAT v3.0.0 is out: the ATI evidence upgrade. Aegis receipts can now bind authority, measured OS confinement, EAT/CWT attestation, and private numeric credentials to the same offline-verifiable effect record. Report: https://yousofalali.github.io/qat/papers/qat-ati-2027.html

2/ Kernel evidence is finally signed. Fresh receipts carry the sandbox backend's live `landlock_abi`, `seccomp`, `bpf_lsm`, `cgroup` or Windows `appcontainer_sid`. Change a SID or flag and `receipt-id` + the signed transaction node break. Legacy receipts still verify unchanged.

3/ It ran on a real Linux kernel, not a mock: Ubuntu 24.04 / kernel 7.0.0-1018-aws, Landlock ABI 8, seccomp, active bpf LSM, cgroup2. 5/5 unprivileged Landlock+seccomp tests and 1/1 privileged cgroup-scoped BPF-LSM test passed. Raw logs: https://github.com/Yousofalali/qat/blob/main/docs/LINUX_SANDBOX_EVIDENCE.md

4/ EAT/CWT ingestion is real code now. `qat-attest` verifies COSE_Sign1 ES256/EdDSA tokens under a pinned key, checks RFC 9711 claims (nonce, measurement, dbgstat, time, subject_digest) and exports a self-contained binding. Aegis binds it to a 32-byte pre-execution challenge and fails closed before the child runs on mismatch.

5/ No hardware quote laundering: this is pinned-key appraisal, not TDX/SEV-SNP/Nitro verification. Boundaries are printed next to the feature. Hardware endorsement chains remain open work.

6/ Real zero-knowledge, not Merkle sibling hand-waving. `qat-passport` uses two-sided Bulletproofs 5.0 range proofs over Ristretto commitments, with issuer-signed Merkle inclusion and transcript binding. 19 Rust tests + 228 Node bridge assertions + a 379,892-byte offline WASM verifier. Try it: https://yousofalali.github.io/qat/passport-zk.html

7/ VM/netns layer: `tools/qat-vm` boots pinned Alpine 3.20.9 under QEMU 11.2 (WHPX and TCG), proves guest `unshare -n` isolation (loopback works; external TCP/DNS fails), proves qcow2 overlay rollback, and signs a `qat-vm.receipt/1`. 25/25 self-test + 43 tests. Guest-side isolation; not a hostile-guest hardened VMM.

8/ Project-run cross-language reproduction: `repro/` re-implements Aegis/Sijill receipt checks, COSE_Sign1/EAT appraisal, passport Merkle/Ed25519 and VM receipt checks in Python (same project, not third-party validation). 170 checks: 166 passed, 0 failed, 4 Bulletproof-only checks intentionally delegated to browser/WASM, 17/17 tamper rejections, 30 verifier self-tests. https://github.com/Yousofalali/qat/blob/main/repro/README.md

9/ Also: 14 ATI suites, 392 assertions, 192 adversarial attacks, 0 failures. Supply chain: the curve25519 AVX-512 advisory path is disabled via the serial backend override + narrow audit exception. Supply chain, diff and limits: https://github.com/Yousofalali/qat/pull/103

10/ What we do NOT claim: no external audit, no peer review, no customer, no standards adoption, no hardware TEE attestation, no arbitrary-policy ZK circuit, no production-ready hypervisor. Read the evidence, then try to break it. That is the point.

## LinkedIn / long-form

**We just shipped QAT v3.0.0 — an evidence upgrade for agent actions.**

Most agent “audit logs” tell you what a model said, or what a vendor platform chose to store. QAT asks a narrower, harder question: can a third party recompute what changed, verify the execution boundary, and check the authority and privacy claims offline?

v3.0.0 adds:

• **Signed kernel evidence in Aegis receipts** — the live sandbox report fields (Landlock ABI, seccomp, BPF-LSM, cgroup, Windows AppContainer SID) are now inside the signed receipt. Legacy receipts remain compatible.
• **Real Linux confinement runs** — 5/5 Landlock+seccomp tests and 1/1 privileged cgroup-scoped BPF-LSM test on Ubuntu 24.04 kernel 7.0, with raw logs and hashes.
• **Pinned-key EAT/CWT attestation binding** — COSE_Sign1 appraisal (ES256/EdDSA), RFC 9711 claims, a 32-byte challenge bound to the pre-execution workspace/policy/command, and offline re-appraisal on verify. Claim appraisal only — no hardware TEE endorsement claim.
• **Real Bulletproofs zero-knowledge passport predicates** — two-sided range proofs over Ristretto commitments, fixed Merkle sibling disclosure verification, and a 379 KB offline WASM browser verifier.
• **A QEMU guest / network-namespace / overlay proof layer** — WHPX and TCG runs, real `unshare -n` probe, signed VM receipt.
• **A cross-language reproduction kit (project-run)** — 170 checks, 0 failures, 17/17 tamper controls rejected, 30 verifier self-tests. Four Bulletproof checks remain browser/WASM-only and are reported as skipped, not passed. Same-project implementation, not third-party validation.

It is a research preview, not an audit. The technical report, raw evidence, negative controls and limitations are public: https://yousofalali.github.io/qat/papers/qat-ati-2027.html

If you work on agent security, payment disputes, confidential computing, or verifiable credentials, try to break the receipts. That is the review we want.

## Hacker News — Show HN

**Title:** Show HN: QAT v3.0 – recomputable effect receipts with signed kernel evidence, EAT/CWT and real ZK

**Body:** QAT is an open local-first Agent Flight Recorder. Aegis runs a bounded command in a confined trial copy, diffs real file effects, applies a policy, and seals a signed receipt you can verify offline. v3.0 adds measured kernel evidence inside the receipt, Linux Landlock/seccomp/BPF-LSM runtime proof, pinned-key EAT/CWT attestation bound to a pre-execution challenge, real Bulletproofs ZK numeric-range predicates for a signed passport, a QEMU guest/netns/overlay proof layer, and a project-run Python cross-language verification kit. Research preview — not audited, no hardware TEE chain, no arbitrary-policy ZK circuit. Report and raw evidence: https://yousofalali.github.io/qat/papers/qat-ati-2027.html — feedback and falsifiers welcome.

## Reddit r/netsec / r/rust / r/privacy

**Title:** QAT v3.0: signed kernel evidence, pinned-key EAT/CWT appraisal, real Bulletproofs ZK passport predicates, and a project-run cross-language repro kit

I maintain QAT, a local-first Agent Flight Recorder. This release closes four gaps from our own gap register: (1) sandbox ABI/SID/seccomp/cgroup evidence is now signed into receipts; (2) Linux Landlock+seccomp and privileged BPF-LSM were exercised on a real kernel; (3) COSE_Sign1 EAT/CWT appraisals can bind to an Aegis execution via a workspace/policy/command challenge; (4) a new passport crate uses real Bulletproofs range proofs and a verifier-only WASM page instead of calling Merkle sibling disclosure “ZK”. There is also a QEMU guest/netns/overlay proof layer and a project-run Python cross-language verifier (170 checks, 17/17 tamper controls; same project, not third-party validation). Limits are in the report: no hardware quote/endorsement chain, no external audit, guest-side netns only, and ZK is numeric-range-only. Technical report: https://yousofalali.github.io/qat/papers/qat-ati-2027.html — repo: https://github.com/Yousofalali/qat

## Discord / Slack / community blurb

**QAT v3.0.0 — ATI evidence upgrade** · signed kernel-confinement evidence · real Linux Landlock ABI 8 + seccomp + BPF-LSM runs · pinned-key EAT/CWT binding to Aegis receipts · real Bulletproofs ZK passport predicates + offline WASM verifier · QEMU guest/netns/overlay proof layer · project-run cross-language Python repro (170 checks, 17/17 tamper rejections). Research preview, evidence and limits public: https://yousofalali.github.io/qat/papers/qat-ati-2027.html

## Dev.to / Hashnode / Medium headline ideas

1. **Your agent audit log is not evidence. Here is what recomputable receipts look like.**
2. **Signed kernel evidence, EAT/CWT, and real Bulletproofs ZK: shipping the evidence layer agents actually need.**
3. **We stopped calling Merkle proofs zero-knowledge — and built the real thing.**

## GitHub profile / repo sidebar

Pinned repo description: *QAT v3.0 — signed effect receipts with measured kernel evidence, EAT/CWT appraisal, real Bulletproofs ZK passports, QEMU isolation evidence, and project-run cross-language reproduction.*

Topics to add on GitHub: `agent-security`, `mcp`, `proof-of-effect`, `agent-flight-recorder`, `eat`, `cwt`, `bulletproofs`, `zero-knowledge`, `landlock`, `seccomp`, `ebpf`, `qemu`, `rust`, `receipts`.

## Disclosure checklist

- State **research preview · not audited** in every post.
- Never write “unhackable”, “first”, “only”, “best”, “#1”, or “production-ready”.
- Never imply hardware TEE attestation from pinned-key appraisal.
- Never imply Bulletproofs are verified by the Python kit; the four ZK-only checks are browser/WASM.
- Link the report and raw evidence; invite falsification.

## Frontier context — organic attention to the labs solving containment

Source-backed memo: [`docs/FRONTIER_SIGNALS_2027.md`](../FRONTIER_SIGNALS_2027.md). Use this framing **without @-mentions or implied endorsement**:

> Frontier labs now agree: contain at the environment layer, not just the prompt. Anthropic's containment work, OpenAI's monitoring and independent-evaluation work, and NVIDIA's NOCA all point at the same missing proof: which boundary was actually active, and what effect actually happened? QAT v3.0.0 is an open research preview aimed at that gap — signed measured kernel evidence, pinned-key EAT/CWT execution binding, real Bulletproofs ZK predicates, a QEMU proof layer and a project-run Python cross-language reproduction kit. Not audited; evidence and limits are public: https://yousofalali.github.io/qat/papers/qat-ati-2027.html

Follow-up invitation:

> If you work on agent containment, workload identity (WAG), confidential computing or attestation: QAT is built to be falsified. Forge a receipt, break the verifier, or make the Python, Rust and WASM implementations disagree. Commands and limits: https://github.com/Yousofalali/qat/releases/tag/v3.0.0

Organic rules: cite primary work in context; never tag individual researchers or imply lab endorsement; never mass-post; one substantive thread plus one technical report beats engineered mentions. Ask one precise question: **what would it take for an offline proof-of-effect receipt to be admissible in your containment or evaluation stack?**
