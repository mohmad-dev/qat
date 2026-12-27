# X / Twitter thread — exact copy, media, reply threads, Article alternative

**Status:** draft for the authorised account owner · 2026-12-27 · **nothing posted; no X account was accessed or authorised.** Posts must be made by the owner (or an explicitly authorised person) from the project's own account. No bots, no automation, no scheduling by an agent, no engagement pods, no multiple accounts, no purchased impressions. The owner should edit the copy into their own voice before posting.

**Synchronisation:** post within ~5 minutes of the Show HN submission at **T0 = Tue 2027-01-05 (or Wed 2027-01-06), 09:00–10:00 US Eastern** = 14:00–15:00 UTC = 17:00–18:00 Aqaba. See [LAUNCH_MECHANICS.md](LAUNCH_MECHANICS.md) §6 for the T−7 → T+7 runbook. Do not post if preflight is red.

**Companion:** [SHOW_HN.md](SHOW_HN.md) · [LAUNCH_MECHANICS.md](LAUNCH_MECHANICS.md) · [AEGIS_CLAIMS.md](../AEGIS_CLAIMS.md).

**Preflight-gated facts in this thread (verify before posting):**
- **25-case attack range:** in tree; the run record at commit `a301b939` reports 25 rejected, 0 accepted, valid control accepted, all 14 verifier checks exercised, exit 0; raw JSON/MD in `labs/aegis-attack-range/results/`; video `docs/assets/aegis/attack-range/aegis-attack-range-25.mp4` (56.4 s, 1920×1080, H.264, 2.3 MB), poster and GIF exist; page `docs/aegis-attack-range.html` exists. **Lab README/case matrix now exists (`labs/aegis-attack-range/README.md`); an SRT/transcript was still missing at last check.** Watch the video; verify no secrets/usernames/IPs in frames; add SRT/transcript and alt text before posting (or state that on-screen text is the only captioning). If the media/claims-ledger row are not ready, remove post 1's video reference and post 5 *and the video*, and use the verified core (do not invent a number).
- **AEGIS-Bench v0:** 11/11 local scenarios at commit `4e57506`, one Windows host, author-run, self-measurement only. Raw results: `bench/aegis-bench-v0/results/`. Do not call it a benchmark win or a comparison.
- **Links:** PR #83 is merged at `d78ad1c`; canonical Pages are live at https://yousofalali.github.io/qat/ (`aegis.html`, `verify-receipt.html`, `whitepaper.html`, `aegis-attack-range.html`). Use canonical links. The preview release assets remain on the fork, and `verify.steadywrk.app` still does not resolve.

