# Intent is a claim. Effect is evidence.

**QAT Aegis — an open proof-of-effect layer for autonomous agents.**

Agents are no longer confined to chat. They edit repositories, run builds, call
tools, send messages, move money, and drive browsers. The industry has
responded with gateways that decide before an action and logs that describe it
afterwards. Neither proves what changed.

A gateway can say: "this call was allowed by policy." A log can say: "the tool
reported success." A dashboard can say: "the agent was observed." None of those
answers the question that actually matters when something goes wrong:

> **What did the agent change, under whose authority, and can a stranger
> verify it without trusting the machine that recorded it?**

QAT Aegis is our answer. It turns a consequential action into an **effect
transaction**:

1. the action runs in a trial copy under OS confinement;
2. QAT observes the real effect set — files created, modified or deleted;
3. a declared policy rules on those effects, not on the command's text;
4. allowed effects are committed with optimistic preconditions and rollback;
5. a content-addressed receipt, effect nodes and a signed ledger proof are
   sealed into a portable bundle;
6. a native verifier and a browser verifier recompute the roots, diff, policy
   verdict and commit consistency;
7. where a machine verdict is not enough, a named human signs a decision bound
   to the exact action, policy and evidence.

That is the whole primitive. It is open, local-first, Apache-2.0, and built
from Aqaba.

## The recourse equation

```
Recourse = Authority × Isolation × Observation × Settlement × Proof × Finality
```

Multiply, don't add. A zero anywhere collapses the product for consequential
work. A strong gateway with no post-effect proof is pre-action theatre. A
sandbox with no provable settlement is an expensive `chroot`. A signed log with
no named human recourse is a PDF from a vendor. A human approval button with no
cryptographic binding is a screenshot.

QAT is being built to own the late half of that equation and to compose with
the tools that own the early half: Busbar and Bifrost for pre-action routing
and budgets; Claude Code, Codex, Cursor, ECC and DeepSeek Harness for agent
work; Pane and T3 Code for agent management; Agent-Reach and reverse-api-engineer
for turning the web into tools; Decepticon for authorized red teams. We do not
need to replace those tools. We need to make their actions provable.

## What we actually shipped

As of this writing:

- `qat aegis demo` runs an allowed transaction that commits two file effects and
  a blocked transaction that rolls back, on Windows AppContainer enforced,
  and writes two verifiable proofs.
- `qat aegis verify` recomputes receipt id, policy hash, tree roots, effect
  diff, effect root, policy verdict, signed-node bindings and commit
  consistency.
- The browser Lens opens a bundle, verifies the Sijill proof with the real WASM
  verifier, independently recomputes the SHA-256 roots/diff/verdict in
  JavaScript, and shows a time-travel playback of the transaction.
- QAT Oracle is a separate Ed25519 request/response protocol and MCP server for
  signed human escalation.
- QAT Probe is a deterministic, authorized stdio-MCP proof-of-finding harness
  with a canary-effect oracle and signed findings.
- `qat aegis run` is fail-closed by default: it requires OS confinement for a
  commit and marks an unconfined trial honestly.

These are early, audited-by-nobody, and deliberately narrow. That is the point.
A primitive should be small enough to attack.

## What we refuse to claim

- No "unbreakable", no "zero vulnerabilities", no "audited" without an external
  report.
- No "zero-knowledge" while our disclosure layer is commitment-based.
- No "hardware-attested" while keys are software Ed25519.
- No "IETF standard" while the draft is a personal draft for review.
- No "proves the model was honest". That is a different proof (FlashProve,
  TEE, model commitments), and we want to compose with it, not blur it.
- No revenue theatre. We have no paying customers yet; the plan is a
  falsifiable sequence, not a forecast.

## Why this can matter

The 2027 agent economy will not run on demos. It will run on authority,
settlement and recourse. Receipts are becoming standard infrastructure: SCITT
has RFCs, AP2/x402 are defining payment evidence, and frontier labs are
investing in proving inference. The missing object is the **effect receipt**
that connects a model's action to the state of the world.

If that object is open and independently verifiable, it can become the
substrate for agent insurance, regulated deployment, red-team findings, and
the everyday trust users need to let an agent act on their behalf. If it is
closed and vendor-defined, every platform will issue its own unverifiable
checkmark.

We choose open.

## What “liberation” means here

There is a loud, understandable impulse in the AI underground to “liberate”
models from guardrails. We are not building that. Removing a model's refusals
does not give an operator control; it moves the risk somewhere less visible.

The liberation that matters for autonomous work is different: **liberating
operators from unverifiable claims** by gateways, agent frameworks and labs.
You should not have to trust a screenshot, a vendor dashboard or a model's
self-report. You should be able to recompute the effect, inspect the policy,
see who approved the exception and know what remedy exists.

That is a pro-user, pro-safety, pro-openness position. It does not require
breaking anyone's safety system; it requires making the evidence real.

**Aqaba, Jordan · STEADYWORK · December 2026**

*Bound the agent. Observe the effect. Prove what changed. From Aqaba, with
proof.*
