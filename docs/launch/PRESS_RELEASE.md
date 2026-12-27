# DRAFT FOR APPROVAL — not distributed

**FOR RELEASE:** on approval · **CONTACT:** hello@steadywrk.app

## QAT Aegis introduces proof-of-effect receipts for AI-agent actions

**AQABA, JORDAN — QAT / STEADYWORK today published QAT Aegis, an open-source
effect kernel that runs an agent's action in a confined trial, observes what
actually changed, rules on those effects, and seals the result into a portable
proof anyone can recompute offline.**

AI-agent products usually govern what an agent is allowed to attempt and log
what a tool reported. QAT Aegis addresses the missing post-execution question:
what did the action change, under which policy and authority, and can an
independent verifier confirm it?

The first public release includes:

- **`qat aegis run`** — snapshot → OS-confined trial → real-effect diff →
  declarative policy verdict → optional commit or rollback → signed proof;
- **`qat aegis verify`** — offline verification of ledger signatures, receipt
  id, policy hash, tree roots, effect diff, effect root, signed-node bindings
  and commit state;
- **QAT Lens** — a browser verifier and time-travel proof theatre that checks
  the Sijill proof with the real WASM verifier and independently recomputes the
  SHA-256 roots, diff and policy verdict in JavaScript;
- **QAT Oracle** — an Ed25519 request/response protocol and MCP server for
  signed human escalation bound to one action, policy and evidence set;
- **QAT Probe** — a deterministic, authorized stdio-MCP proof-of-finding
  harness that confirms findings with a canary-effect oracle and signs them
  into the same evidence fabric;
- **QAT Continuum** — a proof-carrying CI and evidence-derived changelog
  prototype.

QAT Aegis is Apache-2.0, local-first and requires no account or cloud service.
The kernel currently covers filesystem effects. Network, message, payment and
computer-use adapters are on the published architecture roadmap, not in the
current claim.

> "A log tells you what an agent said it did. A gateway tells you what it was
> allowed to attempt. QAT Aegis lets a stranger recompute what actually
> changed. That is the difference between monitoring and recourse."
> — **Yousof Almalkawi, founder, STEADYWORK** *(draft quote — approve wording
> before release)*

The code, conformance vectors and a public draft specification for the
proof-of-effect receipt format are available in the QAT repository. The
specification is a personal draft for public review, not an IETF submission or
standard. No independent security audit has been completed; the release marks
those limits explicitly.

QAT is inviting gateway and harness maintainers, insurers, red teams and
frontier-lab safety teams to test the format, reproduce the proofs and report
failures. The project is neutral, local-first and has no token.

### About QAT and STEADYWORK

QAT (قَطّ) is an open Agent Flight Recorder and proof-of-effect project built
in Aqaba, Jordan. It is maintained by Yousof Almalkawi under STEADYWORK. QAT is
Apache-2.0 licensed. STEADYWORK's company registration is in progress; no
statement here should be read as a claim of incorporation, certification,
insurance or regulatory approval.

**Code:** https://github.com/Yousofalali/qat  
**Docs:** https://yousofalali.github.io/qat/  
**Founder:** https://steadywrk.app/yousof  
**Try:** `qat aegis demo`

### Notes for editors

- QAT Aegis is an effect kernel, not a general model gateway, autonomous
  pentest agent or compliance certifier.
- "Proof-of-effect" means the verifier recomputes the observed diff, policy
  verdict and commit state from a signed ledger proof. It does not prove that
  the recorder's host was uncompromised, nor that effects outside the observed
  surface did not occur.
- The browser Lens and native verifier are provided so claims can be checked
  rather than believed.
- A complete technical brief for frontier-lab reviewers is available in
  `docs/launch/ANTHROPIC_BRIEF.md`.
