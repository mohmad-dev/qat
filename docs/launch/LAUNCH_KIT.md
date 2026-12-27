# QAT Aegis launch kit

Use only after the release artifacts are final and the owner has approved the
exact text. Nothing in this folder has been posted or sent.

## One-liner

> QAT Aegis: run an agent's action in a bound trial, observe what actually
> changed, rule on the effects, commit or roll back, and seal proof a stranger
> can recompute offline.

## 30-second pitch

Gateways decide before an agent acts; logs describe what it says happened.
Neither proves what changed. QAT Aegis makes an action an effect transaction:
confined trial → real-effect diff → policy verdict → optimistic commit or
rollback → signed ledger proof → browser and native verification. It is
Apache-2.0, local-first, and built from Aqaba. It is not a gateway, a scanner
or a certifier — it is the proof layer those tools can plug into.

## Show HN

**Title:** Show HN: QAT Aegis – proof-of-effect receipts for AI-agent actions

**Body:**

> Every agent-security product tells you what the agent was allowed to do, or
> what a tool reported. I want the other half: a portable proof of what
> actually changed.
>
> `qat aegis run` snapshots a workspace, copies it to a trial sandbox, runs the
> command under OS confinement (Windows AppContainer / Linux Landlock+seccomp),
> diffs the real filesystem effects, evaluates a policy on those effects, and
> either commits (with optimistic preconditions + rollback) or leaves the
> workspace untouched. It seals the receipt into a signed ledger. `qat aegis
> verify` and a browser page (WASM Sijill verifier + independent SHA-256
> recomputation) let a stranger check the roots, diff, policy verdict and
> commit state offline.
>
> Zero setup:
>   qat aegis demo
>
> Already in v0: Windows/Linux confinement, dry run vs commit, tamper tests,
> fail-closed commit only when confinement is enforced.
> Not yet: network/message/payment/computer-use effects, external timestamps,
> remote attestation, crash-atomic commit, a zk prover. I wrote the limits down
> in the docs and a red-team report rather than hiding them.
>
> The wider architecture is a five-rung finality ladder: observed → signed →
> recomputable → witnessed → named human decision with a remedy. I am looking
> for gateway/harness maintainers and safety/red-team reviewers who will try to
> break the primitive. The draft spec is open for review; it is not an IETF
> submission.

## X / Mastodon thread (draft)

1. An agent can write, run, send and pay. A gateway decides before; a log
   describes after. Neither proves what changed. We built QAT Aegis: a
   proof-of-effect receipt for agent actions.
2. `qat aegis run` = snapshot → OS-confined trial → real-effect diff → policy
   verdict → commit/rollback → signed ledger proof. Commit refuses to run
   unconfined.
3. The receipt is content-addressed and embedded in a signed Merkle-DAG. Tree
   manifests + receipt + Sijill proof travel together. A browser with WASM and
   WebCrypto recomputes the roots, diff and verdict offline.
4. `qat aegis demo` shows one allowed commit and one blocked rollback. No
   account, no cloud, no model in the decision path. Apache-2.0.
5. The stack around it: QAT Lens (browser), Oracle (signed human finality),
   Probe (proof-of-finding for MCP), Continuum (proof-carrying releases).
   Research: FlashProve proves inference; SCITT gives receipts transport; this
   is the missing effect layer.
6. What it does not claim: unbreakable, audited, zero-knowledge, remote
   attestation or a standard. Trust ends where recomputation ends; that is why
   we publish what we cannot prove yet.
7. Built in Aqaba. Free protocol and verifier; paid liability/SLA/oracle and
   settlement evidence later. Reviewers and design partners welcome:
   github.com/Yousofalali/qat

## LinkedIn / founder post (draft)

> A year of agent demos taught us the wrong question. We kept asking "what can
> the agent do?" The question that decides whether agents run real operations
> is "what did it actually change, and can someone who does not trust us verify
> it?"
>
> Today we are publishing QAT Aegis: an effect kernel that trials an action in
> a confined copy, observes the real effects, rules on those effects, commits
> or rolls back, and seals an offline-verifiable receipt. It is open,
> local-first, and starts with `qat aegis demo`.
>
> We are not claiming it is finished. v0 is filesystem-only, not audited, and
> deliberately narrow. The specification is a public draft for review. We are
> looking for gateways, agent harnesses, insurers and red teams who want to
> test the primitive rather than trust another badge.

## Proof points to quote (verify before publishing)

- Run `qat aegis demo`; quote the receipt ids, roots and exit code from the
  actual output.
- Run `qat aegis verify <bundle>`; quote the exact check list.
- Run the tests; quote the exact number of passed tests.
- Do not quote a benchmark, customer, revenue, partner or standard claim that
  is not in the release evidence bundle.

## Do not say

- "unbreakable", "zero-day proof", "fully secure", "audited", "certified";
- "zero-knowledge", "hardware-attested", "IETF standard";
- "replaces Busbar/ECC/Decepticon/Docker";
- "guarantees no side effects";
- "Anthropic endorsed/partnered" unless a signed agreement exists.
