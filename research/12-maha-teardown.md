# Maha Strategies governance architecture — teardown and QAT delta

**Date:** 2026-12-27 · **Sources:** [mahastrategies.com](https://www.mahastrategies.com/), [Governed Workflow State Graph](https://www.mahastrategies.com/governed-workflow), [Enterprise MCP Gateway](https://www.mahastrategies.com/enterprise-mcp-gateway), and the public [`Maha-Strategies/maha-corp-web` PR #115](https://github.com/Maha-Strategies/maha-corp-web/pull/115) with its `docs/maha-governance-envelope.md`, `docs/orchestration-control-plane.md`, and JSON schemas.

I audited the public material because the user asked me to check Maha's architecture and “internally elevate.” This note is competitive analysis, not an accusation and not an endorsement. No Maha code was copied.

## 1. What Maha actually ships (public evidence)

Maha Strategies describes itself as an independent technology-development, research and publishing company in Wyoming. Its public software centres on evidence assurance and “governed intelligence”: traceable context, bounded authority, controlled payment, audit evidence, and replay-safe recovery.

The closest architecture is the **Maha Governance Envelope 0.1.0** and the **governed orchestration control plane** merged in PR #115 (August 2026; 1,166 tests reported by the PR author):

- **A protocol-neutral preflight envelope** for A2A, MCP and x402-gated HTTP requests. The envelope is bounded (closed schema, extra fields denied), tenant/agent/target/operation allowlisted, input-size and hop/timeout ceilings, validity window, human-review labels, and a bound x402 buyer-policy authorization digest.
- **Pure evaluator, no side effects:** the evaluator makes no network call, no signature, no payment, no storage mutation and no forwarding. Outcomes are a closed set: `proceed`, `require_review`, `deny`.
- **Metadata-only evidence:** RFC 8785 JCS SHA-256 digests of policy/envelope, reason codes and evaluation time; no prompt text, tool arguments, model output, credentials or health data; `contentRetained=false`.
- **Policy inheritance:** ordered tenant → workflow → action chains; each child can only narrow; eight-level cap; cycles and broken ancestry fail closed; resolved policy version is content-derived.
- **Durable workflow state:** closed lifecycle states (`pending`, `running`, `awaiting_input`, `awaiting_review`, `awaiting_payment`, `completed`, `failed`, `cancelled`), atomic transitions, idempotent repeated transition IDs, 30-day retention of bounded metadata.
- **Human approvals:** a `require_review` result creates a 15-minute, exact-bound approval request (action digest, resolved policy hash, tenant, task). Single-use; denial/expiry/changed input/changed policy prevent dispatch. Operator control uses a distinct environment-scoped token and idempotency key.
- **Replay-safe recovery:** atomic claim before dispatch; repeated action ID returns 409 and is never re-dispatched; an indeterminate transport outcome is recorded and is not permission to retry automatically.
- **Private/hosted packaging:** Docker/Compose/Kubernetes references; hosted mode derives one tenant per operator bearer; private mode binds one tenant and withholds unrelated routes.
- **Gateway adapters:** A2A and MCP proxy engines derive the envelope after native allowlist checks, immediately before outbound fetch; response headers carry outcome/evidence/policy digests; native JSON-RPC bodies are unchanged.

Maha's own docs are candid about limits:

- hosted identity is a static token registry (pilots, not SSO/SCIM/RBAC);
- storage requires an Upstash-compatible Redis REST endpoint;
- the governed-workflow evaluation prototype's reference store is in-memory; digests are caller-supplied; the event chain is **tamper-evident but unsigned**;
- no dispatch scheduler, no automatic tool execution, no mainnet payment;
- caller agent identity remains outside the envelope until a real authentication source exists;
- no external audit, certification or production deployment claim for the evaluation prototype.

## 2. What Maha is genuinely good at

1. **Preflight discipline.** The envelope is small, closed and fail-closed. It separates payment authorization from a generic policy check instead of duplicating x402 rules.
2. **Restrictive inheritance.** Intersecting lists and taking numeric minima is the correct monotonic policy algebra; a child cannot restore authority removed above it.
3. **Exact-bound, single-use approvals.** Binding an approval to action digest + resolved policy digest + tenant + task is the right shape. Approvals expire and cannot be replayed from changed context.
4. **Replay-safe dispatch recovery.** Refusing to retry an indeterminate action automatically is the honest boundary.
5. **Privacy by data minimisation.** Digests, reason codes and metadata only, with content retention explicitly false.
6. **Deployment packaging.** Docker/Compose/Kubernetes, hosted/private modes and a readiness surface show operational maturity beyond a prototype.

## 3. Where QAT Aegis is different — and complementary

| Dimension | Maha public architecture | QAT Aegis |
|---|---|---|
| Point of control | **Pre-dispatch**: may this action proceed? | **Post-execution**: what changed in a confined trial, and can a stranger recompute it? |
| What is signed/proven | Digests and decisions in gateway headers; workflow chain is tamper-evident (unsigned in the public evaluation prototype) | Ed25519 ledger records, signed bundle, BLAKE3/SHA-256 chain, receipt content id, tree roots, effect root, policy verdict, commit record |
| What evidence covers | Request metadata and digests; no prompts/tool content; no observed effect | Actual before/after tree manifests and observed filesystem effects; optional signed previews; explicit coverage limits |
| Isolation | Policy/evaluator only; dispatch is intentionally not automatic in the governed workflow prototype | OS-confined trial copy; commit refused unless confinement is enforced |
| Human review | Exact-bound 15-min approval request, single-use; operator control token | Ed25519 request/response protocol with separate service/operator keys; works toward role-bound, quorum, expiry, appeal |
| Settlement | No dispatch scheduler; recovery records status and digests; cannot replay a lost result | Optimistic local commit/rollback with precondition checks and a verified post-root; external settlement/compensation is future work |
| Verification | Server-side evaluator; metadata evidence | Native verifier + browser WASM + independent JS recomputation of roots/diff/policy; no QAT DB required |
| Scope promise | Protocol-neutral authority envelope for A2A/MCP/x402 | Effect transaction for files; roadmap for network/messages/payments/computer-use; interop with A2A/MCP/x402 |

**The clean composition:** Maha's envelope answers "may this actor attempt this operation under this policy now?" QAT Aegis answers "what did the attempt actually change, was the change allowed, how was it settled, and can I recompute that?" A future integration can consume a Maha-compatible preflight decision digest as an **authority attachment** inside an Aegis receipt, and return an effect receipt as the post-dispatch evidence Maha's workflow joins to its task state.

That is more useful than pretending one architecture replaces the other. It also gives QAT a clear standard target: any gateway or harness that can produce a signed preflight digest can be paired with a post-effect receipt.

## 4. Where QAT should catch up

- **Policy inheritance and monotonic attenuation.** Our Aegis policy is a flat file. Maha's parent/child chain is better for multi-tenant and workflow policies; QAT's future `qat-aegis.policy/2` should implement restrictive inheritance and content-addressed resolved policy versions.
- **Durable workflow/task state.** QAT has a ledger, not a task lifecycle state machine. Aegis transactions should eventually carry task/workflow ids, idempotency keys and state transitions.
- **Exact-bound approvals.** Our Oracle's request binds action/question/context digests, but the production design needs policy/evidence binding, single-use enforcement and clear expiry. QAT's oracle should adopt the same rigor.
- **Idempotent dispatch / recovery.** QAT Aegis's commit is local; for external effects it has neither an outbox nor a replay-safe dispatch claim. This is the biggest missing piece for payments/messages.
- **Deployment packaging.** Maha publishes Docker/Compose/Kubernetes and hosted/private modes; QAT has Docker/installers but Aegis/Oracle/Probe need a deployable control-plane story.

We should not overstate: Maha's public evaluation prototype has unsigned event history, in-memory storage and caller-supplied digests. QAT's effect proof and browser verifier are a different, stronger evidence rung for the effects they cover. Conversely, Maha's preflight workflow/approval design is ahead of our current oracle/policy inheritance. Each side has something real to learn.

## 5. Competition and collaboration stance

- **Compete on evidence, not on protocol count.** Maha is a strong preflight/orchestration architecture; QAT should be the post-effect proof layer that can plug into it.
- **Do not call Maha a paper tiger.** Its envelope, approval and recovery semantics are concrete and tested in the public PR.
- **Do not call QAT the only player.** QAT's defensible claim is the recomputable effect receipt + independent verifier + human finality with a named remedy, not “nobody else thought of governance.”
- **Interop target:** map a Maha-compatible governance-envelope digest into an Aegis authority attachment; map an Aegis receipt into a SCITT/AI-agent receipt profile and a workflow task event.
- **Respect licences and identity.** Maha is a separate company; no code reuse, no implied partnership, no use of its name in QAT marketing without agreement.

## 6. Concrete next actions

1. Add an optional `authority_ref` to Aegis receipts: `{scheme: "maha-governance-envelope/0.1.0", envelope_sha256, policy_sha256, decision}`. The value is signed, never treated as effect proof.
2. Write a short integration RFC: “Preflight digest → effect receipt → workflow state.” It would let a Maha-style gateway return an effect receipt after dispatch.
3. Implement policy inheritance in `qat-aegis` before multi-tenant control-plane work.
4. Add an idempotency/outbox design for external effects, with explicit `unknown` outcomes.
5. Benchmark QAT's verifier and receipt size against the Maha-style metadata-only approach: where is the privacy/verifiability trade-off, and what should be redacted?

## 7. Sources

- https://www.mahastrategies.com/
- https://www.mahastrategies.com/governed-workflow
- https://www.mahastrategies.com/enterprise-mcp-gateway
- https://github.com/Maha-Strategies/maha-corp-web/pull/115
- `docs/maha-governance-envelope.md`, `docs/orchestration-control-plane.md`, `public/schemas/maha-governance-envelope-0.1.0.json` (public repo, fetched 2026-12-27)

