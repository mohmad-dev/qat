# Technical brief to Anthropic Research / Safety / Claude Code

**From:** Yousof Almalkawi, QAT · STEADYWORK, Aqaba, Jordan  
**Date:** 2026-12-27 · **Status:** draft for review, not sent · **Ask:** technical review and a bounded pilot; no endorsement or funding requested

## The gap we are working on

Anthropic's 2026 work closes two important gaps:

- **FlashProve** moves toward proof that an inference is consistent with a
  committed model. It is a major step for inference accountability and model
  policy. It does not produce a receipt for the file, network, message or
  payment effect of the tool call that followed.
- **SCITT (RFC 9942/9943) and the 2026 agent-receipt drafts** give evidence a
  portable, signed transport. The strongest agent-receipt draft explicitly does
  not claim the agent was correct. It is a receipt of assertions.

Between "which model produced this?" and "this action receipt was signed" lies
the layer that decides whether an agent can be trusted with consequential
work: **was the action actually bounded, what did it change, was the change
allowed, was it settled safely, and can an outsider recompute the answer?**

That is the layer QAT Aegis is building.

## What we have implemented

QAT Aegis turns an action into an **effect transaction**:

1. capability + policy authority (QAT scope and a declarative effect policy);
2. a trial copy of the workspace, executed under OS confinement (Windows
   AppContainer + Job Object, Linux Landlock + seccomp);
3. an observed effect set (create/modify/delete, with before/after digests);
4. a policy verdict on those effects, not on command text;
5. optimistic commit with precondition checks and rollback on detected failure;
6. a content-addressed receipt embedded in a signed ledger, exported as a
   Sijill proof plus full tree manifests;
7. offline verification: native (`qat aegis verify`) and browser WASM + JS
   recomputation of the receipt id, policy hash, tree roots, diff, effect root,
   verdict and commit state.

An **optional preview hash-only authorization binding** is also implemented. A receipt may carry a `qat-aegis.authorization-binding/1` object naming `wag-token` or `agent-passport` and the SHA-256 digest of the artifact (plus optional unverified `action_id`/`issuer`), covered by the receipt id, transaction node and Sijill proof. Unbound receipts verify with 14 checks; bound receipts with 15; strict verify flags can require the binding and match the expected kind and digest. This is a hash commitment only: token/passport validation, DPoP, nonce/expiry, issuer pinning and the full proposed `qat-authorization-binding/1` / receipt-v2 profile remain unimplemented, so C1 is **partial**, not met.

The first build is intentionally narrow: filesystem effects, copy-based trial,
OS confinement, signed ledger proof, native/browser verification. Network,
message, payment and computer-use effects are specified adapters with honest
status labels, not claimed coverage.

## Why this is relevant to Anthropic

1. **Composition with FlashProve.** A stronger inference proof still needs an
   effect receipt to connect a committed model/prompt to a world change. QAT
   binds the effect set; an inference attestation and a TEE/remote-attestation
   record can be attached as evidence without being conflated with it.
2. **Agent safety and AI control.** A control mechanism needs a measurable
   boundary: what was stopped, what was allowed, what was observed, and what
   could be recomputed afterward. Aegis provides an open harness for that
   measurement, including truthful unconfined fallback and refusal.
3. **Human oversight that is more than a button.** QAT Oracle binds a named
   operator's Ed25519 response to an action digest, policy hash, risk tier,
   queue and expiry. The next step is authority, quorum, appeal and remedy.
4. **A credible open alternative to closed receipts.** SCITT/Sijill/RFC 3161
   integration and independent witnesses are on the roadmap; no token, no
   custody, no selling of verdicts.
5. **A shared evidence protocol for safety claims, not only effects.** The
   public dispute around the June 2026 Fable 5 jailbreak claim exposed how
   hard it is to settle a capability/safety claim without a common protocol:
   screenshots and a vendor statement are not independently reproducible, and
   a severity rubric was still unpublished. QAT's [Trust Receipts for AI
   red-team claims](../AI_REDTEAM_EVIDENCE.md) is a design (not yet built)
   for a scoped, signed record of target configuration, negative controls,
   raw observation digests, baseline comparison and non-claims. It would not
   adjudicate harm or assign CVE/severity; it would make the evidence
   inspectable and reproducible.