**X rules that apply (primary sources):** [Automation rules](https://help.x.com/en/rules-and-policies/x-automation) (updated April 2026) prohibit automated spam and bulk unsolicited DMs; [Authenticity](https://help.x.com/en/rules-and-policies/authenticity) prohibits bulk/duplicative/irrelevant content, engagement spam, and operating multiple accounts to interact with the same content or amplify it. [How to Post](https://help.x.com/en/using-x/how-to-post) states the 280-character limit (longer posts are available for some accounts). The Help Center pages returned HTTP 403 to an automated fetch on 2026-12-27; re-read them in a browser before posting. No impersonation, no harassment, no competitor mockery, no tagging people or labs for reach, no "please retweet/like" asks, no giveaway/engagement bait, no fake accounts, no buying engagement.

---

## 1. The media hook

**Attach the split-screen video natively to post 1** (not a link to a file). Asset path to be generated in parallel: `docs/assets/aegis/attack-range/aegis-attack-range-25.mp4` (poster PNG/GIF optional, same folder). Verify before posting:

```powershell
Test-Path docs\assets\aegis\attack-range\aegis-attack-range-25.mp4
# also confirm the raw harness output says 25 rejected + control accepted
```

**Video (current asset):** 56.4 s, 1920×1080, H.264, 2.3 MB; poster text: *"25 ways to lie to a receipt. 25 times the verifier said no."* with counters "25/25 rejected · control accepted · 0 accepted · self-measurement", "14/14 verifier checks exercised", "2 forged composition inputs refused", and an explicit footer: "Evidence-layer self-measurement · not an OS sandbox escape test · not an external audit · not a claim of unbreakability". Verify the frames match; add an SRT/transcript (missing at last edit) and alt text; no audio needed; no fake terminal text, no competitor logos, no hostnames/usernames/emails/tokens. If the video is edited, update the counts and alt text.

**Alt text for the video (use exactly if the frames match):**

> Split-screen proof video built from one real run of the local qat aegis verify binary: 25 named tamper, forgery and replay attacks on a QAT Aegis evidence bundle, with the verifier rejecting each one and naming the failed check. The final frames show the untouched control bundle verifying. Counters read 25/25 tamper cases rejected, control accepted, 0 accepted, 14/14 verifier checks exercised. A footer says this is self-measurement, not an OS sandbox escape test, not an external audit, and not a claim of unbreakability.

**Alt text for the poster (if used):**

> Dark poster: "25 ways to lie to a receipt. 25 times the verifier said no." A 5×5 grid of 25 numbered cases; a large "25/25 tamper cases rejected" counter; labels "25/25 rejected", "control accepted", "0 accepted", "self-measurement"; footer "Evidence-layer self-measurement · not an OS sandbox escape test · not an external audit · not a claim of unbreakability."

**Alt text for the Lens screenshot (if used in a reply or the Article):**

> QAT Aegis Proof Theatre in a browser: an effect timeline with before/after file previews, a verification checklist showing 15 passed checks, and the signed Sijill ledger marked verified.

*(If the actual frames differ — e.g., the count is 25/25 and the control is shown — update the alt text to match. Alt text is a description, not marketing.)*

**Article media:** use the video or a real Lens screenshot at the top; add the same alt text. Do not use stock "AI" art or a fake dashboard.

---

## 2. Main thread — 12 posts (all ≤280 characters as counted, raw and X-weighted)

Counts below are **raw characters including full URLs**; X's own counter counts URLs as 23 characters via t.co, so all are also ≤280 under X's weighting (the X-weighted counts are lower for posts with links). No emoji (avoids X's 2-character emoji counting and keeps tone technical). If the owner edits, re-count in the X composer.

### Post 1 — hook + video

```text
Intent is a claim. Effect is evidence.

QAT Aegis: run an action in a confined trial, diff what really changed, rule on the effects, commit or roll back, and seal a receipt a stranger can recompute offline.

The 25-case attack range, in under a minute:
```

**Chars: 252.** Attach `aegis-attack-range-25.mp4` (native upload; alt text above; add SRT/transcript; verify on mobile). This is the visual hook; the thread then explains the object and the limits. If the video/case list is not ready, do not post this thread; use the Article/whitepaper instead.

### Post 2 — the gap

```text
Tokens expire; receipts remain verifiable. Logs and transcripts persist after expiry, but they are generally hosted, unsigned records, not portable receipts.

After the token, gateway and vendor are gone, can a third party recompute what changed?
```

**Chars: 246.** (Evidence-backed replacement for the overbroad "zero post-execution proof" line: logs remain, but are not portable receipts. Keep it scoped; do not say vendors are "blind".)

### Post 3 — how it works

```text
How it works:
1. snapshot the workspace
2. run the command in a confined trial copy
3. diff the real file effects
4. rule on the effects, not the prompt
5. optionally commit with preconditions + rollback
6. seal receipt, tree manifests and signed Sijill proof
```

**Chars: 259.**

### Post 4 — the Lens

```text
The browser Lens replays the effects scene by scene and recomputes receipt, tree roots, diff, policy verdict and commit state with WebCrypto. It verifies the signed ledger in WASM too.

No install, no upload. Try to forge it:
https://yousofalali.github.io/qat/aegis.html
```

**Chars: 270 raw; 249 with URL weighting.** (Canonical Pages URL; re-count in the composer if edited.)

### Post 5 — the attack range

```text
We attacked the evidence itself. 25 tamper, forgery and replay cases ran against the real verifier; the valid control verifies and all 25 attacks are rejected.

Self-run harness, not an audit. Bring a 26th:
https://github.com/Yousofalali/qat/pulls
```

**Chars: 247 raw; 230 weighted.** *(Preflight-gated; do not post unless verified. `25` is the count of attack cases; the valid control is separate. It is a self-run harness, not an audit or a competitor comparison. PR #83 is merged at `d78ad1c`; the link points to the canonical repo's pull requests.)*

### Post 6 — the red team

```text
We red-teamed our first build. Four critical Windows issues: a junction swap, hidden NTFS streams, over-broad program-directory access, and --home inside the workspace. The original exploits now fail.

Still open: metadata effects, trusted recorder, Unix commit race. Published.
```

**Chars: 278.**

### Post 7 — benchmark honesty

```text
Benchmarks, honestly: AEGIS-Bench v0 is a self-measurement harness. 11/11 scenarios passed on one Windows host at commit 4e57506. No competitor comparison. No independent reproduction.

A baseline, not evidence of category dominance. README and raw JSON are in the repo.
```

**Chars: 270.**

### Post 8 — what is in the preview

```text
In this preview: Aegis + Lens, compose over committed bundles, Probe (MCP canary proof-of-finding), Oracle (signed human escalation), release evidence engine, a composite GitHub Action, Python guard, Node client.

Not on PyPI/npm/Action Marketplace yet. PR #83 is merged.
```

**Chars: 271.** (The HUD, Python guard, Node client and adapter samples are in tree; framework wiring is not executed against the frameworks. If you verify the HUD at T0 and have room, "a local readiness HUD" could be added only if the count stays ≤280; the current copy already says "not on PyPI/npm/Action Marketplace" and notes the merge.)

### Post 9 — what is not claimed

```text
What we do not claim: not audited; not production-ready; file-content effects only; recorder/host trusted; no external timestamp, witness or TEE; no network/message/payment effects; no SCITT conformance; no standard.

Limits: docs/AEGIS_CLAIMS.md in the repo.
```

**Chars: 259.**

### Post 10 — who it is for + falsifiers

```text
Who it is for: gateway and harness builders who want an evidence sidecar; red teams who want reproducible findings; labs who need a measurable action boundary; independent verifier authors.

Falsifiers are published. If it does not survive your test, say so.
```

**Chars: 258.**

### Post 11 — links + close

```text
Code, PR and live preview:
https://github.com/Yousofalali/qat
https://github.com/Yousofalali/qat/pull/83
https://yousofalali.github.io/qat/aegis.html

Built in Aqaba. Apache-2.0. Attack it. Design partners welcome after your technical review.
```

**Chars: 242 raw; 191 weighted.** Pin the thread after posting. (PR #83 is merged at `d78ad1c`; canonical Pages link used. There is no upstream preview release — the preview release assets remain on the fork. No "official" language.)

### Post 12 — the "WAG + Passport" challenge (optional; use after the main thread or as a quote-post of the challenge)

```text
WAG (IETF Workload Authorization Grant) + Agent Passport are the authorization half, not post-execution proof. Vendors ship runtime controls and hosted audit. Show us an offline receipt of observed effects. QAT C1 partial: hash-only preview. docs/launch/WAG_PASSPORT_CHALLENGE.md
```

**Chars: 279.** (WAG = IETF **Workload Authorization Grant**, `draft-carleton-workload-authz-grant-02`, WIMSE-adopted 2026-12-22; Agent Passport = individual IETF draft `draft-le-agent-passport-03`, not an Okta product. Vendors also ship runtime controls and hosted audit/logs; "authorization half" is rhetorical, not a claim that nothing else exists. Related receipts exist (SCITT, NOA, delegation); QAT is not first/only. **C1 is partial:** an optional preview hash-only SHA-256 digest binding (`qat-aegis.authorization-binding/1`: `kind` `wag-token`/`agent-passport`, `digest`, optional unverified `action_id`/`issuer`; covered by receipt id, transaction node and Sijill proof; 14 checks unbound / 15 bound; strict flags `--require-auth-binding --expect-auth-kind --expect-auth-digest`) is implemented; token/passport validation, DPoP, nonce/expiry, issuer pinning and the full `qat-authorization-binding/1` / receipt-v2 profile are not. Full rules and exact GitHub issue/PR text: [WAG_PASSPORT_CHALLENGE.md](WAG_PASSPORT_CHALLENGE.md).)

**Runbook for posting:** owner posts posts 1–12 in order within ~2 minutes; pins post 1; attaches the video to post 1; adds alt text; checks the thread renders on mobile; replies to technical questions from the same account; no "please like/retweet"; no DMs to people who did not ask; no tagging labs, vendors, competitors or critics. The owner should stay available 2–3 hours. See [LAUNCH_MECHANICS.md](LAUNCH_MECHANICS.md) §6.3.

**If the video is not ready:** do not substitute a fake or partially verified video. Post the 11 non-video posts starting at post 2 (renumber), or hold the X thread until the video and harness are verified. The launch can slip; the claim cannot.

---

## 3. Reply-to threads (self-replies under the main thread)

Use these as reply chains after the main thread, or as replies to common questions. All are ≤280 characters at the stated counts. They carry the technical detail that does not fit in the main thread.

### Thread A — verification and trust boundary

**A1 — what the verifier checks (270 chars):**

```text
14 named verifier checks: proof signatures/hash chain/DAG, receipt id, before/after tree roots, effect diff, policy hash and verdict, effect root, effect nodes, transaction node, decision node, ledger anchors, commit consistency. The Lens repeats the recomputable parts.
```

*(14 checks for an unbound receipt. A receipt carrying the optional preview hash-only authorization binding adds an `authorization-binding` check — 15 checks. Strict verify flags can require the binding and match the expected kind and digest.)*

**A2 — recomputed vs signed-only (264 chars):**

```text
Recomputed: receipt id, policy hash, tree roots, diff, effect facts, effect root, verdict, commit state and ledger signatures. Signed-only: previews, stdout/stderr, timings, actor label and command digest — covered by the receipt signature, not derived from trees.
```

**A3 — trust boundary (276 chars):**

```text
Trust boundary: without --public-key the report says self-consistent. Pin the ledger key out of band for an identity check. The recorder/host is trusted; external anchors/witnesses are not shipped. A valid proof of a bad policy is a valid proof of that verdict, not of safety.
```

**A4 — why separate checks (245 chars):**

```text
Why 14 checks: a proof can verify while a preview is wrong. Receipt, trees, diff, policy, verdict, commit and ledger bindings each have a separate failure mode. The Lens adds browser-side recomputation; neither verifier alone is the whole proof.
```

*(The copy says 14 because it describes an unbound receipt; a bound receipt verifies with 15 checks and can be required to match an expected kind and digest.)*

### Thread B — what the 25-case range does and does not prove

**B1 — what the cases are (267 chars):**

```text
The 25 cases are evidence-bundle attacks: mutated receipt fields, trees, effect roots, policy hashes, verdicts, commit state, ledger records, signatures and bindings, plus replay/forgery attempts. Each is rejected by the real verifier; the untouched control verifies.
```

**B2 — what 25/25 does not mean (230 chars):**

```text
What 25/25 does not mean: not an audit, not a fuzzer, not completeness, not a competitor comparison. A rejection caused by malformed JSON instead of the claimed check would be a bad test; the case list maps cases to failed checks.
```

**B3 — run it / add a case (218 chars):**

```text
Run it: labs/aegis-attack-range in the canonical repo; raw output and the split-screen video are in the same tree. Add a case via PR. If a 26th verifies while hiding or inventing an effect, that is the finding we want.
```

**B4 — what the video shows (205 chars; only if the frames match):**

```text
Video: left = the mutation; right = the verifier's named check failing; then the valid control passing. It records the real harness, not a mock-up. Case list, raw output and video manifest are in the repo.
```

### Thread C — limits

**C1 — coverage (250 chars):**

```text
Known gaps: only regular-file content is an effect. Modes, read-only attributes, xattrs, ACLs, empty dirs and renames are not restored or covered. Windows ADS are refused. Linux/macOS commit has the ancestor race; the Windows lock is not a Unix lock.
```

**C2 — trust and platform (252 chars):**

```text
More: trusted recorder; no persistent Aegis ledger; no external timestamp/witness/TEE; no remote attestation; excluded paths are invisible; previews can leak secrets; browser Lens caps integers at 2^53−1. Read THREAT_MODEL and AEGIS_CLAIMS in the repo.
```

**C3 — metadata gap (237 chars):**

```text
Metadata effects mean a command could change a mode or attribute without the receipt listing it as an effect. That is a coverage gap, not a bug we claim to have fixed. If that matters for your workflow, do not rely on v0 as the boundary.
```

### Thread D — how to run it and what is actually published

**D1 — try it (246 raw / 213 weighted):**

```text
Try it:
- no install: open the live Lens at https://yousofalali.github.io/qat/aegis.html
- source: clone https://github.com/Yousofalali/qat, then cargo run -p qat-cli -- aegis demo
- verify: qat aegis verify examples/aegis-demo/allowed.aegis.json
```

**D2 — integration surfaces (276 chars):**

```text
Where it plugs in: qat wrap/qat proxy for MCP tool calls before a server; qat proxy-http for Streamable HTTP; Aegis wraps a command's file effects; composite Action verifies a bundle in CI; Claude plugin/skill and Python/Node guards. Adapters are sample-only; wiring untested.
```

**D3 — publish status (228 chars):**

```text
Labels matter: Action not on Marketplace; Python client/guard not on PyPI; Node/npm not published; plugin not in an official marketplace; preview release is Windows x64. Canonical repo + Pages are live; PR #83 merged at d78ad1c.
```

**D4 — demo is self-consistency (234 chars):**

```text
The demo creates two fresh bundles — one allowed commit, one blocked attempt — and verifies them under generated keys. Generated-key verification is self-consistency, not identity. Pin the ledger key out of band for an identity check.
```

### Thread E — working with us (honest ask)

**E1 — who we want (198 chars):**

```text
What we are looking for: 2–3 design partners with one consequential workflow; external red-team reviewers; an independent verifier author; a gateway/harness maintainer who wants an evidence sidecar.
```

**E2 — no overclaim (264 raw / 259 weighted):**

```text
We do not claim an audit, a customer, a partner, a standard, revenue or an endorsement. Evidence-room pilots are being designed as paid, bounded scopes: discovery, proof of concept, production readiness. Nothing is signed yet. Contact: https://steadywrk.app/yousof
```

### Thread F — call-time authorization vs post-execution evidence

Use these as replies to "isn't a gateway/identity layer enough?", or as an optional companion thread. All are ≤280 characters. Keep the scope: QAT-mediated calls only; no named-vendor product claims; WAG = IETF Workload Authorization Grant and Agent Passport = `draft-le-agent-passport-03`; QAT's C1 is partial: an optional preview hash-only SHA-256 digest binding is implemented, with no token/passport validation, DPoP, nonce/expiry, issuer pinning or full profile.

**F1 — gate vs runtime (268 chars; revised — acknowledge runtime controls, no "blindness" claim):**

```text
Identity at the gate is not an execution record. Runtime controls and hosted audit exist; what's rare is an offline, portable receipt of observed effects. For calls routed through QAT's proxy, each tools/call decision is a signed observed ledger node — allow and deny.
```

**F2 — what the proxy ledger records (232 chars):**

```text
Those nodes are BLAKE3+SHA-256 content-addressed and hash-chained in a parent-linked Merkle-DAG. qat proof verify checks them offline; the qat-verify-wasm module verifies the ledger in WASM. Raw arguments are stored only as digests.
```

**F3 — redaction and pinning (226 chars):**

```text
qat proof redact writes qat.redacted-proof/1: salted BLAKE3 per-field commitments with optional openings. It is unsigned and not encryption. Without an out-of-band ledger key pin, verification is self-consistent, not identity.
```

**F4 — limits (234 chars):**

```text
Limits: only calls routed through QAT. It does not see unproxied tools, the agent's shell or syscalls, and Aegis does not observe network/process effects. No TEE, PQC, DPoP or cross-call chain is shipped; the recorder/host is trusted.
```

**F5 — the evidence-backed contrast (258 chars):**

```text
Vendor-hosted telemetry and audit trails are not portable signed receipts; audit records are generally unsigned by design. Receipts exist in several forms (SCITT, NOA, delegation, Agent Passport). QAT's distinction: recomputed observed file effects, offline.
```

*(F5 replaces the inaccurate "optional signatures + heavy SIEM plumbing" framing with the evidence-backed contrast from BATTLEFIELD. QAT's evidence path is signed on its mediated route; verification is self-consistent unless the key is pinned; redacted projections are unsigned. No claim about any named vendor's internals.)*

**F6 — the binding requirement (279 chars):**

```text
Bind the receipt to the WAG token hash or Agent Passport digest, so it still proves which authorization artifact was used after expiry. Aegis has an optional preview hash-only binding; no token/passport validation or full profile yet (C1 partial). An invitation, not superiority.
```

*(C1 is partial. The optional preview binding stores a `kind` and SHA-256 `digest` plus optional unverified `action_id`/`issuer`, is signed into receipt id, transaction node and Sijill proof, and adds a 15th verifier check when present. Token/passport validation, DPoP, nonce/expiry, issuer pinning and the full `qat-authorization-binding/1` / receipt-v2 profile are not implemented.)*

**F7 — the open challenge (277 chars; no @-tags, no mass contact):**

```text
Open to Anthropic, OpenAI, Okta and any WAG/Agent Passport/runtime vendor: submit an offline-verifiable post-execution receipt that binds the token/passport digest to observed effects. No mockery, no unverified product claims, no @-tags, no mass contact. Nothing has been sent.
```

**Challenge file:** [WAG_PASSPORT_CHALLENGE.md](WAG_PASSPORT_CHALLENGE.md) — rules, scoring criteria, QAT's own self-score (C1 binding: **partial** — optional preview hash-only digest binding; token/passport validation, DPoP, nonce/expiry, issuer pinning and full profile not implemented), exact GitHub issue/PR text, and the one-line copy **"WAG + Agent Passport are the authorization half. Show us the post-execution proof."** WAG/Agent Passport definitions and related work are in that file. No vendor has been contacted; public posting requires the owner's accounts.

**Reply policy:** reply to technical questions first; point to the claim ledger and docs; do not argue with critics; do not name or mock competitors; do not ask for likes/retweets/follows; do not DM people who did not ask; if someone reports a vulnerability, move to private disclosure (SECURITY.md) and do not discuss details publicly; if a claim is wrong, correct it within 24h and pin the correction. Agents draft; the owner posts.

---

## 4. Long-form X Article alternative

**When to use:** if the authorised account has Articles/long-form posting enabled and the owner prefers one canonical piece over a thread; or as a companion posted after the thread. Do not duplicate the thread verbatim on the same day. If Articles are not available, publish the same text as a blog/whitepaper update and keep the thread. (X's long-post limits/features vary by account; check the composer.)

**Title:** Intent is a claim. Effect is evidence.

**Subtitle:** What QAT Aegis proves about an agent action — and what it does not.

**Opening media:** the attack-range video or a real Lens screenshot; alt text as above.

**Body (~800 words):**

> **Tokens expire; receipts remain verifiable.** Short-lived tokens and gateways decide who may call. Logs and transcripts persist after expiry, but they are generally vendor-hosted, unsigned records, not portable receipts. Runtime controls and hosted audit exist. What is rare is an offline, portable, third-party-recomputable receipt of observed effects.
>
> Receipts exist in several forms — SCITT transparency receipts, NOA action receipts, Agent Delegation Receipts, Agent Passport. QAT is not first or only. The difference we are testing is recomputed observed **file** effects under a bounded trial/commit transaction.
>
> An agent can say it edited the file. A gateway can say it allowed the call. A log can say what the tool reported. None of that is the same as a third party being able to recompute what actually changed.
>
> QAT Aegis is a research preview that treats one consequential command as an **effect transaction**. It snapshots a workspace, runs the command in a trial copy under OS confinement, diffs the real file effects, applies a declarative policy to those effects, optionally commits them with optimistic preconditions and rollback, and seals the receipt, tree manifests and a signed Sijill proof into one bundle. A native verifier checks it offline. The browser Lens replays the effects and recomputes receipt id, tree roots, effect diff, policy verdict and commit state with WebCrypto, and verifies the signed ledger in WASM.
>
> **What is new in this preview.** The Aegis kernel and Lens; a 25-case tamper, forgery and replay range run against the real verifier; composition over committed bundles; a composite GitHub Action; Python and Node guards; an optional preview hash-only authorization binding (kind + SHA-256 digest; C1 partial; no token/passport validation); and AEGIS-Bench v0, a local self-measurement harness. The `verify-receipt` page (22 tests passing; hosted on canonical Pages at https://yousofalali.github.io/qat/verify-receipt.html; signed `.qat-proof` and `qat.redacted-proof/1`, not Aegis effect receipts) adds a second browser-native check. The broader stack includes Probe for deterministic MCP proof-of-finding, Oracle for signed human escalation, a live readiness HUD, and a proof-carrying release-evidence engine. Some of those are in tree and not yet published to registries; PR #83 is merged at `d78ad1c` and the Windows x64 preview release assets remain on the fork.
>
> **What we attacked.** We red-teamed our own first build and found four critical Windows issues: a commit ancestor/junction swap, hidden NTFS alternate streams, an over-broad program-directory access grant, and a QAT home inside the workspace that leaked the signing key. The original exploit scripts now fail; the residual limits are published — metadata is not an effect, the recorder/host is trusted, and the non-Windows commit path still has an ancestor race. The 25-case attack range is our evidence-bundle tamper range: 25 defined attacks rejected by the real verifier, valid control accepted. It is a self-run harness, not an audit, and not a claim of completeness. We are asking for a 26th case.
>
> **Benchmarks, honestly.** AEGIS-Bench v0 is a self-measurement harness: 11/11 scenarios on one Windows host at commit 4e57506. It is not a competitor benchmark, has no independent reproduction, and cannot establish category dominance. A comparative evaluation needs a pre-registered protocol, external entrants, an independent evaluator and an independent verifier implementation. That is next; it is not done.
>
> **What we are not claiming.** Not audited; not production-ready; not a standard and not SCITT-conformant; no external timestamp, transparency log, witness, TEE attestation, PQC, DPoP, token/passport validation or full authorization-binding profile (only an optional preview hash-only binding is implemented; C1 partial); no typed network, message, payment or computer-use effects; no claim that a log cannot be rewritten by a compromised host; no customer, revenue, partner, endorsement or government backing. The preview is deliberately narrow: file-content effects inside the trial copy, with the trust boundaries written down. Aegis is not hardware-attested; the recorder/host is trusted; verification without a key pin is self-consistent, not identity. `verify-receipt` is hosted on canonical Pages; `verify.steadywrk.app` does not resolve. No independent audit.
>
> **Identity at the gate is not an execution record.** WAG (IETF Workload Authorization Grant, `draft-carleton-workload-authz-grant-02`, WIMSE-adopted 2026-12-22) and Agent Passport (`draft-le-agent-passport-03`, an individual draft — not an Okta product) are the authorization/identity half. Neither is post-execution proof; vendors also ship runtime controls and hosted audit/logs. For calls routed through the QAT MCP proxy, allow and deny decisions are signed `observed` ledger nodes (BLAKE3+SHA-256 digests, parent-linked Merkle-DAG; offline verify; `qat-verify-wasm`); `qat proof redact` adds `qat.redacted-proof/1` salted per-field commitments (unsigned, not encryption). It does not see unproxied tools, the shell or syscalls, and Aegis does not observe network/process effects. No TEE/PQC/DPoP/cross-call chain or token/passport validation is shipped; the optional preview hash-only authorization binding records kind + SHA-256 digest, not a validated authorization.
>
> **The WAG + Agent Passport challenge.** We are inviting Anthropic, OpenAI, Okta and any WAG / Agent Passport / gateway / runtime-control / hosted-audit team to submit an offline-verifiable post-execution receipt that binds the **WAG token hash or Agent Passport digest** to observed effects — so it still proves which authorization artifact was used after the token expires. No mockery, no unverified product claims, no @-tags, no mass contact; receipts exist in other forms and QAT is not first/only. QAT ships only an optional preview hash-only binding in Aegis v0 (kind + SHA-256 digest; signed into the receipt; strict verify flags), with no token/passport validation, DPoP, nonce/expiry, issuer pinning or full profile (C1 **partial**, not met); this is an invitation to build/compare, not a claim of superiority. Rules: [WAG_PASSPORT_CHALLENGE.md](WAG_PASSPORT_CHALLENGE.md). **WAG + Agent Passport are the authorization half. Show us the post-execution proof.**
>
> **Why it might matter.** Gateways, runtime controls and hosted audit make or record decisions; they are real and useful. The missing object is a portable answer to *what changed, under whose policy, with what commit state, and can I recompute it without trusting the vendor*. If that object is useful, it should survive gateways embedding it, red teams attacking it, independent implementers rebuilding the verifier, and auditors or counterparties asking for it in a real dispute. If it is not useful, the falsifiers are published too: if legitimate work is blocked, if an independent verifier cannot agree, if a new tamper case passes, if no one will run a pilot — say so. We will publish the result.
>
> **Try it.** No install, no upload: the live Lens at yousofalali.github.io/qat/aegis.html. Or run `qat aegis demo` and `qat aegis verify`. The `verify-receipt` page (https://yousofalali.github.io/qat/verify-receipt.html) checks signed proofs and redacted projections. The claim ledger, threat model, red-team report and raw results are in the repository. The spec is a personal draft, not an IETF submission; the standards route is DISPATCH, not SCITT.
>
> **What we want.** Hostile technical review: break the evidence format, try to forge a bundle, add a case to the range, build a second verifier, or tell us this is the wrong object for your stack. We are looking for a small number of design partners with one consequential workflow, and external reviewers who will publish what they find. We are not asking for upvotes, endorsements or a badge. Intent is a claim. Effect is evidence.
>
> Built in Aqaba. Apache-2.0. — Yousof / QAT

**Publishing notes for the Article:** use real links; add captions/transcript to the video; include a "Corrections" note if a number is wrong; do not use the Article to claim more than [AEGIS_CLAIMS.md](../AEGIS_CLAIMS.md). If the attack range or benchmark is not verified, cut those paragraphs to the verified facts. The Article must be posted by the authorised owner. Do not run the same copy on LinkedIn verbatim; tailor that version for enterprise/systems.

---

## 5. Measurable follow-up

Record in the launch log (one row per snapshot):

| Time | X metrics (if owner can see) | Link clicks | Replies/quote-posts (technical vs other) | Objections raised | Claims corrected | GitHub traffic/clones (owner Insights) | Independent verification attempts |
|---|---|---|---|---|---|---|---|
| Baseline (T−7) | followers, previous 7-day impressions | — | — | — | — | baseline | — |
| T+1h | impressions, engagements, link clicks | Lens/UTM | list | list | list | — | list |
| T+3h | same | same | same | same | same | — | — |
| T+24h | same | same | same | same | same | 24h delta | list |
| T+7d | same | same | same | same | same | 7d delta | list |

**Targets (hypotheses, not promises):** ≥1 substantive technical reply; ≥1 request for a case/verifier or an independent reproduction attempt; ≥2 design-partner conversations by T+7; zero unresolved factual errors; zero community-rule violations. **Not KPIs:** likes, reposts, follower growth, "virality". A reply that finds a real bug is worth more than 1,000 impressions.

**What to do with results:** turn the top objection into a T+1 doc/FAQ update; turn a technical question into a test/issue; log all corrections; do not re-post the same thread; do not engage with bad-faith accounts; do not ask for retweets. If the thread performs poorly, do not buy reach or coordinate amplification; fix the copy/artifact and wait for a new substantive update.

**Stop conditions:** any unverified number in a post; a security report that needs private handling; a platform rule flag; a factual error the owner cannot correct within 24h → pause scheduled posts, correct, then continue only when clean.

---

## 6. Sources

- [X Automation rules](https://help.x.com/en/rules-and-policies/x-automation) (updated April 2026; accessed via search snippets on 2026-12-27; page returned 403 to automated fetch).
- [X Authenticity](https://help.x.com/en/rules-and-policies/authenticity) (April 2025; same access note).
- [X How to Post](https://help.x.com/en/using-x/how-to-post) (280-character limit).
- [Show HN Guidelines](https://news.ycombinator.com/showhn.html) · [HN Guidelines](https://news.ycombinator.com/newsguidelines.html) · [HN FAQ](https://news.ycombinator.com/newsfaq.html) (for the synchronised HN post).
- Internal: [AEGIS_CLAIMS.md](../AEGIS_CLAIMS.md), [AEGIS.md](../AEGIS.md), [WHITEPAPER.md](../WHITEPAPER.md), [THREAT_MODEL.md](../THREAT_MODEL.md), [BATTLEFIELD.md](../BATTLEFIELD.md), [research/14 — big-corp battlefield](../../research/14-bigcorp-battlefield.md), [VERIFY_RECEIPT.md](../VERIFY_RECEIPT.md), [LAUNCH_MECHANICS.md](LAUNCH_MECHANICS.md), [SHOW_HN.md](SHOW_HN.md), [WAG_PASSPORT_CHALLENGE.md](WAG_PASSPORT_CHALLENGE.md), [AEGIS-BENCH local results](../../bench/aegis-bench-v0/results/AEGIS-BENCH-local-2026-12-27.md), [attack-range results](../../labs/aegis-attack-range/results/attack-range-25.md), [red-team report](../../research/08-aegis-redteam.md), [remediation](../../research/08-aegis-redteam-remediation.md).
- WAG / Agent Passport / related receipts: [WAG draft](https://datatracker.ietf.org/doc/draft-carleton-workload-authz-grant/) · [Agent Passport draft](https://datatracker.ietf.org/doc/draft-le-agent-passport/) · [NOA action receipts](https://datatracker.ietf.org/doc/draft-noa-scitt-ai-agent-receipt/) · [Agent Delegation Receipts](https://datatracker.ietf.org/doc/draft-nelson-agent-delegation-receipts/).
- Standards route: [DISPATCH](https://datatracker.ietf.org/wg/dispatch/about/), [SECDISPATCH (concluded)](https://datatracker.ietf.org/wg/secdispatch/about/), [RFC 9943](https://www.rfc-editor.org/rfc/rfc9943.html), [RFC 9942](https://www.rfc-editor.org/rfc/rfc9942.html).
