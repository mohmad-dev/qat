# The "WAG + Passport = Half a System" Challenge

**Status:** draft challenge for owner review · 2026-12-27 · **not published, not posted, no issues/PRs/messages sent.** Public posting requires the owner's GitHub/HN/X/LinkedIn accounts and explicit authorisation; those accounts have not been accessed for this. Not legal advice.
**Revision note (2026-12-27):** corrected after [BATTLEFIELD.md](../BATTLEFIELD.md) and [research/14-bigcorp-battlefield.md](../../research/14-bigcorp-battlefield.md). WAG is now defined as the IETF **Workload Authorization Grant** draft, not a generic gateway; Agent Passport as the individual IETF draft, not an Okta product; vendors' runtime controls and hosted audit/logs are acknowledged; related receipt work (SCITT, NOA, Agent Delegation Receipts) is cited; browser verifier status is updated. **Implementation update (branch `feat/aegis-auth-binding`):** QAT's own C1 is now **partial** — an optional preview hash-only SHA-256 digest binding (schema `qat-aegis.authorization-binding/1`) with strict verify flags is implemented in Aegis receipt v1 ([AUTH_BINDING.md](../AUTH_BINDING.md)); it is not mandatory, does not validate the token/passport and has no nonce, expiry, DPoP, issuer validation or full §7 profile. The challenge is still not posted.
**One-line launch copy (use only with the definitions below in the same post/thread):** **WAG + Agent Passport are the authorization half. Show us the post-execution proof.** Shorter rhetorical framing: *"WAG + Passport = half a system."* — define both terms when you use it.
**Related:** [BATTLEFIELD.md](../BATTLEFIELD.md) · [LAUNCH_MECHANICS.md](LAUNCH_MECHANICS.md) · [SHOW_HN.md](SHOW_HN.md) · [X_THREAD.md](X_THREAD.md) · [AEGIS_CLAIMS.md](../AEGIS_CLAIMS.md) · [THREAT_MODEL.md](../THREAT_MODEL.md) · [PRIVACY.md](../PRIVACY.md) · [QAT_PROOF_SPEC.md](../QAT_PROOF_SPEC.md) · [VERIFY_RECEIPT.md](../VERIFY_RECEIPT.md) · [README.md](../../README.md)

---

## 0. Definitions — read before quoting the slogan