## Concrete evidence

- `qat aegis demo` commits an allowed two-effect transaction and rolls back a
  blocked one on Windows AppContainer; both bundles verify under their
  generated demo keys (same-key self-consistency, not an out-of-band pin).
- The Aegis crate has **48 tests** on Windows (22 unit + 15 integration + 11 composition) at the
  time of this draft, covering allowed commit, blocked rollback, dry-run,
  deletion, command failure, timeout, tamper detection, commit refusal without
  confinement, confined/unconfined honesty, ADS refusal, and workspace/home/
  program overlap refusal; the integration suite also covers the optional
  preview hash-only authorization binding (bound 15-check verification, strict
  require/expect flags and mismatch refusal). The browser verifier runs 40 checks including
  headless Chromium and Rust/JS differential verification.
- An internal adversarial red-team found four critical Windows issues in the
  first build (junction-swap commit race, hidden NTFS alternate streams,
  over-broad program-directory ACL, and `--home` inside the workspace). All
  four reproduced attacks are blocked in the current tree and the fixes were
  rerun against the original exploit scripts; the report and residual risks
  (notably metadata effects and the non-Windows commit race) are public in
  `research/08-aegis-redteam.md` and `research/08-aegis-redteam-remediation.md`.
- The open draft specification and conformance sample are in the repository.
  Draft-00 describes the 14-check unbound verifier; the optional preview
  binding is documented in [`AUTH_BINDING.md`](../AUTH_BINDING.md) and is not
  yet part of that draft's wire format.
- PR #83 is merged into `Yousofalali/qat` main at `d78ad1c`; canonical Pages
  are live at <https://yousofalali.github.io/qat/> (Lens, verify-receipt,
  whitepaper, attack range). The Windows x64 preview release assets remain on
  the fork.
- Companion crates in tree: `qat-oracle` (signed human escalation, 47 checks),
  `qat-probe` (deterministic MCP proof-of-finding, 36 tests), and the
  proof-carrying evidence/changelog engine (56 tests).

These are internal, single-maintainer results. No external audit, independent
implementation, or peer review exists yet. That is exactly why the ask is for
review and reproduction, not endorsement.

## What we ask

1. A **technical review** of the effect-transaction model, trust boundaries,
   and the claim that a third party can recompute the observed effect set and
   policy verdict.
2. A **bounded pilot** wrapping a Claude Code or Agent SDK workflow in a QAT
   Aegis boundary, with a pre-registered measurement: useful work allowed vs
   unauthorized effects vs false blocks vs proof verification.
3. Guidance on **composing** an inference attestation (FlashProve-class or TEE)
   with an effect receipt without overclaiming either.
4. If useful, a **joint public evaluation** (AEGIS-Bench) including negative
   results.

## What we are not asking for

Endorsement, funding, a partnership announcement, or a "QAT Verified" badge.
No such claim will be made without the corresponding evidence.

## Honest limitations

- A2 receipt relies on the recorder and host not being compromised; remote
  attestation is future work.
- Commit is optimistic and best-effort, not crash-atomic across files.
- v0 covers filesystem effects only; excluded paths are not observable.
- File modes/read-only attributes are not represented in the receipt; the
  Windows commit lock protects against a local ancestor swap, while Linux/macOS
  commit still have that race. Empty directories are not copied.
- Previews are signed display hints, not recomputable facts.
- The oracle currently uses a local operator key and has no stake, quorum or
  insurance; a signed human decision is not proof of competence.
- The draft is not an IETF submission. `qat-zk` is not zero-knowledge.
- The first-build red-team report remains part of the release record; this is
  a hardened research preview, not an independently audited production kernel.
- The authorization binding is an optional preview hash commitment only. It
  does not validate WAG tokens or Agent Passports, has no DPoP, nonce/expiry
  or issuer pinning, and is not the full `qat-authorization-binding/1` /
  receipt-v2 profile; C1 is partial, not met.

## Contact

Yousof Almalkawi · [steadywrk.app/yousof](https://steadywrk.app/yousof) ·
hello@steadywrk.app · [github.com/Yousofalali/qat](https://github.com/Yousofalali/qat)
