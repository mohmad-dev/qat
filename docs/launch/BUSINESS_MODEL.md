# Business model — free protocol, paid liability and settlement

**Status:** internal hypothesis, not a forecast or offer. No revenue exists.

## The line

**Free forever:** the protocol, kernel, verifier, browser Lens, ledger, basic
proof export, conformance vectors, skill and plugin.

The code is not the product. The paid product is **time, authority and
recourse**: a named human who answers within an SLA, an independent witness
that makes a receipt non-equivocal, enterprise retention and controls, and
evidence an insurer or auditor can use.

## What we sell

| Offer | Who buys | Unit / trigger | Why it is defensible |
|---|---|---|---|
| **QAT Oracle SLA** | teams that need decisions on R2/R3 actions | per decision + monthly seat/retainer | named bilingual operators, risk-tiered queue, role-bound keys, escalation/appeal; Bench OS × adversarial review cell |
| **QAT Witness / anchoring** | counterparties who cannot trust each other's logs | monthly retention + per-anchor fee | independent F3 witnesses, RFC 3161/SCITT anchoring, consistency monitoring, Aqaba custody |
| **Enterprise evidence plane** | regulated enterprises, agent platforms | annual platform + deployment | policy inheritance, SSO/SCIM, retention, SIEM/SOAR, private deployment, evidence-room exports |
| **Insurance/compliance evidence** | insurers/MGAs, brokers, auditors, regulated buyers | per assessment / data feed / integration | loss data and F2/F3/F4 evidence mapped to underwriting questions; never a certification sold by QAT |
| **Settlement orchestration** | marketplaces and agent-payment workflows | per release/condition, bps only where licensed partners are involved | release-condition evidence for x402/AP2/ACP; never custody of funds or acting as an escrow agent without a licensed partner |
| **Integration/support** | gateway, harness and agent-manager vendors | fixed-scope integration + support | signed sidecars, adapters, custom effect surfaces, incident response |

## What we do not sell

- verification of the core (free forever), "unbreakable" badges, or a “QAT Verified” seal;
- a verdict on compliance or safety (the customer/auditor/insurer decides);
- tokens, staking, yield, or speculative financial products;
- custody of customer funds or legal escrow without a licensed partner;
- legal or insurance advice.

## Pricing hypotheses (test, don't worship)

These are hypotheses from the strategy memo; none has been validated:

- Oracle: a bounded per-decision fee for R1/R2 and a higher fee for R3; a
  monthly minimum/retainer for shift coverage. Do not price below the true
  cost of a competent bilingual operator with audit and backup.
- Witness/anchoring: per-anchor or retention band; the free tier can verify
  local receipts without QAT infrastructure.
- Enterprise: annual licence + deployment/support, scoped to evidence plane
  and retention — not a $150k+ fiction before a design partner has signed.
- Settlement: a small release-condition fee with a licensed partner. Never
  take custody or principal risk in the first year.
- Insurance: start with evidence-format pilots and one broker/MGA MOU; do not
  call a pilot insurance or underwrite a risk.

## Go-to-market wedge

1. **Developer/agent ecosystem first** — QAT skill/plugin/MCP and the browser
   Lens are free. Distribution through Claude Code, Codex, Cursor, DSH, ECC,
   Agent-Reach, Pane, T3 Code, reverse-api-engineer, gateways.
2. **Design partners** — 2–3 integrations that can show one real action with
   proof and one blocked action, measured under a pre-registered protocol.
3. **Oracle pilot** — run R2 approvals for one design partner; measure time to
   signed decision, override rate and audit outcomes.
4. **Witness/anchor pilot** — one cross-party workflow where each side can
   verify the other's receipt.
5. **Insurance/audit conversation** — only after there is real loss/refusal
   data and an external verifier; do not sell a certification.

## Unit economics to measure

- cost per verified receipt (compute + storage) vs free user volume;
- cost per operator decision (shift time, QA, bilingual review, backup);
- proof size and verification time at P50/P95;
- conversion from plugin/CLI install to design partner, and design partner to
  paid pilot;
- false-block rate, escaped-effect rate and incident rate on real workflows.

If the free tier's support cost grows faster than paid pilots, narrow the free
surface (verifier, kernel, local ledger) rather than degrade the proof.

## 12-month targets (falsifiable plan)

From the strategy memo, not a promise:

- Q1: 2 design partners, 1 gateway/harness integration, Oracle + Lens in the
  hands of real users; 10 signed operator decisions.
- Q2: 5 design partners, 1 insurer/broker MOU, one independent verifier
  reproduction.
- Q3–Q4: 8–12 paying customers, $150k–$300k ARR plus $75k–$150k services, 2
  independent verifiers, 1 external review scoped, 1 Aqaba custody pilot.

Kill criteria: no design-partner conversion, no insurer willingness to look at
the evidence, operator SLA uneconomic, a gateway bundles equivalent proof for
free, or an escaped effect invalidates the trust story. Re-scope rather than
add features.

## Why Aqaba / a neutral base matters commercially

A named neutral operator in a stable jurisdiction lets two parties who do not
trust each other's logs use a third party's receipt and human review. The
premium is for **non-equivocation, availability, custody and bilingual human
recourse** — not for a slogan. See [AQABA.md](AQABA.md).

## Honest position today

1 star, 0 forks at audit time (fork count changed to 1 during this session).
No revenue, no customers, no insurer partnership, no audit, no IETF
submission. The business model is a plan to test, not evidence of traction.
