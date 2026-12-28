# QAT frontier stack 2028 — what the evidence layer must become

**Status:** public vision memo · **Date:** 2026-12-28 · **Baseline:** QAT v3.0.0 (tag `v3.0.0`) plus v3.1-dev prototypes at commits `c08ea91` and `83e06fb` · **Author:** QAT / STEADYWRK · [qat.steadywrk.app](https://qat.steadywrk.app)

> **Thesis.** Evidence for agent actions must move from logs and receipts of local file effects to the whole accountable unit: **validated authority at execution, an approval bound to one exact call, a proof of possession bound to the bytes that ran, an effect observed on the remote surface where it landed, a checkpoint anchored outside the operator's key, and a disclosure that reveals only what the verifier needs.**
>
> QAT v3.0.0 answers "did this mediated command change these files, and can a stranger recompute that?" for regular-file content under OS confinement. That is the first room of the building. The 2028 evidence layer must cover the building: who acted, under whose grant, with which delegated scope, on exactly what payload, with what observed result — and what remains `unknown`.

**How to read this memo.** This is direction, not a roadmap commitment or a claim register. Where it and [`CLAIMS.md`](CLAIMS.md), [`AEGIS_CLAIMS.md`](AEGIS_CLAIMS.md) or [`ROADMAP.md`](../ROADMAP.md) disagree, the registers and the tree win. Every QAT capability carries one of three labels:
`SHIPPED v3.0.0` — in the release tag with a command, test or receipt;
`EXPERIMENTAL v3.1-dev prototype` — in the tree after commits `c08ea91`/`83e06fb`, tested as a standalone prototype, **not** wired into the CLI, gateway, ledger or release receipts;
`PLANNED · not claimed` — design or direction only.
External work is cited as numbered public sources with dates. Citing a draft, RFC, paper or product is analysis of public material — not adoption, endorsement, partnership, conformance, or a claim about any standards body's intent. Internet-Drafts are work in progress; arXiv papers are preprints unless stated.

## 1. QAT today: the capability ledger

| Capability (in tree) | Status | What it is / what it does not claim |
|---|---|---|
| Scope and MCP gate — [`qat-scope`](../crates/qat-scope), `qat proxy` | `SHIPPED v3.0.0` | Default-deny signed scope tokens, T0 policy, signed decisions; routed calls only, not a sandbox for arbitrary code |
| HTTP-upstream MCP proxy — `qat proxy-http` | `SHIPPED v3.0.0` | stdio-facing proxy to HTTP upstreams; not an HTTP server or gateway; no OAuth/DPoP validation |
| OS confinement for QAT-started children — [`qat-sandbox`](../crates/qat-sandbox) | `SHIPPED v3.0.0` | Windows AppContainer + Job Object; Linux Landlock + seccomp and a privileged cgroup-scoped BPF-LSM path on the recorded Ubuntu 24.04 kernel; measured fields signed into fresh receipts |
| Proof-of-effect receipts for regular files — [`qat-aegis`](../crates/qat-aegis) | `SHIPPED v3.0.0` | Bounded trial, regular-file content diff, policy verdict, commit/rollback, signed bundle, offline verifier; network, message, payment and GUI effects are not typed effects |
| Authorization digest and pinned-key EAT/CWT binding — `qat-aegis`, [`qat-attest`](../crates/qat-attest) | `SHIPPED v3.0.0` | Optional `authorization` = SHA-256 digest + unverified metadata; COSE_Sign1 ES256/EdDSA appraisal with nonce, measurement, subject-digest and time checks. Not token validation; not hardware attestation |
| Numeric-range predicates and commitment disclosure — [`qat-passport`](../crates/qat-passport), [`qat-zk`](../crates/qat-zk) | `SHIPPED v3.0.0` | Two-sided Bulletproofs range proofs + fixed Merkle sibling disclosure + verifier-only WASM; linkable, numeric only. `qat-zk` is commitment selective disclosure, explicitly not zero-knowledge |
| QEMU guest, network namespace, overlay — [`tools/qat-vm`](../tools/qat-vm/README.md) | `SHIPPED v3.0.0` | Pinned benign guest with network namespace and overlay rollback; not a hostile-guest-hardened VMM |
| Reproduction and adversarial evidence — [`repro/`](../repro/README.md), `tools/qat-ati`, `bench/proofbench` | `SHIPPED v3.0.0` | Cross-language Python kit (170 checks: 166 passed, 0 failed, 4 skipped; 17/17 tamper rejections); ATI suite 14 suites / 392 assertions; ProofBench deterministic baseline 128/128 contained, 6/6 benign controls. First-party, L1 — not an audit |
| Local checkpoint cosigner — [`qat-witness`](../crates/qat-witness) | `SHIPPED v3.0.0` | C2SP checkpoint cosignature + RFC 6962 consistency proof; local, not a public log, not registered, not in the default path |
| Quorum, signed escalation, canary probe, structural flow — [`qat-quorum`](../crates/qat-quorum), [`qat-oracle`](../crates/qat-oracle), [`qat-probe`](../crates/qat-probe), [`qat-flow`](../crates/qat-flow) | `SHIPPED v3.0.0` | k-of-n attestations wired in the stdio proxy; oracle responses are bearer evidence, not single-use tokens; probe findings are not advisories; flow replay is structural and does not verify signatures |
| External-format verifiers — [`qat-scitt-air-verify`](../crates/qat-scitt-air-verify), [`qat-tracekit-verify`](../crates/qat-tracekit-verify) | `SHIPPED v3.0.0` | In the v3.0.0 workspace: verifies SCITT AgentInteractionRecord chains from `draft-emirdag-scitt-ai-agent-execution-01`, and Tracekit `tracekit.bundle.v2` evidence. Verification only — QAT does not produce these formats |
| Exact-call approval library — [`qat-approval`](../crates/qat-approval/README.md) | `EXPERIMENTAL v3.1-dev prototype` | Compile-tested prototype: 14-field `ActionEnvelope`, domain-separated digest, Ed25519 single-use `ApprovalTicket`, nonce, expiry, in-memory registry, golden vectors, tamper/replay/concurrency tests. Not wired; own `qat-approval.*` schema and length-prefixed grammar; not wire-compatible with the design draft |
| Aegis → in-toto Statement-shaped export — [`tools/qat-intoto`](../tools/qat-intoto/README.md) | `EXPERIMENTAL v3.1-dev prototype` | Python stdlib CLI mapping a verified `qat-aegis.bundle/1` to an in-toto Statement v1-shaped JSON document with a custom QAT predicate. Unsigned, not DSSE, not validated upstream, no conformance claim |
| Aegis → OTLP/JSON-shaped span export — [`tools/qat-otel`](../tools/qat-otel/README.md) | `EXPERIMENTAL v3.1-dev prototype` | Python stdlib CLI emitting minimal `resourceSpans` JSON with one `qat.aegis.effect` span and `qat.*` correlation attributes. No `gen_ai.*`, no OTLP transport, no trusted timestamps (span times omitted), allowlist minimisation |
| Approval and remote-effect profiles — [`EXACT_CALL_APPROVAL.md`](EXACT_CALL_APPROVAL.md), [`REMOTE_EFFECT_EVIDENCE.md`](REMOTE_EFFECT_EVIDENCE.md) | `PLANNED · not claimed` | Design drafts: typed canonical envelope, view digest, WebAuthn/offline/EAT ceremonies; remote-effect envelope, evidence tiers, outcome matrix. Nothing implemented end to end |
| WAG/DPoP validation, HTTP/Streamable-HTTP MCP gate, evidence completeness and terminal outcomes, hardware-rooted attestation, computer-use adapter, external anchoring (RFC 3161 / transparency log / SCITT receipts), witness publishing, PQC, continuous fuzzing | `PLANNED · not claimed` | [`ROADMAP.md`](../ROADMAP.md) v3.1 and v4.0; no dates promised |

**Reality check.** QAT v3.0.0 is a research preview: first-party evidence, no external audit, no standards adoption, no hardware-rooted attestation. The ledger above is the whole of what we defend today; the rest of this memo is what we intend to earn.

## 2. The gap, read from the public record

| # | Gap | What public work shows (date) | QAT now | What 2028 requires |
|---|---|---|---|---|
| G1 | Authority at execution | MCP DPoP and Workload Identity Federation are Experimental (2026-12-02 / 06) [2][3]; WAG leaves PoP and `jti` replay open (2026-11-02) [5]; OAuth identity-assertion, chaining and transaction-token drafts in flight [6] | `SHIPPED`: hash-only authorization digest + unverified metadata; `PLANNED`: WAG-aware binding | Validated, issuer-pinned authority context in every receipt, recomputable offline after token expiry |
| G2 | Exact-call approval | PCAA makes approval an explicit checkpoint with enforceability classes (2026-12-21) [16]; AP2 binds closed checkout/payment mandates and returns receipts [9]; practitioner threads describe execution-time bundles needing intended action and authority [33] | `EXPERIMENTAL`: `qat-approval` library; `PLANNED`: exact-call profile | Gate-enforced, WebAuthn-verified, single-use approval bound to envelope, target state, scope, expiry and fresh challenge |
| G3 | Body-bound possession | MCP's Experimental DPoP profile binds `htm`/`htu` and explicitly **not** the request body; proof + token can be replayed within ±5 min with a different JSON-RPC body [2] | `PLANNED`: not addressed (the proposed receipt's `ath` is the token hash, not a body digest) | Request-body digest bound into proof, policy and receipt; altered-body replay rejected |
| G4 | Anchoring and non-equivocation | Rekor v2 is tiled with synchronous witnesses but returns **no timestamps** — clients fetch RFC 3161 separately [13]; SCITT RFC 9943/9942 published June 2026 and an AI-agent execution profile draft (2026-10-12) [10] | `SHIPPED`: local `qat-witness` cosigner; `PLANNED`: public anchoring, witness publishing | RFC 3161 + inclusion/consistency + pinned witness cosignatures, verified offline and fail-closed when required |
| G5 | Completeness and terminal outcomes | Proof of Execution reduces trace completeness to Effector-exclusive credentialing (2026-04-26) [18]; SCITT AIR: "an action that was never recorded leaves no gap" [10] | `PLANNED`: P0 completeness and terminal outcomes | Intent WAL, monotonic sequence, `done/refused/failed/unknown`, signed coverage manifest; never claim completeness from a chain |
| G6 | Observation-bound remote effects | AP2 treats mandates + receipts as dispute evidence [9]; NOCA separates in-flight record, uncertain outcome and evidence-gated completion [25]; StateAct verifies saved program state, not pixels [24] | `PLANNED`: remote-effect draft only; `SHIPPED` Aegis covers file content only | Typed remote-effect records with independent post-state observation, evidence tiers, independence dedupe and outcome lattice — `unknown` is a valid result |
| G7 | Idempotency and reconciliation | IETF Idempotency-Key-09 (2026-11-21): unique key, never reused with a different payload; fingerprint mismatch → 422, concurrent → 409, missing → 400 [8] | `PLANNED`: exact-call approvals and idempotency | Gate refuses same-key/different-digest; crash or timeout enters an explicit reconcile state; never blind retry |
| G8 | Tool and instruction provenance | MCP tool poisoning: 22.9% attack success over 9,720 cells; no framework with intentional defence; description scanner 20/45 at 7.2% false positives (AISec '26) [23] | `SHIPPED`: quorum; `PLANNED`: manifest hash and pinning | Pinned `manifest_hash`/`tool_hash` in every receipt; change blocks or triggers review; no "poison detection" claim |
| G9 | Memory provenance | Memory-lifecycle survey proposes provenance, versioning and policy-aware retention across six phases (v7, 2026-12-05) [22]; trajectory-signature poisoning detector falsified: FPR 24.7–57.6%, PPV ≤3.85% at 1% prevalence [21] | `PLANNED`: nothing shipped; structural flow replay only | Signed memory write/retrieve provenance with a retrieval-observability flag; detectors are not evidence |
| G10 | Observability interop | OTel GenAI conventions moved repo, shipped v0.1.0 (2026-11-21), `gen_ai.*` still Development [11]; W3C Trace Context Level 2 CRD (2024-03-28) [12] | `EXPERIMENTAL`: OTLP/JSON-shaped `qat.aegis.effect` export, no `gen_ai.*`; `PLANNED`: GenAI-shaped export | Evidence-linked spans carrying receipt digests; traces remain correlation, receipts remain evidence |
| G11 | Hardware root | Trustee attestation service and NVIDIA NRAS v4 (EAT JWT) exist [26]; TDX + confidential-GPU EAR profile draft [27]; TEE.fail breaks Intel/AMD TEE guarantees with a sub-$1,000 DDR5 interposer [28][29] | `SHIPPED`: pinned-key EAT/CWT appraisal; `PLANNED`: real quote and endorsement-chain verification | Verified quotes with separate appraisal booleans; hardware trust stated as bounded, never "trustless" |
| G12 | Selective disclosure | AP2 uses SD-JWT for mandates [9]; SCITT AIR uses redaction receipts that keep the original hash [10] | `SHIPPED`: numeric-range Bulletproofs only | Salted commitments + per-field disclosure for evidence bundles; predicates over committed data without raw payload |

## 3. What is genuinely new in the next 24 months

The next 24 months are not "better logs". Eight shifts define the new stack (predictions are ours; the dates cited are evidence that each shift has started):

1. **Identity becomes execution-bound authority.** A grant stops being a shared bearer key. It becomes a short-lived, sender-constrained, issuer-pinned assertion whose validated claims travel with the action [1][2][3][5][7].
2. **The approval replaces the signature at the centre of the receipt.** A signed record is no longer the unit of trust; an approval bound to one exact envelope digest, one target state, a short expiry and a single use is [16][9].
3. **Possession proofs get bound to bytes.** `htm`/`htu` is not enough when every MCP call is a POST to the same endpoint; the request-body digest becomes part of what the gate and the receipt check [2].
4. **"It returned 200" stops counting as an effect.** Remote effects are established only by fresh, independent post-state observation with a causal anchor; attempt acknowledgements are labelled `attempt_only`, and `unknown` is a terminal state [9][24][25].
5. **"Offline-verifiable" must mean "externally anchored".** A local key is not a clock and not a witness; RFC 3161 over a checkpoint, inclusion and consistency proofs, and pinned witness cosignatures become table stakes for consequential evidence [10][13][14].
6. **Traces converge with, but never replace, evidence.** OTel GenAI spans and W3C trace context propagate correlation across agents and tools [11][12]; the receipt digest inside the span is the verifiable object when the dashboard is gone.
7. **Persistent memory becomes part of the evidence surface.** Provenance, versioning and rollback for memory writes — not a classifier — is the defensible control [21][22].
8. **Hardware roots arrive, and are hedged.** Quote verification becomes ordinary via services such as Trustee and NRAS [26], while TEE.fail shows physical trust limits [28]; the honest interface is separate appraisal facts, not one "attested" badge.

## 4. North star: the evidence bus

```
        DECIDE                         RECORD                                       PROVE                          CONSUME
  ┌──────────────────┐      ┌──────────────────────────────┐      ┌──────────────────────────────┐      ┌──────────────────┐
  │ scope + policy   │─────▶│  EVIDENCE BUS                │─────▶│ anchor / witness             │─────▶│ offline verifier │
  │ authority context│      │  append-only · signed ·      │      │ RFC 3161 timestamp           │      │ pinned keys      │
  │ exact approval   │      │ domain-separated · monotonic │      │ tiled log inclusion + cons.  │      │ no operator      │
  └──────────────────┘      │ one canonical action id      │      │ witness cosignatures         │      │ no network       │
           │                └──────────────────────────────┘      └──────────────────────────────┘      └──────────────────┘
           ▼                              ▲                                      │
  effect adapters: files · messages ·      │  intent → authority → approval →     ▼
  uploads · payments · browser/GUI ·       │  effect record(s) → closing record   selective disclosure (per-field / predicate)
  memory / tool manifests                  └──────────────────────────────────────
```

**Five record families travel on the bus.** Each is canonical bytes (RFC 8785 JCS where JSON), a domain-separated digest, a signature, and a link to the previous record or checkpoint.

1. **Intent record** — written before approval and before dispatch: the proposed call, normalised arguments digest, target-state digest, timestamp, ledger position. Evidence of prior intent, never authority. `PLANNED · not claimed`.
2. **Authority context** — the validated grant in force: issuer, key id, immutable subject, audience, expiry, `jti`, asserted and granted scopes, DPoP confirmation and delegation-chain digests. Raw tokens are never stored. `PLANNED · not claimed`.
3. **Approval binding** — one exact envelope digest, target state, policy scope, approver and ceremony method, nonce, expiry, single use. `EXPERIMENTAL v3.1-dev prototype` library exists; gate integration `PLANNED · not claimed`.
4. **Effect record** — typed: file-content diff (`SHIPPED v3.0.0` for regular files under Aegis), remote effect (`PLANNED · not claimed`), computer-use observation (`PLANNED · not claimed`), memory provenance (`PLANNED · not claimed`). It carries observation identity, source class, independence group, causal anchor, postcondition result and outcome.
5. **Closing record** — terminal outcome `done | refused | failed | unknown`, unresolved conflicts, coverage manifest (mediated / measured / open / unobserved) and the checkpoint. Ledger v2 fields are `PLANNED · not claimed`; the local cosigner exists (`SHIPPED v3.0.0`).

**Bus invariants — what makes this an evidence bus rather than a log pipeline:**

- One canonical action id threads intent, authority, approval, effects and closure; every link is a digest, not a free-text reference.
- No effect is `done` on evidence from the same independence group that acknowledged the attempt; duplicate documents from one group count once.
- Authority is recorded as a *validated* context (issuer-pinned, claims checked, replay handled) or explicitly marked `not_validated`.
- Completeness is a declared claim backed by a coverage manifest and an optional dual-sided cross-check; it is never inferred from the presence of a chain.
- An unresolved outcome stays `unknown` until an observation resolves it; a burnt approval is never auto-restored.
- A verifier needs only the bundle, pinned keys and, when required, anchor material; a missing required anchor fails closed.

## 5. Protocol sketches

Only where the mathematics or encoding is precise enough to be wrong. All four are QAT proposals or targets unless marked shipped; none is a standards claim.

### 5.1 Body-bound proof of possession (QAT profile on top of MCP's DPoP extension)

```
# per request; DPoP proof claims as in RFC 9449 / MCP DPoP profile [2]
bd  = base64url( SHA-256( raw_request_body_bytes ) )                     # exact on-wire bytes
jd  = base64url( SHA-256( "qat.mcp.jsonrpc/v1" || 0x0A || JCS(parsed_jsonrpc) ) )   # optional, argument equality
proof: htm == method ; htu == request URI (no query/fragment) ; iat within ±300 s ;
       ath == base64url(SHA-256(access_token)) ; jkt == RFC 7638 thumbprint(JWK) ;
       jti unseen in window (or server nonce) ; body_sha256 == bd        # QAT profile extension
record: (bd, jd, jkt, ath, htm, htu, iat, jti) in the in-flight record before forwarding
```

The MCP DPoP profile deliberately adds no request-body digest and makes `jti` tracking optional [2]. A gate adopting this profile recomputes `bd` on the bytes it forwards, records it, and fails closed when a proof or receipt shows different bytes for the same possession proof. RFC 9421 `Content-Digest` is the HTTP analogue; the MCP profile does not use it.

### 5.2 Authority context (validated before dispatch; only its digest and labels enter the receipt)

```
authority_context:
  schema: qat-authority-context/1
  issuer:        { id: <https URL>, key_id: <kid>, jwks_thumbprint: sha256:… }
  grant:         { typ: "oauth-wag+jwt", sub: <opaque agent id>, aud: <AS issuer>,
                   iat, exp, jti, scope_asserted: [...] }              # validated claims, never the raw token
  token_context: { jkt, ath, htm, htu, body_sha256, token_jti? }       # DPoP-bound exchange result
  delegation:    { root_key_id, depth, leaf_jws_sha256, effective_scope_digest }   # if a chain was presented
  record:        { grant_sha256: sha256:…, validated_at_unix, validator: "qat-gate/<version>" }
```

Validation rejects any `typ` other than `oauth-wag+jwt`, verifies only under the registered issuer key for exactly one registration, treats `sub` as opaque and `nickname` as display-only, enforces single-use `jti` in the assertion window itself, and records asserted versus granted scopes [5]. For a delegation chain, `par_hash` links each child to its parent's JWS Signing Input; subsumption requires child scopes and constraints to be a subset (meet) of the parent's; expiry and depth are monotonic [7].

### 5.3 Exact-call binding (target profile in [`EXACT_CALL_APPROVAL.md`](EXACT_CALL_APPROVAL.md))

```
H(domain, v) = SHA-256( ASCII(domain) || 0x0A || JCS(v) )            # RFC 8785 JCS, strict parser
env_d  = H("qat-exact-call.envelope/v1",     E)                       # the value a human approves
args_d = H("qat-exact-call.args/v1",         raw_args)                # actual normalised outbound payload
st_d   = H("qat-exact-call.target-state/v1", observed_target)
pol_d  = H("qat-exact-call.policy-scope/v1", policy_and_grant_snapshot)
view_d = H("qat-exact-call.view/v1", {schema:"qat-exact-call.view-input/1", envelope:E, arguments:raw_args})
appr_d = H("qat-exact-call.approval/v1",     approval_statement)      # decision, env_d, audience, approver, nonce, expiry, decided_at
exec_d = H("qat-exact-call.execution/v1",    execution_context)       # env_d, appr_d, st_d, pol_d, single_use_id, attempt_id, attestation_mode
dispatch iff recomputed(env_d, args_d, st_d, pol_d, view_d, appr_d) == approved values
           AND now < expires_at AND single_use_id : unused --CAS--> claimed(attempt_id)
           AND fresh challenge: eat_nonce == challenge AND subject_digest == exec_d
```

What is in the tree: [`qat-approval`](../crates/qat-approval/README.md) (`EXPERIMENTAL v3.1-dev prototype`) exercises the same threat model with its own `qat-approval.*` schema and length-prefixed canonical grammar — NFC-normalised strings, integer-only numbers, a 14-field envelope, Ed25519 ticket, an in-memory single-use registry, and tests including exactly-one-winner concurrent redemption. It is not the wire profile above, not wired to the CLI, gateway or receipts, and its replay protection does not survive restart or a second host. The profile above is `PLANNED · not claimed`.

### 5.4 Anchoring: Merkle inclusion and RFC 3161

```
leaf_i   = SHA-256(0x00 || d_i)                 # d_i = domain-separated digest of a receipt/ledger record
node     = SHA-256(0x01 || left || right)       # RFC 6962-style Merkle tree
root_n   = MTH(d_0 … d_{n-1}) ; checkpoint = SignedNote(origin, size=n, root_n)
inclusion(i, n): O(log n) sibling hashes → recompute root → must equal checkpoint root
consistency(m, n): proof that root_m is a prefix of root_n (append-only)
timestamp = RFC 3161 TimeStampToken over SHA-256(checkpoint bytes) from a pinned TSA
witness   = cosignature over the same checkpoint note by keys pinned in the verifier trust root
```

Rekor v2 — the tiled, synchronously witnessed log design — does not act as a timestamping authority and does not return Signed Entry Timestamps; clients should obtain an RFC 3161 timestamp separately [13][14]. [`qat-witness`](../crates/qat-witness) (`SHIPPED v3.0.0`) performs local C2SP cosignature and RFC 6962 consistency verification; a public anchoring path and an offline anchor verifier are `PLANNED · not claimed`.

## 6. Ten hard problems, with falsifiable milestones

Each milestone is written so that a failing run is informative and a passing run is checkable by a stranger from the repository.

| # | Hard problem | Falsifiable milestone (pass/fail) |
|---|---|---|
| 1 | Binding authority at execution | Generated WAG/DPoP fixtures: accept the valid context; reject wrong `typ`, `alg: none`, wrong issuer key, `aud` mismatch, `jti` replay and token/body swap — each with a named error code and no raw token in the exported bundle |
| 2 | Proving the executed call equals the approved call, once | 15 exact-call conformance vectors pass; any field, recipient or amount change invalidates; `now == expires_at` rejected; 100 concurrent consumptions yield exactly one winner; replay after restart fails on a durable registry |
| 3 | Binding the possession proof to bytes | A captured proof + token replayed with an altered JSON-RPC body is rejected at the gate and reported in evidence; the unaltered body is accepted; test corpus published |
| 4 | Observation-bound remote effect | For one real surface, a fixture with only a UI toast and HTTP 2xx ends `unknown/indeterminate`, never `done`; a fresh independent observer with a causal anchor ends `done`; two items from one independence group count once |
| 5 | Complete-or-honest ledger | Verifier rejects any `complete` claim missing intent record, monotonic sequence, terminal outcome or coverage manifest; injected dropped call, truncated tail and timeout each change the verdict; no false "complete" survives the tamper suite |
| 6 | Anchoring and non-equivocation | Offline verifier validates RFC 3161 + RFC 6962 inclusion/consistency + pinned witness cosignature with no network; fails closed on missing or stale timestamp, wrong root, wrong tree size or wrong key; two implementations agree on all vectors; a witness signing two roots of the same size is caught |
| 7 | Provenance of tool definitions and memory | Any edit to a tool description, schema or annotation changes `tool_hash`; a pinned manifest blocks the changed tool before dispatch; a memory-provenance record verifies and renders `retrieval_observable: false` honestly; no detector accuracy is claimed |
| 8 | Idempotency and reconciliation | Same key + different envelope digest is refused before dispatch; target 409/422 is recorded as conflict, not success; crashes at each of the four windows end in `done`, `unknown` + reconcile, or `failed` — never a silent duplicate |
| 9 | Hardware-rooted appraisal without overclaim | One real TEE quote (CPU and confidential GPU) verified against vendor chain, TCB and nonce bound to the recorder key; known-bad vectors (wrong measurement, stale TCB, borrowed GPU token) rejected; output exposes separate `signature_ok`, `evidence_bound`, `measurement_matches`, `tcb_fresh`, `appraised`; no "trustless" wording |
| 10 | Selective disclosure of evidence | A verifier checks a policy predicate over committed evidence without receiving the raw payload; dictionary guessing of a low-entropy value fails without the salt; redaction is signed, and hiding a field the predicate requires makes verification fail closed |

## 7. Anti-goals

What we will not build, claim or imply — even when the market rewards it:

- **No trustless hype.** QAT is not "unhackable", "trustless", "quantum-safe", "fully zero-knowledge" or "complete". Signatures and receipts move trust to a named key, host or hardware root; they do not remove it.
- **No hardware overclaim.** Pinned-key EAT/CWT appraisal is not hardware attestation. A verified quote proves a measurement ran on a genuine platform under a policy — not that the code is correct, the recorder honest or the action authorised. TEE.fail is a standing reminder [28].
- **No new format without conformance vectors and a second independent verifier.** The agent-evidence space already has 15+ overlapping individual drafts [10]; the scarce good is executable vectors and cross-implementation parity, not another schema.
- **No detector marketing.** Trajectory-signature poisoning detectors publish benign false-positive rates of 24.7–57.6% and PPV ≤3.85% at 1% prevalence [21]; we will not sell "poisoning detection".
- **No inline taint-blocker claims from client-supplied labels, and no "blocks exfiltration".** Structural flow replay is a review aid; labels supplied by the agent are hints [20].
- **No TSA, transparency log or IdP of our own.** Use RFC 3161 TSAs, existing tiled logs and witness networks, and platform identity providers; QAT runs at most a cosigner and a verifier.
- **No payment rail or mandate issuer.** AP2 and adjacent protocols own commerce; QAT binds mandate, receipt and effect digests into one verifiable bundle [9].
- **No pixel-truth postconditions.** Screenshots are lossy renderings of state; gate on program state or server records [24].
- **No dashboard, SIEM or raw-content lake.** Traces are correlation hints from the same producer; receipts and anchors are the evidence [11].
- **No "exactly-once", "complete log", "non-equivocating by default" or "proven intent".** Each is false or unprovable with a single local chain [8][18].
- **No roadmap item in the present tense.** A capability exists only when the tag contains code plus a command, test or receipt.

## 8. What must be true by 2028

- A stranger installs a published package, mediates one action, anchors the checkpoint, and verifies receipt and anchor offline with two independent implementations. (`PLANNED · not claimed` as an exit criterion of v3.1.)
- Every consequential mediated call carries a validated authority context, an exact-call approval bound to its argument and target digests, and a possession proof bound to the executed body.
- At least two non-file effect classes — one remote message or upload surface and one computer-use surface — have typed evidence with independent post-state and honest `unknown`.
- Completeness is a declared, checked claim with a coverage manifest; omitted, truncated and timed-out actions are visible to a verifier.
- Hardware-rooted appraisal, where present, is reported as a set of checks, not an adjective; selective disclosure is available before raw payloads are shared.
- The claim register stays narrower than the ambition. That has been QAT's discipline since v1, and it is the only reason the receipts are worth reading.

> **Intent is a claim. Effect is evidence. Authority and intent, bound to execution and anchored outside the operator, are the next evidence.**

---

## Sources (accessed 2026-12-28 unless stated)

1. [Model Context Protocol — Authorization, specification 2026-07-28](https://modelcontextprotocol.io/specification/2026-07-28/basic/authorization) — specification, 2026-07-28.
2. [MCP ext-auth — DPoP Profile for MCP (experimental)](https://github.com/modelcontextprotocol/ext-auth/blob/main/specification/experimental/dpop.mdx) — experimental extension, search-index date 2026-12-19; SEP-1932 moved to Experimental 2026-12-02.
3. [What changed · MCP spec yet?](https://mcpspecyet.org/changes) — third-party change tracker; entries 2026-11-12 → 2026-12-27 (SEP-1933 Workload Identity Federation Experimental 2026-12-06; evidence-adjacent SEPs removed or parked).
4. [J. DeCock, "Hardening OAuth in the newest 2026-07-28 MCP Release Candidate", Duende Software, 2026-07-30 (updated 2026-11-12)](https://duendesoftware.com/blog/20260730-hardening-oauth-in-mcp-release-candidate) — vendor engineering blog.
5. [P. Carleton et al., "Workload Authorization Grant", draft-carleton-workload-authz-grant-02, IETF WIMSE, 2026-11-02](https://datatracker.ietf.org/doc/draft-carleton-workload-authz-grant/) — Internet-Draft.
6. OAuth drafts: [draft-ietf-oauth-identity-assertion-authz-grant-06](https://ietf.org/archive/id/draft-ietf-oauth-identity-assertion-authz-grant-06.txt) (2026-10-30); [draft-ietf-oauth-identity-chaining-17](https://datatracker.ietf.org/doc/html/draft-ietf-oauth-identity-chaining-17) (2026-07-19); [draft-ietf-oauth-transaction-tokens-11](https://datatracker.ietf.org/doc/draft-ietf-oauth-transaction-tokens) (index 2026-12-16).
7. [R. Asor, "Verifiable Attenuated Delegation for AI Agent Chains", draft-asor-wimse-agent-delegation-chain-01, 2026-09-03](https://ietf.org/archive/id/draft-asor-wimse-agent-delegation-chain-01.html) — individual Internet-Draft (WIMSE).
8. [J. Jena, S. Dalal, D. Tishkin, "The Idempotency-Key HTTP Header Field", draft-ietf-httpapi-idempotency-key-header-09, 2026-11-21](https://ietf.org/archive/id/draft-ietf-httpapi-idempotency-key-header-09.html) — Internet-Draft.
9. [Agent Payments Protocol (AP2) specification v0.2](https://ap2-protocol.org/ap2/specification/) — protocol specification, accessed 2026-12-28.
10. [P. Emirdag, D. Feichtinger, "AI Agent Execution Profile of SCITT", draft-emirdag-scitt-ai-agent-execution-01, 2026-10-12](https://ietf.org/archive/id/draft-emirdag-scitt-ai-agent-execution-01.html) — individual Internet-Draft; plus [RFC 9943](https://www.rfc-editor.org/rfc/rfc9943.html) and [RFC 9942](https://www.rfc-editor.org/rfc/rfc9942.html) (June 2026).
11. [OpenTelemetry GenAI Semantic Conventions repository](https://github.com/open-telemetry/semantic-conventions-genai) — repository accessed 2026-12-28 (v0.1.0 released 2026-11-21; conventions in Development); [Agnost AI, "OpenTelemetry GenAI semantic conventions: what they cover, their status in 2026", 2026-12-03 (updated 2026-12-07)](https://agnost.ai/blog/opentelemetry-genai-semantic-conventions) — vendor analysis.
12. [W3C Trace Context Level 2, Candidate Recommendation Draft, 2024-03-28](https://www.w3.org/TR/trace-context-2/) — specification draft.
13. [Sigstore, "Rekor v2, a Tiles-based Transparency Service"](https://github.com/sigstore/architecture-docs/blob/main/rekor-v2-spec.md) — architecture specification, accessed 2026-12-28.
14. [Trustbeat, "RFC 3161 timestamps explained", 2026-10-14](https://trustbeat.eu/en/blog/rfc-3161-timestamp-explained) — explainer; [RFC 3161](https://www.rfc-editor.org/rfc/rfc3161).
15. [in-toto Enhancement ITE-6, Attestation Framework](https://github.com/in-toto/ITE/blob/master/ITE/6/README.adoc) — specification; [SLSA v1.2 Build Provenance](https://slsa.dev/spec/v1.2/build-provenance) — specification.
16. [Z. Wang, "Proof-Carrying Agent Actions: Model-Agnostic Runtime Governance for Heterogeneous Agent Systems", arXiv:2606.04104 v2, 2026-06-02 / 2026-12-21](https://arxiv.org/abs/2606.04104) — preprint.
17. [Z. Wang, "CAVA: Canonical Action Verification and Attestation for Runtime Governance of Agentic AI Systems", arXiv:2607.13716, 2026-07-15](https://arxiv.org/abs/2607.13716) — preprint.
18. [J. Rhodes, G. Kang, "Proof of Execution: Runtime Verification for Governed AI Agent Actions", arXiv:2607.05397, 2026-04-26](https://arxiv.org/abs/2607.05397) — preprint.
19. [L. Wang et al., "zkAgent: Verifiable LLM Agent Execution via One-Shot Transcript Proofs", IACR ePrint 2026/199](https://eprint.iacr.org/2026/199) — received 2026-02-07, revised 2026-09-13; marked ACM CCS 2026.
20. [Y. Cai, W. Tang, C. Wen, S. Qin, "Ghost in the Agent: Redefining Information Flow Tracking for LLM Agents", arXiv:2604.23374, 2026-04-25](https://arxiv.org/abs/2604.23374) — preprint.
21. [J. W. Leong, "Retrieval Observability Bounds on Provenance Detection for Agent Memory Poisoning", arXiv:2606.30566 v3, 2026-06-29 / revised 2026-09-27](https://arxiv.org/abs/2606.30566) — preprint.
22. [Z. Lin et al., "A Survey on Long-Term Memory Security in LLM Agents", arXiv:2604.16548 v7, 2026-04-17 / revised 2026-12-05](https://arxiv.org/abs/2604.16548) — preprint.
23. [F. Shaikh, B. Montaruli, "MCP Tool Poisoning in Agentic AI Frameworks: A Cross-Framework Measurement Study", arXiv:2611.03555 v2, 2026-11-09](https://arxiv.org/abs/2611.03555) — AISec '26 workshop paper.
24. [Y. Yang et al., "StateAct: Program State, before Pixels, for Long-Horizon Computer-Use Agents", arXiv:2607.22798, 2026-07-24](https://arxiv.org/abs/2607.22798) — preprint.
25. [NVIDIA, "NVIDIA-Labs Open Computer Agent (NOCA)", arXiv:2612.29645, 2026-12-17](https://arxiv.org/abs/2612.29645) and ["Five Controls That Help Keep Computer-Use Agents Within Scope", 2026-12-18](https://research.nvidia.com/ai-security/five-controls-help-keep-computer-use-agents-within-scope) — paper and research post.
26. [Confidential Containers Trustee attestation-service](https://github.com/confidential-containers/trustee/blob/main/attestation-service) and [NVIDIA attestation — Hopper single-GPU example](https://docs.nvidia.com/attestation/quick-start-guide/latest/attestation-examples/hopper_single_gpu.html) — project and vendor documentation (index 2026-12-02 / 2026-12-14).
27. [draft-kykdxy-rats-tdx-cgpu-ear-profile-01, EAT Attestation Result profile for TDX CVM + confidential NVIDIA GPU](https://ietf.org/archive/id/draft-kykdxy-rats-tdx-cgpu-ear-profile-01.txt) — individual Internet-Draft (index 2026-12-19).
28. [TEE.fail](https://tee.fail) — research site (index 2026-12-26); [BleepingComputer, "TEE.Fail attack breaks confidential computing on Intel, AMD, NVIDIA CPUs", 2025-10-28](https://bleepingcomputer.com/news/security/teefail-attack-breaks-confidential-computing-on-intel-amd-nvidia-cpus) — press report.
29. [Z. Gu et al., "Blueprint, Bootstrap, and Bridge: A Security Look at NVIDIA GPU Confidential Computing", MLSys 2026](https://proceedings.mlsys.org/paper_files/paper/2026/hash/906419cd502575b617cc489a1a696a67-Abstract-Conference.html) — conference paper.
30. [OWASP, "MCP Tool Poisoning"](https://owasp.org/www-community/attacks/MCP_Tool_Poisoning) — community attack description (index 2026-11-30).
31. [R. K. Durga, "Cryptographic Execution-Trace Verification, JCS Canonicalization, and Fail-Closed Delegation Attestation for Autonomous AI Agents", draft-durga-agenttrust-trace-verification-01, 2026-11-16](https://ietf.org/archive/id/draft-durga-agenttrust-trace-verification-01.html) — individual Internet-Draft.
32. [UCAN Delegation Specification](https://ucan.xyz/delegation) and [Eclipse Biscuit Datalog reference](https://doc.biscuitsec.org/reference/datalog.html) — project specifications (index 2026-12-14 / 2026-12-24).
33. Hacker News, practitioner threads (qualitative, self-reported; index dates January and March 2026): ["Show HN: K9 Audit — causal intent-execution audit trail for AI agents"](https://news.ycombinator.com/item?id=47344702) and ["Show HN: Circe — deterministic, offline-verifiable receipts for AI agent actions"](https://news.ycombinator.com/item?id=46687551).

---

*QAT is independent research by STEADYWRK. Nothing here is affiliated with, endorsed by or speaking for any standards body, vendor or lab named in the sources. v3.0.0 is a research preview, not audited.*