| Term | What it is (access date 2026-12-27) | What it is **not** |
|---|---|---|
| **WAG** | **Workload Authorization Grant**, IETF draft `draft-carleton-workload-authz-grant-02`, adopted by the IETF **WIMSE** working group on **2026-12-22**; co-authored by engineers from Anthropic, OpenAI, Okta, Defakto and Ping Identity (per the battlefield research). An OAuth grant: a platform-signed JWT grant is exchanged at an authorization server for a scoped access token. Public beta in Claude Tag and private beta in Claude Managed Agents (per [BATTLEFIELD.md](../BATTLEFIELD.md) §2–3). Sources: [Datatracker](https://datatracker.ietf.org/doc/draft-carleton-workload-authz-grant/) · [history](https://datatracker.ietf.org/doc/draft-carleton-workload-authz-grant/history/) | **Not** a generic "web/agent gateway"; not a QAT product; not post-execution evidence. WAG is call-time authorization. Its draft has open proof-of-possession/replay questions (per BATTLEFIELD) and no observed-effect semantics. |
| **Agent Passport** | Individual IETF draft `draft-le-agent-passport-03` (2026-12-05; intended Standards Track; **not** WG-adopted): binds a holder key to a controller origin and a build digest, with delegation receipts and HTTP Message Signatures. Sources: [Datatracker](https://datatracker.ietf.org/doc/draft-le-agent-passport/) · [full text](https://www.ietf.org/archive/id/draft-le-agent-passport-03.html) | **Not** an Okta product; not a QAT product; not proof that the named build is actually running (explicit non-goal; remote attestation out of scope, per the draft/BATTLEFIELD); not an observed-effect receipt. |
| **"WAG + Agent Passport = half a system"** | Rhetorical framing: they answer the **authorization / identity** half. Vendors also ship **runtime controls, identities, gateways and hosted audit/logs** — e.g. Microsoft MXC/Agent 365/Entra Agent ID/Purview, Okta Agent Gateway/kill switch, AWS AgentCore Policy, Anthropic hooks/OTel/Compliance API, CloudTrail/Cloud Audit Logs, and runtime-security consoles (survey: [BATTLEFIELD.md](../BATTLEFIELD.md) §3; [research/14](../../research/14-bigcorp-battlefield.md)). | **Not** a claim that nothing else exists; not a claim that named vendors are "blind", lack runtime control or have no audit; not a claim about any vendor's security. "Half a system" is about the **evidence object**, not a product audit. |
| **Related receipt work** | [SCITT architecture RFC 9943](https://www.rfc-editor.org/rfc/rfc9943.html) / [COSE Receipts RFC 9942](https://www.rfc-editor.org/rfc/rfc9942.html) (June 2026); `draft-noa-scitt-ai-agent-receipt-01` (individual, 2026-08-15): per-action signed, hash-chained, offline-verifiable record of what the governed boundary recorded, with a reference implementation and further language verifiers, explicitly **not** a claim that a physical effect occurred; `draft-nelson-agent-delegation-receipts-15` (pre-execution authority); Agent Passport. Sources: [NOA draft](https://datatracker.ietf.org/doc/draft-noa-scitt-ai-agent-receipt/) · [delegation receipts](https://datatracker.ietf.org/doc/draft-nelson-agent-delegation-receipts/) | QAT is **not** first or only; "receipt" is not the differentiator. QAT's narrower claim is **recomputed observed effects** under a bounded trial/commit transaction for mediated **file** effects, with offline verification. The full WAG-token-hash/Agent-Passport-digest profile remains proposed; an **optional preview** hash-only digest commitment is implemented (C1 partial, below). |

---

## 1. What this challenge is (and is not)

**It is a professional, evidence-first invitation.** **WAG** and **Agent Passport** are IETF-track / individual authorization and identity artifacts: they answer who may call, under which workload/build/delegation. By themselves they do not specify an offline, portable, third-party-recomputable receipt of what the agent actually changed. **Tokens expire. Logs remain, but they are not portable receipts.** Runtime controls and hosted audit trails exist and are useful; what is rare in public documentation is a portable, signed, offline-recomputable **effect** receipt, and a binding from the authorization artifact to that observed effect. QAT's own binding (C1) is **partial**: an optional preview hash-only digest binding is implemented, but it is not mandatory, does not validate the token or passport, and lacks nonce, expiry, DPoP and issuer validation.

**It is not** a claim that any named company's products are insecure, fake, or "half a product". **No facts about any specific product are asserted here.** "WAG + Passport" is a short label for the **authorization/identity half**; the accurate names are **Workload Authorization Grant** and **Agent Passport**. Vendors also ship runtime controls, identities, gateways and hosted audit/logs — "half a system" must not be read as "nothing else exists". If a team already ships an effect receipt with the properties below, that is the strongest possible answer: show it and we will verify it. If not, the challenge is an invitation to build or compare, not an attack. Corrections with primary sources are welcome.

**Why the framing is sharp (and bounded):** short-lived and sender-constrained tokens (for example DPoP, [RFC 9449](https://www.rfc-editor.org/rfc/rfc9449.html)), WAG grants, Agent Passport assertions and gateway policy decide **authorization at call time**. Logs, traces and transcripts persist after a token expires; they are generally vendor- or customer-hosted and are not signed, portable effect receipts. **Tokens expire; receipts remain verifiable** — *if* the receipt binds the authorization artifact, the observed effect, the policy verdict and the outcome, and a stranger can verify it offline. QAT does not ship DPoP, token/passport validation, the full WAG/Passport binding, a cross-call Merkle chain, TEE, PQC or hardware attestation; it ships only the optional preview hash-only digest commitment (C1 partial). None of the rest is claimed. Related work already covers several meanings of "receipt" (SCITT, NOA, delegation receipts, Agent Passport); QAT's distinction has to be the **recomputed effect**, not the noun.

**The honest contrast:** **"Identity at the gate is not an execution record. Runtime controls and hosted logs/audit exist; what is missing from public docs is an offline, portable, third-party-recomputable receipt of observed effects."** For calls **routed through the QAT proxy/gate**, QAT records signed `observed` ledger nodes for allow/deny decisions; it does **not** see unproxied tools, the agent's own shell, or syscalls; Aegis does **not** observe network/process/payment/message effects. The proxy ledger is scoped to QAT-mediated paths; it is not universal coverage. Vendors' runtime controls and hosted telemetry are not "nothing"; they are a different object from a portable effect receipt.

---

## 2. The required artifact: bind the authorization artifact to the effect

A post-execution receipt is stronger when it **binds directly to the authorization artifact** that was used — so the receipt still proves *which* authorization artifact was used after the token has expired. That means a cryptographic binding such as:

- the **hash of the WAG token** (or a stable commitment to the token/authorization decision), and/or
- the **Agent Passport digest** (a commitment to the identity/credential artifact),
- plus the observed effect, policy verdict/decision, outcome and commit state,
- in an offline-verifiable evidence object, under a stated trust model.

**QAT has implemented only an optional preview subset of this binding, not the full requirement.** The Aegis v0 receipt binds an actor label, command digest, policy and hash, before/after tree roots, effect diff, effect root, policy verdict, execution facts, commit status, confinement and the signed Sijill proof/ledger anchors. It may **optionally** carry an `authorization` object (schema `qat-aegis.authorization-binding/1`): `kind` (`wag-token` or `agent-passport`), `algorithm` (`sha-256`), a 64-lowercase-hex SHA-256 `digest` of the artifact, plus optional `action_id`/`issuer` (unverified metadata). It is covered by receipt-id, the transaction node and Sijill ledger signatures; strict verify flags (`--require-auth-binding`, `--expect-auth-kind`, `--expect-auth-digest`) can require a match. It is **not mandatory**, does **not** validate token/passport signatures, issuer, audience, expiry, revocation or DPoP, and has **no** nonce, expiry, action-id equality or issuer pinning. The full `qat-authorization-binding/1` / receipt-v2 profile (nonce, expiry, DPoP context, issuer pinning, mandatory-by-default enforcement, cross-call chain) remains a **spec requirement/prototype** — the challenge is an invitation to build/compare, **not** a claim that QAT is superior or already complete. See [AUTH_BINDING.md](../AUTH_BINDING.md).

**What QAT puts on the table as the object to match or beat (current state, with its limits):**

| Property | QAT Aegis v0 / QAT preview today | Honest boundary |
|---|---|---|
| Bound trial → effect diff | Snapshot, confined trial copy, real file-content diff, before/after tree roots (SHA-256), effect facts (SHA-256 + BLAKE3), policy verdict, commit state | File contents only; metadata/xattrs/modes not effects; excluded paths invisible; trusted recorder |
| Offline verification | `qat aegis verify` runs 14 named checks for an unbound receipt (15 when the optional authorization binding is present; strict flags can require it). `docs/aegis.html` (Lens, 40 tests passing) recomputes Aegis demo-bundle roots/diff/policy/commit in WebCrypto and verifies the ledger in WASM. `docs/verify-receipt.html` is in tree and tested — **22 tests passing, including 12 headless-browser checks** (10 core/Node + 12 headless browser; per [VERIFY_RECEIPT.md](../VERIFY_RECEIPT.md), verified 2026-12-27) — for signed `.qat-proof` and `qat.redacted-proof/1` (with original + pinned key; zero network after load). `qat-verify-wasm`/offline WASM is in tree. | Self-consistent unless the ledger key is pinned out of band; Lens integer cap ±2^53−1; **`verify-receipt` is not an Aegis effect-receipt/DPoP/chain verifier**; **`verify.steadywrk.app` is live on canonical Pages** (no live custom domain; do not claim one); neither browser page is an independent audit |
| Signed evidence / tamper-evidence | Ed25519 signatures over a BLAKE3/SHA-256 hash chain with parent-linked Merkle-DAG; receipt/tree/effect/verdict/commit bindings | Recorder/host trusted; no TEE, hardware attestation, PQC, DPoP or cross-call chain shipped; no external anchor/witness shipped |
| Routed-call ledger (proxy/gate) | For calls routed through `qat proxy`/`wrap`, each `tools/call` decision (allow **and** deny) is a signed `observed` ledger node; raw arguments stored only as BLAKE3+SHA-256 digests; exit seals a verified session proof | Only QAT-mediated calls; unproxied tools and the agent's built-in shell are not covered; not a sandbox; no content-safety claim |
| Selective disclosure | `qat proof redact` writes `qat.redacted-proof/1`: salted BLAKE3 per-field commitments with optional openings | **Unsigned, not encryption, not zero-knowledge**; a projection, not a substitute for the signed proof |
| Authorization artifact binding | **Partial — optional preview only.** Receipt may carry `authorization` (`qat-aegis.authorization-binding/1`): kind + SHA-256 digest + optional unverified `action_id`/`issuer`; strict verify flags can require and match it. 48 Aegis tests (22 unit + 15 integration + 11 composition) + CLI smoke. | Hash commitment, not token validation; optional unless verifier uses strict flags; no nonce/expiry/DPoP/issuer validation; not the full `qat-authorization-binding/1` profile; no mandatory binding |
| Coverage honesty | Policy verdicts on observed effects; explicit coverage statements; residual limits published | Aegis does not observe network/process/message/payment/screen effects; no completeness claim |
| Independent verification | Rust native verifier + browser/WASM first-party (Lens, verify-receipt); 40 Lens checks + 22 verify-receipt tests recorded | Independent implementation absent; external audit absent; no claim of independent verification for the browser pages |
| Supply chain / release | Open Apache-2.0 code; release verifier; partial SBOM | No SLSA/Sigstore provenance, no reproducible build, not on registries; Action not on Marketplace |

**What "match or beat" means:** match the evidence object above (or the equivalent properties), or beat QAT on at least one **reproducible** criterion: authorization-artifact binding, effect coverage, offline verifiability after token expiry, tamper-evidence, selective disclosure/privacy, independent verifier availability, spec/vectors, reproducibility, or honest coverage/trust-model disclosure. A dashboard screenshot, a vendor-hosted log export, or a call-time allow/deny decision alone does not meet the bar.

---

## 3. Open challenge (professional; no tagging, no mass contact)

**Addressed to Anthropic, OpenAI, Okta, and any WAG / Agent Passport / identity / gateway / runtime-control / hosted-audit vendor or team:**

> You have built systems that decide, at call time, who and what may call an API, and in many cases runtime controls and hosted audit around the run. We respect that work and make no claim about your current products. We are asking one narrow, testable question:
>
> **Can you produce an offline-verifiable post-execution receipt that binds the WAG token hash or Agent Passport digest to the observed effects — so a third party can verify, after the token has expired, what the agent actually did, under which authorization artifact, under what policy, and with what outcome?**
>
> If the answer is yes, submit the bundle, verifier/spec + vectors, commands, raw output and trust model. We will run it offline on a clean machine, publish the result (with your consent), and say plainly if you beat QAT's object. If the answer is no, that is useful too: it is the gap the challenge is pointing at. Receipts exist in several forms (SCITT, NOA action receipts, delegation receipts, Agent Passport); QAT is not first or only. **No mockery, no gotchas, no moving goalposts; corrections with primary sources are welcome.**

**Publication rules for this challenge:** the owner may publish it on QAT's own GitHub repo/HN/X/LinkedIn; do **not** @-tag/at-mention Anthropic, OpenAI, Okta or any individual on X; do **not** mass-email/DM them; do **not** claim they were contacted or responded; do **not** assert facts about their products beyond what primary sources say; acknowledge that vendors also ship runtime controls and hosted audit/logs; do **not** imply endorsement, partnership, affiliation or competition results; do **not** claim QAT is first/only or that "no one has receipts". If they decline or stay silent, say so and move on. One public challenge post; no follow-up spam.

---

## 4. Submission: how to answer

**Via GitHub (preferred):** open an issue or a PR on the QAT repo (canonical `Yousofalali/qat`, or the preview fork) — **not** a DM/email with secrets. If the Aegis branch is not merged, link the branch/PR #83 and host your artifacts in a public repo or gist. No submission should include customer data, personal data, secrets, third-party target details or exploit payloads against live systems; use local fixtures and authorized environments only.

**Minimum submission pack:**

1. **Claim** (one paragraph): what the receipt proves, what it does not, and which authorization artifact (token hash / passport digest) it binds.
2. **Artifact:** the evidence bundle (or a public link), raw output, and the exact commands to reproduce.
3. **Verifier:** a runnable verifier, or a spec + test vectors + expected results if no verifier is yet published. Independent implementations welcome.
4. **Tamper/negative test:** at least one modified bundle/negative case that the verifier rejects, with the named failed check/error.
5. **Trust model:** what is recomputed vs only signed; key custody/pinning; what the verifier trusts; TEE/PQC/DPoP/anchor/witness status; where the recorder is trusted.
6. **Identity/authorization binding:** the exact field(s) and hash domain that bind the WAG token hash or Agent Passport digest; how token expiry/revocation is represented after the fact.
7. **Coverage:** effect classes covered and explicitly not covered; whether unproxied tools/syscalls/network are in scope.
8. **Reproduction:** OS/host, commit/version, commands, exit codes, raw hashes; disclosure of any funding/relationship with QAT or the evaluator.
9. **License/consent:** permission to inspect and, if it passes, publish a link/result; no confidential material.

**Scoring criteria (pass/fail per row; QAT scored by the same rules):**

| Criterion | What must be shown | QAT v0 status (self-assessed) |
|---|---|---|
| **C1. Authorization-artifact binding** | Receipt binds WAG token hash or Agent Passport digest (or equivalent commitment) and states the hash domain | **Partial — optional preview only.** Hash-only SHA-256 digest binding (`qat-aegis.authorization-binding/1`; kind + digest + optional unverified metadata) with strict verify flags implemented; not mandatory, no nonce/expiry/DPoP/issuer validation, not the full profile. Pass requires a bound, validated authorization context; QAT does not claim it |
| **C2. Observed effect evidence** | Before/after state (or equivalent) + effect list/diff + content commitments, not just call arguments | File-content effects only; passes for files; other effect classes not covered |
| **C3. Policy/decision + outcome** | Policy identity, verdict/decision, commit/settlement/rollback state bound into the evidence | Implemented in Aegis receipt; post-hoc compose not signed |
| **C4. Offline verifiability after expiry** | Verifier runs with no network, no vendor server and no account; passes on a clean machine | Implemented natively and in browser/WASM; self-consistent unless key pinned |
| **C5. Tamper-evidence** | Mutation of covered fields fails at named checks; negative/tamper cases published | 25-case self-run attack range (25/25 rejected, control accepted, all 14 checks exercised); not an audit |
| **C6. Recomputed vs signed-only** | Clear list of recomputed fields vs signed hints; no overclaim | Implemented in Aegis docs; previews/stdout/timings/actor/command digest are signed claims |
| **C7. Identity / key pinning** | How the verifier establishes who signed; pin distribution; token/passport binding after expiry | `--public-key` pin supported; fresh per-transaction key in v0; optional preview digest binding only — no validated WAG/Agent Passport binding |
| **C8. Selective disclosure / privacy** | Redaction that preserves verification or clearly states what is lost; no secret leakage | `qat.redacted-proof/1` salted BLAKE3 commitments; **unsigned, not encryption, not ZK** |
| **C9. Coverage honesty** | Explicitly says what is observed and what is not; no "all effects" claim | Files only for Aegis; proxy sees QAT-mediated calls; no network/process coverage |
| **C10. Spec/vectors/independent verifier** | Written spec + vectors; ideally a second independent implementation | Draft spec + fixtures; **no independent verifier yet** |
| **C11. Reproducibility** | Clean commands, commit/version, raw output, OS/host; stable result | Harness/commands published; no reproducible binary; self-run |
| **C12. Trust-model honesty** | TEE/PQC/DPoP/replay/anchor/witness/recorder limits stated | Recorder trusted; no TEE/PQC/DPoP/anchor/witness; stated |

**Pass bar:** C1 + C2 + C3 + C4 + C5 + C7 + C12, with C6/C8/C9/C10/C11 reported honestly. A submission that passes more criteria or clearly beats QAT on one reproducible criterion, with public artifacts, is a strong result. QAT's own C1 is **partial today** (optional preview hash binding only); we say so before asking anyone else.

**What QAT will do:** run the submitted verifier on a clean offline machine; publish the commands, output, hashes and any disagreement; invite an independent reviewer; publish a results note (with the submitter's consent on naming); correct our own claims if we lose. No cash prize or bounty is promised; recognition is offered; no paid judges; no "winner" marketing without written consent. If a submission reveals a QAT flaw, publish it and fix the claim ledger.

---

## 5. Exact GitHub issue text (owner to post; not posted)

**Title:** `[Challenge] WAG + Agent Passport are the authorization half — show us the post-execution proof`

```markdown
## The gap

A **WAG** (IETF Workload Authorization Grant, `draft-carleton-workload-authz-grant-02`, WIMSE-adopted 2026-12-22) and an **Agent Passport** (individual IETF draft `draft-le-agent-passport-03`) are the authorization/identity half: they answer who may call, under which workload/build/delegation. They are not a gateway product and not an Okta product; they are standards/artifacts. Vendors also ship runtime controls, gateways and hosted audit/logs — that is acknowledged.

Logs and transcripts remain after a token expires, but they are generally vendor/backend-hosted and are not portable signed receipts. Is there an offline, portable, tamper-evident **effect** receipt a third party can verify that proves what the agent actually touched or did — bound to the authorization artifact that permitted it? **Tokens expire; receipts remain verifiable.**

This is an open, professional challenge to Anthropic, OpenAI, Okta and any WAG / Agent Passport / gateway / runtime-control / hosted-audit team. No claim is made here about any specific product, and no one has been contacted or has endorsed this challenge. If you already ship this, show it — or correct us with a primary source.

## What counts

A post-execution evidence object that:
- binds the WAG token hash or Agent Passport digest (or an equivalent commitment) to the observed effect and decision;
- includes before/after state (or equivalent) and an effect list/diff with content commitments;
- lets an unauthenticated third party verify it offline, after the token expires, with no vendor server;
- rejects a tampered bundle at named checks, with the trust model and recomputed-vs-signed fields stated;
- is submitted with raw output, commands, spec/verifier or vectors, reproduction details and coverage limits.

## Related work (QAT is not first or only)

- SCITT RFC 9943/9942 (June 2026) define transparency-service receipts.
- `draft-noa-scitt-ai-agent-receipt-01` (individual, 2026-08-15) defines a per-action signed, hash-chained, offline-verifiable record of what the governed boundary recorded, with a reference implementation and further language verifiers; it explicitly does **not** claim a physical effect occurred.
- `draft-nelson-agent-delegation-receipts-15` covers pre-execution delegation; Agent Passport covers identity/build/delegation.
- QAT's distinction is not the word "receipt"; it is **recomputed observed effects** (before/after state roots, effect diff, policy verdict, commit/rollback) for mediated file effects, verified offline. QAT is a research preview, not audited.

## QAT's object (to match or beat)

- Aegis v0: trial copy, real file-content effect diff, policy on effects, commit/rollback, signed Sijill proof; native verifier (14 checks; 15 with the optional authorization binding); Aegis Lens (40 tests passing; live on canonical Pages) and in-tree `docs/verify-receipt.html` (22 tests passing, including 12 headless-browser checks; for `.qat-proof` and `qat.redacted-proof/1`, not Aegis effect receipts/DPoP/chains; live on canonical Pages; `verify.steadywrk.app` does not resolve); file effects only; trusted recorder; optional preview hash-only authorization binding (not token validation); no TEE/PQC/DPoP/anchors; self-consistent unless the key is pinned; no independent audit.
- Proxy path: signed observed ledger nodes for routed `tools/call` decisions (allow and deny), BLAKE3+SHA-256 commitments, parent-linked Merkle-DAG, offline `qat proof verify` and `qat-verify-wasm`; `qat.redacted-proof/1` salted-commitment selective disclosure (unsigned, not encryption).
- **Implemented as an optional preview:** a hash-only SHA-256 digest commitment to a WAG token or Agent Passport artifact (`qat-aegis.authorization-binding/1`), with optional unverified metadata and strict verify flags. **Not implemented:** mandatory binding, token/passport validation, nonce/expiry/DPoP context, issuer pinning, action-id equality, the full `qat-authorization-binding/1` / receipt-v2 profile, per-call receipts or a cross-call chain. That is a spec requirement/prototype; this challenge is an invitation to build/compare, not a claim of superiority.

## Scoring

C1 authorization-artifact binding; C2 observed effect evidence; C3 policy/decision/outcome; C4 offline verification after expiry; C5 tamper-evidence; C6 recomputed vs signed-only; C7 identity/key pinning; C8 selective disclosure; C9 coverage honesty; C10 spec/vectors/independent verifier; C11 reproducibility; C12 trust-model honesty. QAT's own self-score and full rules: `docs/launch/WAG_PASSPORT_CHALLENGE.md`.

## How to answer

Open a PR/issue with a public artifact and the pack above. Do not include customer/personal data, secrets, third-party target details or live exploit payloads. No @-tags or mass contact are needed; a public link is enough. If you can beat QAT's object, we will say so and publish the result. If we got a WAG/Agent Passport/vendor fact wrong, open an issue with the primary source and date; we will correct the research and this challenge.
```

## 6. Exact PR/comment text for QAT's own repo (optional; owner posts)

**PR title:** `docs: add WAG + Agent Passport challenge and post-execution evidence rules` (if the file is not already on the target branch; if it is, open an issue instead of a duplicate PR).

```markdown
## What

Adds the "WAG + Agent Passport are the authorization half" challenge and the evidence-object/scoring rules.

## Why

Call-time authorization and post-execution evidence are different objects. WAG (`draft-carleton-workload-authz-grant-02`) and Agent Passport (`draft-le-agent-passport-03`) are the authorization/identity half; vendors also ship runtime controls and hosted audit/logs. Logs remain after token expiry, but they are not portable signed effect receipts. Tokens expire; receipts remain verifiable.

The challenge is an open, professional invitation to Anthropic, OpenAI, Okta and any WAG / Agent Passport / gateway / runtime-control / hosted-audit team to submit an offline-verifiable post-execution receipt that binds the WAG token hash or Agent Passport digest to observed effects. We make no claims about their products beyond the primary sources in BATTLEFIELD/research 14 and have not contacted them. Related receipt work exists (SCITT, NOA action receipts, delegation receipts); QAT is not first or only.

## Honesty

- QAT has implemented only an **optional preview** hash-only SHA-256 digest binding for WAG-token or Agent Passport artifacts in Aegis receipt v1 (`qat-aegis.authorization-binding/1`; strict verify flags; 48 Aegis tests). It does not validate tokens/passports; mandatory binding, nonce/expiry/DPoP context, issuer pinning and the full `qat-authorization-binding/1` / receipt-v2 profile remain a spec requirement/prototype.
- Related work: SCITT RFC 9943/9942; `draft-noa-scitt-ai-agent-receipt-01` (issuer's account; explicitly no physical-effect claim); `draft-nelson-agent-delegation-receipts-15`; Agent Passport. QAT differentiates on recomputed observed effects under a bounded trial/commit transaction for mediated file effects.
- Aegis v0 is file-content only; the recorder/host is trusted; no TEE/PQC/DPoP/anchors are shipped; verification is self-consistent unless the key is pinned.
- The proxy ledger covers only QAT-mediated calls; no syscall/unproxied coverage; Aegis does not observe network/process effects.
- Browser verification: Aegis Lens (40 tests passing; live on canonical Pages) and `docs/verify-receipt.html` (22 tests passing, including 12 headless-browser checks; in tree, live on canonical Pages; for `.qat-proof`/`qat.redacted-proof/1`, not Aegis effect receipts/DPoP/chains; `verify.steadywrk.app` does not resolve). Neither is an independent audit.
- Nothing is posted/tagged/emailed by this PR; publication requires owner accounts and authorisation.

## Test plan

- [ ] Read `docs/launch/WAG_PASSPORT_CHALLENGE.md` against `docs/AEGIS_CLAIMS.md`, `THREAT_MODEL.md`, `PRIVACY.md`, `QAT_PROOF_SPEC.md`, `AEGIS.md`.
- [ ] Confirm every feature claim is supported; C1 is marked **partial** (optional preview hash-only binding only; not mandatory, no token validation, no full profile).
- [ ] Confirm WAG/Agent Passport are defined as the IETF drafts, not a gateway or an Okta product; runtime controls/hosted audit are acknowledged; no "blindness"/"zero"/"optional signatures" framing; related work (SCITT/NOA/delegation receipts) is cited; no "first/only"; browser status (in tree, live on canonical Pages) is accurate; no named-vendor product claims or @-tags in public copy.
```

**Optional short issue/PR comment (owner):**

> This is a good-faith, evidence-first challenge: no one has been contacted, no claims are made about any product, and QAT has implemented only an optional preview hash-only digest commitment, not token/passport validation or a mandatory binding. If your team already ships the full thing, please submit the artifact or a link. If not, the gap is the point. No @-tags needed.

---

## 7. Rules, ethics and what QAT will not do

- **No harassment, mockery, or personal attacks.** This is about evidence objects, not people or brands. No "half a product" claim about any named company; "WAG + Agent Passport = half a system" is a rhetorical framing of the authorization/identity half, and vendors also ship runtime controls, gateways and hosted audit/logs.
- **Use the right names.** WAG = IETF **Workload Authorization Grant** (`draft-carleton-workload-authz-grant-02`, WIMSE-adopted 2026-12-22; co-authors include engineers from Anthropic, OpenAI, Okta, Defakto and Ping Identity per BATTLEFIELD) — not a generic gateway. Agent Passport = individual IETF draft `draft-le-agent-passport-03` — not an Okta product. Do not claim either draft mandates token-to-effect binding; they do not.
- **No unverified product claims.** Do not assert what Anthropic, OpenAI, Okta or any vendor does or does not ship beyond primary sources; acknowledge agents' runtime controls and hosted audit/logs. Ask; let them answer with artifacts. Corrections with primary sources are welcome and will be published.
- **No "first/only" or "no one else has receipts".** SCITT RFC 9943/9942, `draft-noa-scitt-ai-agent-receipt-01`, Agent Delegation Receipts and Agent Passport exist. Differentiate on the **recomputed observed effect**, not the noun.
- **No tagging/at-mentions on X, no mass contact, no DMs, no brigading, no bot posts, no fake accounts.** One public challenge post from QAT's own owner-account; publication requires owner authorisation and has **not happened**.
- **No fake tests, no paid judges, no rigged scoring, no moving goalposts.** Publish QAT's own partial criterion (C1) and all self-assessed limits. Independent reviewer welcome; if QAT loses, publish that.
- **No third-party targets or live exploits.** Use local fixtures and authorized environments. Security vulnerabilities go through [SECURITY.md](../../SECURITY.md), not the challenge thread.
- **No customer/personal data, secrets or confidential material** in submissions; submissions must be public-safe.
- **No claim of endorsement, partnership, affiliation, audit, standard or superiority.** If a vendor answers, that is not an endorsement of QAT; if they decline, that is not an admission.
- **No guarantee of review timeline or prize.** QAT will make a good-faith effort to run submissions and publish results; no cash bounty is promised.
- **Owner accounts required for publication.** This file is a draft. No issue, PR, post, email, DM, @-tag or contact has been made.

---

## 8. QAT's own limits (stated here, again)

- Aegis v0 observes **file contents only**; metadata/modes/xattrs/ACLs/renames are not effects; excluded paths are invisible.
- **The recorder/host is trusted**; no TEE, hardware attestation, PQC, DPoP or cross-call authorization chain; no external timestamp, witness or transparency-log anchor shipped.
- Verification without `--public-key` is **self-consistent**, not identity; fresh per-transaction ledger key in v0; out-of-band key distribution for fresh keys is a preview gap.
- The proxy/gate ledger covers **only QAT-mediated calls**; it does not see unproxied tools, the agent's built-in shell or syscalls; Aegis does not observe network/process/message/payment/screen effects.
- `qat.redacted-proof/1` is **unsigned, not encryption, not zero-knowledge**; optional openings; not a substitute for the signed proof.
- No independent verifier, external audit, competitor benchmark, customer or revenue. Attack range and AEGIS-Bench v0 are self-run. No category-dominance claim.
- **C1 (authorization-artifact binding) is partial in Aegis v0.** An optional preview hash-only SHA-256 digest binding is implemented with strict verify flags, but it is not mandatory, does not validate the token/passport, and has no nonce/expiry/DPoP/issuer validation or full profile. The full requirement remains a spec/prototype goal. That is why this is a challenge, not a victory lap.
- Browser verification status: Aegis Lens (40 tests passing; live on canonical Pages) and `docs/verify-receipt.html` (22 tests passing, including 12 headless-browser checks; in tree, **live on canonical Pages**; `verify.steadywrk.app` does not resolve; for signed `.qat-proof` and `qat.redacted-proof/1` — not Aegis effect receipts, DPoP or chains). Neither is an independent audit.
- Related work: SCITT RFC 9943/9942; NOA action receipts; Agent Delegation Receipts; Agent Passport. QAT is not first or only; the claim is recomputed effect evidence under a bounded trial/commit transaction for mediated file effects.

---

## 9. Sources and exact references (accessed 2026-12-27)

- [BATTLEFIELD.md](../BATTLEFIELD.md) — 2026-12-27 survey of WAG, Agent Passport, runtime controls, hosted audit and related receipt standards (with corrections welcome).
- [research/14-bigcorp-battlefield.md](../../research/14-bigcorp-battlefield.md) — full survey, sources and launch-copy corrections.
- [VERIFY_RECEIPT.md](../VERIFY_RECEIPT.md) — in-tree browser verifier for signed `.qat-proof` and `qat.redacted-proof/1`; 22 tests passing (including 12 headless-browser checks); live on canonical Pages; not an audit.
- [AEGIS_CLAIMS.md](../AEGIS_CLAIMS.md) — claims, evidence and non-claims.
- [AEGIS.md](../AEGIS.md) — trial/commit model, verifier checks, honest limits.
- [QAT_PROOF_SPEC.md](../QAT_PROOF_SPEC.md) — `.qat-proof` (Sijill) format, canonicalisation, tamper model.
- [PRIVACY.md](../PRIVACY.md) — `qat.redacted-proof/1` salted BLAKE3 commitments, unsigned/not encryption; key handling; TPM presence vs hardware attestation.
- [README.md](../../README.md) — proxy gate: every decision a signed `observed` ledger node; denied calls never reach child; raw arguments stored as BLAKE3+SHA-256 digests; redacted-proof/1; offline `qat proof verify`; `qat-verify-wasm`/browser verify; limits (gate, not sandbox; unproxied tools not covered).
- [THREAT_MODEL.md](../THREAT_MODEL.md) — trust boundaries and known limits.
- [HERMETIC.md](../HERMETIC.md) — offline verification, what is not hermetic, no TEE/anchor, Windows-only preview.
- [AEGIS-BENCH local results](../../bench/aegis-bench-v0/results/AEGIS-BENCH-local-2026-12-27.md), [attack-range results](../../labs/aegis-attack-range/results/attack-range-25.md) — self-run evidence.
- [RFC 9449 — DPoP](https://www.rfc-editor.org/rfc/rfc9449.html) — example of sender-constrained tokens; QAT does not ship DPoP.
- [SCITT RFC 9943](https://www.rfc-editor.org/rfc/rfc9943.html) / [RFC 9942](https://www.rfc-editor.org/rfc/rfc9942.html), [RFC 3161](https://www.rfc-editor.org/rfc/rfc3161.html) — related anchor/transport work; QAT is not conformant and ships no anchor.
- [WAG `draft-carleton-workload-authz-grant-02`](https://datatracker.ietf.org/doc/draft-carleton-workload-authz-grant/) / [history](https://datatracker.ietf.org/doc/draft-carleton-workload-authz-grant/history/) — Workload Authorization Grant; WIMSE-adopted 2026-12-22; call-time authorization, no effect semantics.
- [Agent Passport `draft-le-agent-passport-03`](https://datatracker.ietf.org/doc/draft-le-agent-passport/) / [full text](https://www.ietf.org/archive/id/draft-le-agent-passport-03.html) — individual draft; key/controller/build binding and delegation receipts; does not prove the named build is running.
- [NOA `draft-noa-scitt-ai-agent-receipt-01`](https://datatracker.ietf.org/doc/draft-noa-scitt-ai-agent-receipt/) — per-action signed receipt of the issuer's account; offline-verifiable; explicitly does not claim a physical effect.
- [Agent Delegation Receipts `draft-nelson-agent-delegation-receipts-15`](https://datatracker.ietf.org/doc/draft-nelson-agent-delegation-receipts/) — pre-execution authority artifacts.
- [LAUNCH_MECHANICS.md](LAUNCH_MECHANICS.md) §3 — category map; §6 — launch rules (no bots, no vote rings, no smear).
