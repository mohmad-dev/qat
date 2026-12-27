# QAT Strategy & Moat — The Recourse Layer for Agent Actions

**Strategy brief · 26 December 2026 · Evidence cut-off: 2026-12-26**  
**Prepared for:** the QAT flagship project (`feat/aegis-omega`)  
**Author:** strategy-scout (independent strategy research; not a QAT maintainer)  
**Scope:** trust / containment / finality, liability and insurance, human-oracle networks, Aqaba / sovereign positioning, standards, integrations, pricing, 12-month sequencing.

> **This is a strategy memo, not legal, insurance, tax or investment advice.** Regulatory and liability statements are research notes. Insurance coverage, data residency, corporate structuring and claims handling must be confirmed with qualified counsel, brokers and auditors. External facts were accessed on 2026-12-26; primary sources are linked unless explicitly labelled *secondary* or *forecast*. QAT-internal facts are from the working tree and GitHub API on the same date.

---

## At a glance

| Question | Answer |
|---|---|
| **Category QAT should own** | **Recourse-grade evidence for autonomous agent actions** — not "another AI security platform", not "another receipt format". |
| **Wedge** | The **MCP tool boundary** and, next, **effect-gated actions** for high-risk workflows where a third party must later decide who authorized what, and who pays. |
| **Moat (hard to copy)** | An **evidence-to-recourse loop**: proof-carrying containment at the edge → independent finality through a neutral witness/custodian → named human reviewers and insurers → proprietary loss/review data. Aqaba is the neutral operating base. |
| **Secret formula** | **"Reversible where possible, provable where not, insurable either way."** In structural terms: open capture + multi-format offline verification + independent finality + named human recourse, with loss data compounding across all four. |
| **Buyer sequence** | 1) MCP gateway / agent-platform OEMs for distribution; 2) GCC/Jordan financial institutions for design-partner evidence; 3) insurers/brokers/auditors for recourse and data. |
| **12-month base case** | 8–12 paying customers; **$150k–$300k ARR** plus **$75k–$150k services**; 2 independent verifier implementations; 1 independent security review; 1 external benchmark reproduction; 1 insurer/broker MOU; 10–20 human evidence reviews; 1 Aqaba custody/witness pilot. |
| **What to kill** | The $150–400k "Sovereign Agent Evidence Room" ACV pitch; the "QAT Verified" badge; the Agent Evidence Alliance as a going institution; "compliance attestation" sold by QAT; the escrow/trust-rail product as a QAT business (keep proof-gated release only as an evidence predicate run by licensed partners); and offensive "QAT Labs" tooling under the trust brand. |
| **Three strongest moves** | **1. Make containment real and default.** **2. Make QAT the offline verifier and public witness for fragmented agent evidence.** **3. Turn evidence into recourse through a QAT Witness panel and an insurer/broker partnership in one vertical.** |

---

## 0. Core thesis

**QAT should not try to win by inventing a better log, a better hash chain, or a new standards body. It should win by becoming the layer that turns an agent action into something a third party can check, a regulator can question, and an insurer can price.**

Three forces make this the right — and urgent — position:

1. **The evidence-format layer is commoditizing.** SCITT is now RFC 9943 / RFC 9942 (June 2026), at least a dozen individual drafts profile AI-agent receipts at the IETF, and Apache-2.0 evidence tooling already exists (NovaFabric, Agent Passport System). A new format is not a moat. QAT's own codebase already verifies SCITT AgentInteractionRecords, Agent Audit Trail sessions and Tracekit bundles. The strategic asset is **being the verifier and integrator**, not owning `qat-sijill/1`.
2. **Guardrails, identity and observability are crowded and consolidating.** WitnessAI raised $58M in January 2026 and shipped tool-boundary enforcement in June; Zscaler, Cisco, Datadog, SentinelOne/Prompt Security, Check Point/Lakera and Lasso all sell runtime protection with distribution QAT cannot match. QAT should **integrate with them, not fight them**.
3. **The scarce layer is recourse.** Enterprises already have dashboards, alerts and logs. What they lack is evidence that survives leaving the operator and is usable in a dispute, an audit or an insurance claim. Insurers are beginning to underwrite agentic risk (Armilla; Cowbell; AIUC-1 certification), and their underwriting questions — observability, autonomy, governance — are exactly the questions QAT's evidence can answer. The scarce assets are **independent finality, named human accountability, insurance acceptance and loss data** — not cryptography.

**Current reality check.** QAT is a six-day-old repository with one star, zero forks, two contributors, 29 workspace crates, one maintainer, no independent audit, no external reproduction, no published npm/PyPI launchers, and no public evidence of paying customers or active sponsors. Its public product is a strict **read-only** MCP gate; writes and command execution are refused even with permission. Yet the codebase is ahead of its public story: it already contains an OS confinement library (`qat-sandbox`), a local C2SP-style witness (`qat-witness`), and a multi-format evidence verifier (`qat-evidence-verify`). The strategy problem is therefore **not invention; it is focus, productization, proof and distribution.**

**The bet.** If QAT can (a) contain the action where it happens, (b) verify the evidence anywhere offline, (c) anchor the record in an independent witness or custodian, and (d) give a named human and an insurer a reason to rely on it, then QAT becomes a category-defining trust layer for the agentic economy. If it stays a broad collection of impressive crates, it remains a respected research project with a small audience.

### The three strongest moves (detail)

1. **Make containment real and default (Q1–Q2 2027).** Wire `qat-sandbox` into `qat proxy`/`qat wrap` as fail-closed confinement for the wrapped MCP server; add signed **outcome receipts** (decision + result/status + recorded/confirmed effect) so an allow decision is paired with an observable effect; ship one narrow **effect-gated trial/commit/rollback** slice for a high-value tool class; publish the tests and receipts. *Why:* QAT's current read-only gate cannot govern the consequential actions that create liability, and the sandbox code already exists unwired. *Success test:* Linux and Windows confinement receipts; 2 design partners; 1 merged gateway integration PR; outcome receipts in the v3 line.
2. **Own the offline verifier and public witness for fragmented agent evidence (Q2–Q4 2027).** Productize `qat-evidence-verify` (QAT, SCITT AIR, AAT, Tracekit; add Sijil/WIMSE/AST09), ship it as a free CLI/library and a gateway plugin, and run a public **QAT Witness** node in Aqaba (C2SP tlog-witness and/or a SCITT transparency-service partner) that anchors proof heads. Contribute mappings and test vectors to IETF/AAIF/OWASP/OpenID; retire the Agent Evidence Alliance and the "QAT Verified" badge. *Why:* formats are commoditizing; the scarce role is neutral, cross-format verification and independent finality — and QAT already has verifiers for three non-QAT formats. *Success test:* 2 independent verifier implementations; 1 external reproduction; 1 live public witness/anchor; 1 gateway integration; no unbacked conformance claims.
3. **Turn evidence into recourse (Q2–Q4 2027).** Launch **QAT Witness**: 8–12 named, bilingual reviewers contracted through a licensed forensic/audit partner for (a) high-value exception approvals routed from `review` verdicts and (b) post-incident/claims evidence reviews. Partner with a Lloyd's coverholder/MGA (e.g., Armilla or Cowbell) and AIUC/auditors for evidence/data plumbing, not underwriting. Stand up an **Aqaba Evidence Custody** pilot with ADH and a Jordan/GCC financial design partner; publish an anonymised quarterly **QAT Evidence Index** from reviews and cases. *Why:* independent finality, named human accountability, insurance acceptance and loss data are the hard-to-copy assets. *Success test:* 1–2 insurer/broker MOUs; 10–20 reviews; 1 Aqaba custody/witness pilot; 5–8 paying customers; no liability-transfer or insurance promises.

The rest of this memo supports that thesis with the 2026 evidence, a competitive map, the moat analysis, a liability/insurance/human-oracle design, an Aqaba positioning, pricing, and a dated 12-month plan.

---

## 1. Baseline: what QAT actually is on 2026-12-26

### 1.1 The public product (v2.5.0)

QAT is an Apache-2.0 **local Agent Flight Recorder**: a stdio MCP `tools/call` gate with signed, default-deny scope; a tamper-evident ledger; deterministic replay; and an offline `.qat-proof` bundle secured with Ed25519 + BLAKE3/SHA-256. It ships a Windows HUD ("THE RELIEF"), CLI, benchmark, claim register and unusually explicit limits.

| Surface | Status on 2026-12-26 | Source |
|---|---|---|
| Platform / release | Windows 11 x64 verified; Linux CLI built in CI; Linux Ring-0/eBPF **UNVERIFIED**; no formal audit; no independent reproduction | [README](../README.md), [ROADMAP](../ROADMAP.md), [paper](../docs/paper/qat-flight-recorder-2026.md) |
| Evidence | Signed chain + parent DAG; offline verify; key pinning; redaction is unsigned, commitment-based (not encryption/ZK); `qat-zk` is **not zero-knowledge** | [paper](../docs/paper/qat-flight-recorder-2026.md), [ZK_STATUS](../docs/ZK_STATUS.md) |
| Containment (public claim) | Strict default-deny gate over stdio MCP. **Read-only by design**: of 420 ordinary coding-agent calls, 58 passed; write/execute/command tools do not work behind it, "not even with a permission". Not a sandbox for arbitrary code; unmediated tools bypass it. | [README](../README.md) lines 41–50, 90–94; [SANDBOX.md](../docs/SANDBOX.md) |
| Key trust | Software Ed25519; `qat doctor` may report TPM presence but `hardware_attestation.performed=false`; pinning proves key possession, not custody; no rotation, recovery or revocation (except scope TTL/revocation) | [paper](../docs/paper/qat-flight-recorder-2026.md) §4, §6 |
| Finality | No external timestamp, transparency log, witness service, revocation list or freshness field. A key holder can truncate, rewrite and re-sign. | [paper](../docs/paper/qat-flight-recorder-2026.md) T3/T5; [THREAT_MODEL](../docs/THREAT_MODEL.md) |
| Enterprise features | No SSO, RBAC, multi-tenant fleet console, legal hold or full SIEM integration. | [ENTERPRISE.md](../docs/ENTERPRISE.md) |
| Bench / claims | QAT Bench v0: **4/12** registered tasks passed (QB-01–04, 20/20 trials), 7 `not_run`, QB-07 `BLOCKED`; 36/36 first-party verifier conformance cases; 128/128 seeded wargame attacks, 6/6 controls; **no LLM attacker, no baseline, one host**. No "first", "#1", "secure" or "best" claims allowed. | [CLAIMS.md](../docs/CLAIMS.md), [BENCHMARKS](../docs/BENCHMARKS.md), [STANDARDS](../docs/STANDARDS.md), [paper](../docs/paper/qat-flight-recorder-2026.md) |
| MCP / standards | Stdio MCP preview at protocol 2025-06-18; no 2026-07-28, A2A or AG-UI conformance; `qat wrap` leaves HTTP/SSE/WebSocket entries unchanged. | [COMMANDS](../docs/COMMANDS.md), [STANDARDS](../docs/STANDARDS.md) |

### 1.2 The codebase is ahead of the public story

The working tree contains **29 workspace crates** and capabilities that the README, roadmap and claim register do not yet surface. That is both an asset and a credibility risk.

| Asset in the tree | What it actually does | Public/claim status | Strategic use |
|---|---|---|---|
| **`qat-sandbox`** | Derives an OS policy from the same workspace + scope grant as the proxy and spawns the MCP server under it. Linux unprivileged: Landlock + seccomp; Linux privileged: BPF-LSM/cgroup; Windows: AppContainer + Job Object. `enforced` is true only when applied and verified. Explicit platform limits in [SANDBOX.md](../docs/SANDBOX.md). | Library + tests exist; **not referenced by the main CLI/proxy**, not in README/ROADMAP or claim register. README still says "not a sandbox" (true for arbitrary code; understates what exists for the wrapped server). | The flagship **containment** pillar: wire it into `qat proxy`/`qat wrap`, make it fail-closed by default, and test it on Linux and Windows. |
| **`qat-witness`** | Local C2SP-style witness: validates `add-checkpoint` requests, verifies log signature + RFC 6962 consistency proof, persists checkpoint state, returns Ed25519 type 0x04 cosignature; offline verification of cosignatures. | Local only; no public endpoint, about page, participation request or public network. [OPERATING.md](../crates/qat-witness/OPERATING.md) says none taken; Witness Network production is not open. | The **finality** primitive: run a public witness node; join testing lists; anchor proof heads. |
| **`qat-evidence-verify`** | One call detects and verifies: QAT Sijill (`qat-sijill/1`), Tracekit (`tracekit.bundle.v2`), Agent Audit Trail (`draft-sharif-agent-audit-trail-12`), and SCITT AgentInteractionRecord chains (`draft-emirdag-scitt-ai-agent-execution-01`). Reports four separate claims: who signed, whether the key was pinned, whether the log is complete, whether time was externally witnessed. | Binary exists; not in `docs/COMMANDS.md`; draft implementations are first-party and not conformance-tested. | The **multi-format verifier** wedge: "verify whatever evidence your counterparty sends, offline." |
| **`qat-scitt-air-verify` / `qat-aat-verify` / `qat-tracekit-verify`** | Standalone verifiers written from the published drafts/formats; explicit limits (e.g., no Transparency Service receipt check; no RFC 3161 verification in AAT; signer-written times unless witnessed). | Code in tree; not claimed in docs. | Interop and standards credibility; contribute test vectors, not just implementations. |
| **`qat-quorum`, `qat-flow`, `qat-escrow`, `qat-exec`, `qat-immunity`** | k-of-n attestation verification; taint lattice; local proof-gated payload release; capability-safe Wasm host; self-healing filter loop. | Shipped v2.0 line with explicit limits; `qat escrow` is a local cryptographic gate, not a bank/escrow agent/legal contract. | Foundations for **human quorum** and **release conditions**; keep scoped, do not market as financial products. |
| **`qat-ring0`, `qat-ring0-ebpf`, `qat-rsi`, `qat-mesh`, `qat-router`, `qat-hud`** | Ring-0/eBPF policy (Linux unverified; Windows advisory), Wasm tool synthesis, QUIC mTLS mesh, router, Flutter HUD. | QAT Labs Preview, outside the benchmark claim. | Keep as R&D; do not let them consume the commercial roadmap. |
| **`qat-re`, `qat-forge`, `qat-strike`** | Recon, fuzzing, crash triage, patch synthesis, "scope-gated strike control plane". | QAT Labs Preview; not part of trust-spine claim. | **Brand and procurement liability** for a trust/insurance/sovereign go-to-market. Separate brand/repo or keep research-only. |

The sandbox, witness and multi-format verifier are the three most commercially relevant assets in the repository, and none is currently in the public product story. **Productizing and proving those three is worth more than another ten crates.**

### 1.3 Traction and commercial surface (as sampled 2026-12-26)

| Signal | Value | Interpretation |
|---|---|---|
| Repository created | 2026-12-20 | Six days old; everything is early. |
| Stars / forks / watchers | 1 / 0 / 1 | No meaningful developer distribution yet. |
| Contributors | 2 (`Yousofalali` 48 commits; one other 2) | Bus factor = 1; enterprise/insurer supply-chain objection. |
| Open issues | 32 | Consistent with the contributor-magnet/seeded-issue work; not a demand measure. |
| Releases | v2.5.0 on 2026-12-25; v2.1–v2.4 on 2026-12-20 | Very high velocity; five releases in six days; also a maturity warning for buyers. |
| Workspace crates | 29 | Breadth far exceeds distribution; focus problem. |
| Public commercial evidence | "No sponsors or partners are active at v1.0.0"; "QAT Verified" page says no certificate has been issued; Agent Evidence Alliance: 1 signatory, 0 members, 0 working groups seated | Assume pre-revenue; the paid ladder is a proposal, not traction. |
| Current offer ladder | Audits from $8k; 72h sprint $8–15k; red-team $18–35k; "Sovereign Agent Evidence Room" $150–400k ACV; OEM $15–75k + $0.005–0.03/verified call; escrow $15k + 15–40 bps | Too broad, too services-heavy, and the top of the ladder is not credible for a project with 1 star and no audit. |
| Claim discipline | L0–L4 register; no superlatives; failures and blocked tasks published | A genuine differentiator with auditors and insurers. Protect it. |

### 1.4 What this means

1. **The raw material is stronger than the market position.** Sandbox + witness + multi-format verifier + scope gate + offline proof + claim discipline is a rare combination. Most open-source evidence projects emphasise capture/replay; some (e.g., Agent Passport) also claim scope enforcement. Most security vendors have enforcement but not portable, offline evidence. The combination — OS confinement tied to the same scope grant, cross-format offline verification, and a path to independent witness/recourse — is genuinely uncommon.
2. **The public story is behind the code.** The README says "gate, not a sandbox" while a confinement library sits unwired in the tree. That is defensible but under-sold. Fix the docs and the default path, not the slogan.
3. **The brand is fragmented.** The README calls the project "QAT — the open Agent Flight Recorder"; the i18n pages call it **"QAT Shield"**; the proof format is **"Sijill"**, while an IETF agent-evidence draft is **"Sijil"** (`devInwarp/sijil-ietf`); the HUD has its own name ("THE RELIEF"); "QAT Labs" covers offensive/experimental tools. A buyer cannot tell what is core, what is a product and what is a lab. Pick a brand architecture.
4. **Institutional trust is zero.** No independent audit, no external reproduction, no public witness, no SOC 2, no named maintainers, no insurance. These are not marketing details; they are the gating items for the recourse strategy.
5. **The path is narrow.** QAT cannot be a horizontal security platform in 2027. It can be the **open evidence and recourse layer** that plugs into other people's gateways, identity, guardrails, payment rails and insurance.

---

## 2. The 2026 market: demand is real, but the buyer is not who the pitch assumes

### 2.1 Demand signals — and their limits

- **Agent incidents are common and poorly traced.** Salt Labs' October 2026 survey of 380+ organisations reports **49.8%** confirmed or suspected an unintended or unauthorised agent action in the past year, while only **12.5%** could consistently trace a complete agent path ([Salt Labs, 13 Oct 2026](https://salt.security/blog/agents-are-acting-most-organizations-cannot-stop-them); vendor survey — directional, not independent). The UK AI Security Institute's October 2026 incident report is another data point that agents can take unsanctioned actions inside evaluations ([AISI](https://www.aisi.gov.uk/blog/investigating-alignment-failures-in-aisis-incident); cited in QAT's [paper](../docs/paper/qat-flight-recorder-2026.md)).
- **Agent commerce is early, not mainstream.** Forter reports roughly **1 in 10,000 orders** on its network placed by an AI agent, while noting that is 25× more agent orders per day than in the first half of 2026 ([Forter, 2026](https://www.forter.com/blog/agentic-transaction-data/)). That is a signal of direction, not a market.
- **x402 has real volume but a narrow base.** x402 reported **100M+ payments** by December 2025 ([x402 V2 launch](https://x402.org/x402-v2-launch/)). A secondary analysis estimated ~119M transactions on Base and ~35M on Solana by March 2026 and roughly **$600M annualised** volume ([Sherlock Research](https://sherlock.xyz/post/x402-explained-the-http-402-payment-protocol), October 2026; *secondary*). Compare that with card networks: meaningful for agent-native APIs, small relative to mainstream payments. Treat "agentic payments will be huge" as a forecast, not evidence.
- **Insurance is pulling, not waiting.** Armilla cites a Geneva Association survey that **90% of 600 corporate insurance buyers** signalled need for dedicated generative-AI coverage, and says Fortune 1000 buyers are writing AI insurance into procurement as a standard condition ([Armilla](https://www.armilla.ai/ai-insurance-customer-requirement); vendor-cited survey). Cowbell built a standalone AI Liability policy and says its release is scheduled for **January 2027** ([Cowbell retrospective, 18 Dec 2026](https://cowbell.insure/blog/agentic-ai-in-insurance/); [underwriting rationale, 15 Dec 2026](https://cowbell.insure/blog/agentic-ai-liability-insurance/)). AIUC-1 has begun certifying agents and audits (e.g., Q2, Zscaler) ([AIUC-1](https://standard.aiuc-1.com/standard-governance); [Q2, 5 Nov 2026](https://investors.q2.com/news/investor-news/news-details/2026/Q2-Becomes-First-Digital-Banking-Provider-with-AIUC-1-Certified-AI-Capabilities/default.aspx)).
- **Security budgets are growing, but forecasts are not proof of demand for QAT.** A widely repeated Gartner forecast puts AI security spending at roughly **$2.8B in 2026, $4.8B in 2027 and $7.7B in 2028** ([secondary summary](https://banyanhill.com/chart-of-the-week-ais-7-7-billion-blind-spot/); *forecast*). The dollars will go first to guardrails, identity and platforms with distribution. QAT must attach to a budget line, not create one.

**Implication:** the near-term buyer is not "every enterprise that wants portable proofs". It is (a) a platform/gateway that needs evidence to sell enterprise coverage, (b) a regulated financial institution that must show oversight and auditability, or (c) an insurer/broker that needs observability and governance data to underwrite or pay a claim. QAT must sell into one of those budgets.

### 2.2 The regulatory clock: the AI Act deadline is later than the pitch suggests

| Instrument | Date / status | What matters for QAT | Implication |
|---|---|---|---|
| **EU AI Act** (Regulation 2024/1689), as amended by **Regulation (EU) 2026/1744** | Digital Omnibus on AI published 24 July 2026, in force **27 July 2026**. Standalone Annex III high-risk obligations now apply from **2 December 2027**; Annex I product-embedded high-risk from **2 August 2028**; Article 50 marking for systems already on the market before 2 Aug 2026 was postponed to **2 December 2026**. | Article 12 record-keeping and Article 19/26(6) logging remain relevant when obligations apply; the Omnibus delayed the main high-risk application date and simplified parts of the Act. | **Do not sell "EU AI Act deadline" for 2027.** The urgent dates moved. Compliance-driven demand is real but later; use the time to get evidence-grade. |
| **Revised Product Liability Directive** (EU) 2024/2853 | Transposition deadline **9 December 2026**; explicitly includes software and AI systems in the definition of a product; rebuttable presumptions in specific circumstances; maximum harmonisation. | Liability can attach to software/AI products; evidence of design, authority and control matters in disputes. | Supports demand for evidence, but does not create a "compliance certificate" market for QAT. |
| **AI Liability Directive** | Withdrawn; Commission announced withdrawal in 2025 work programme; officially withdrawn **6 October 2025**. | No separate EU AI liability regime to build against. | Do not build a product on an AILD timeline. |
| **DORA** (EU 2022/2554) + Commission Delegated Regulation (EU) 2024/1774 | Applies to financial entities; logging must be protected against tampering, deletion and unauthorised access; contracts need access/inspection/audit rights. | Financial institutions need tamper-evident logs and audit access; an evidence layer fits. | **Better 2027 wedge than the AI Act**; target financial entities. |
| **MAS AI Risk Management Guidelines** (Singapore) | Final guidelines issued October 2026; MAS says it will consult further on agentic-AI guidance in 2027. | Expects records of post-deployment actions, decisions, tools used, and monitoring of agentic behaviour. | Strong Asia financial-sector signal; QAT can map evidence to MAS expectations. |
| **OSFI (Canada)** technology risk bulletin on generative and agentic AI | 2026; framed against Guidelines B-13, E-21 and B-10. | Model, agent, third-party and resilience risks; auditability and monitoring. | Another regulated-sector prompt; evidence mapping is useful, not certification. |
| **Jordan PDPL No. 24 of 2023** | In force; cross-border transfer permitted only where protection is at least equivalent to the law (with exceptions incl. consent and listed cases); controller must verify and document; recipient bears equivalent obligations. | Evidence records can contain personal data; cross-border architecture and retention matter. | Jordan is not a blanket localisation regime for private data; design for PDPL equivalence, not "data must stay in Jordan". |
| **Jordan Cyber Security Policy for Cloud Computing Services 2025** (NCSC) | Issued 22 September 2025; data classes A–D; Class-A (top secret) must use in-Kingdom private/government cloud; the Arabic text includes a data-classification clause stating that data created/generated in the Kingdom is national property regardless of provider location. | Government data residency is stricter; the "national property" language is a caution for foreign customers. | "Sovereign Aqaba" must be scoped carefully; confirm with counsel. |

**Reading the clock.** For a solo project, the most valuable 2027 demand is **financial-sector operational resilience and insurance underwriting**, not the EU AI Act's delayed high-risk obligations. The AI Act remains a useful tailwind for 2028 and for evidence design (logging, traceability, human oversight), but it is not a 2027 sales urgency. Do not promise compliance; sell evidence that helps the customer's auditor, insurer and counsel do their job.

---

## 3. Competitive map: who owns what, and where QAT can actually win

### 3.1 Standards are consolidating around a few poles

| Pole | What is now true (primary sources) | What it means for QAT |
|---|---|---|
| **IETF SCITT** | **RFC 9943** (architecture, June 2026) and **RFC 9942** (COSE Receipts, June 2026) are published; SCRAPI reference APIs are at draft-11 (June 2026). SCITT gives a transparency-service architecture: Issuer → Transparency Service → Relying Party with signed statements and receipts. | SCITT is the likely umbrella for institutional evidence. QAT should implement/ingest SCITT artifacts and anchor into a transparency service; it should not compete with SCITT as a format. |
| **IETF agent-execution profiles** | **`draft-emirdag-scitt-ai-agent-execution-01`** (Veridic, Oct 2026): AgentInteractionRecord (AIR) as COSE_Sign1, independent Evidence Custodian, hash chain, admission policy, redaction receipts, compliance mappings. **`draft-thaha-scitt-agent-execution-evidence-04`** (Dec 2026): agent registration/credential/assurance statements, configuration integrity, per-call execution receipts, admission receipts, linked evidence chains, offline verification and Bundle requirements. Related drafts cover permits, authorization evidence, action capsules, receipts, governance audit records, refusal events and audit architecture. | The receipt space is crowded and moving fast. Several drafts already promise offline verification. QAT's differentiator cannot be "offline verification" alone; it must be **enforcement + outcome evidence + verification across formats + recourse**. There is a naming collision: QAT's "Sijill" vs the "Sijil" draft. |
| **IETF WIMSE** | **`draft-ietf-wimse-aims-00`** (September 2026) defines an AI Identity Management System: agent identity, authorization, credentials; it requires tamper-evident audit logs with minimum fields but leaves the format open. **`draft-thaha-wimse-agent-evidence-binding-00`** maps AIMS to the SCITT agent profile. | Identity/authorization is being standardized elsewhere. QAT should consume identity/authorization claims (OAuth/WIMSE/AuthZEN) and bind them to evidence, not build an IAM. |
| **OpenID Foundation** | **Agent Auth (AAuth) Working Group** launched **24 November 2026**; scope includes agent identity, person identity, authorization, supervisor/consent, delegation, discovery, lifecycle/revocation, conformance. | AAuth will own "who an agent is and who it acts for". QAT should align scope-token semantics and evidence fields with AAuth/WIMSE; do not create a parallel identity story. |
| **FIDO Alliance** | April 2026: Agentic Authentication Technical Working Group and agent-initiated-commerce work, drawing on **Google AP2** and **Mastercard Verifiable Intent**; Google donated AP2 to FIDO (AP2 v0.2). | Payment authorization evidence will have a FIDO/AP2 lineage. QAT should interoperate with mandates/receipts, not duplicate them. |
| **W3C** | **Agent Identity Registry Protocol Community Group** launched April 2026 for verifiable AI-agent identity infrastructure. | Another identity/registry pole; QAT's role is evidence about actions, not registry ownership. |
| **Linux Foundation / AAIF** | Agentic AI Foundation (AAIF) hosts **10 projects** in its first year, including **MCP, A2A, agentgateway, AGENTS.md, goose, Agent Skills, Open Responses, OpenEnv, OpenSandbox** (press, 22 Oct 2026). agentgateway reports 100M container image pulls in 2026. | AAIF is where agent plumbing and distribution live. QAT should integrate with agentgateway/OpenSandbox and contribute evidence patterns; it should not create a competing foundation. |
| **OWASP** | OWASP Top 10 for Agentic Applications 2026 (9 Dec 2025); OWASP Agentic Skills Top 10 v1.0 (Aug 2026), including **AST09 Execution Receipts** guidance (bilateral admission + outcome receipts, `attempt_id`, policy version binding). | OWASP is the practitioner reach and vocabulary. QAT should publish mappings and test vectors, and align its receipts to bilateral/outcome guidance. |
| **x402 / AP2 / ACP / UCP** | x402 is now an LF project (V2, Dec 2025); AP2 v0.2 donated to FIDO; ACP is a Stripe/OpenAI/Meta checkout specification; Mastercard's Verifiable Intent aligns with AP2/UCP. | Payment evidence is standardizing around mandates, receipts and lifecycle hooks. QAT should be a release-condition verifier, not a rail. |

**Conclusion:** QAT cannot "capture" a standard by writing one. It can become the **reference implementation and independent verifier** for the standards that matter, and the **integration point** between them. The Agent Evidence Alliance (one signatory, zero members) is not standards capture; it is a premature institution. Fold its useful artifacts (conformance vectors, ProofBench, claim policy) into IETF/AAIF/OWASP work or a small design-partner interop group.

### 3.2 Competitive map by category

| Category | Representative players (2026) | What they own | What they do not give you | QAT's move |
|---|---|---|---|---|
| **Runtime AI security / guardrails** | **WitnessAI** ($58M Jan 2026; Agentic Control, June 2026; agent/MCP discovery, approved-tool policy, audit records naming user/agent/tool/rule, SOC 2); **Zscaler** (AI security innovations, 9 Dec 2026); **Cisco AI Defense**; **Palo Alto Prisma AIRS**; **Datadog AI Guard** ($0.80 per 1M input tokens scanned, $1.20 on-demand); **SentinelOne Prompt Security** (Bedrock AgentCore integration, Dec 2026); **Check Point Lakera** (acquisition announced Sept 2025); **Lasso** ($30M Series A, Sept 2026; 500%+ revenue growth) | Network/runtime discovery, blocking, DLP, prompt-injection detection, dashboards, enterprise sales, SOC 2, large distribution | Portable, offline-verifiable, third-party-checkable evidence of authority/action; evidence that survives leaving the vendor; independent finality/recourse | **Partner/integrate.** Export signed evidence to their consoles/SIEM; be the evidence root beneath their telemetry. Do not compete on detection breadth. |
| **Agent identity / authorization** | Microsoft Entra Agent ID, Okta, Auth0, Token Security, Oasis, Astrix, Aembit, Keycard, Defakto; standards: OpenID AAuth, IETF WIMSE, FIDO, W3C agent identity CG | Who the agent is, on whose behalf, what it may do; lifecycle, revocation, SSO | Proof of what was actually done at a mediated boundary and whether the effect matched the authority; offline verification; recourse | **Consume identity claims.** Integrate with AAuth/WIMSE/Okta/Entra; QAT's scope token should map to their authorization decisions. |
| **MCP gateways / agent plumbing** | **Docker MCP Gateway/Toolkit**; **agentgateway** (AAIF; 100M image pulls); OpenSandbox (AAIF); emerging gateway vendors | Distribution, routing, containerized MCP servers, profiles, credentials, sandbox execution | Independent evidence of decisions/effects; offline verification; human/insurance recourse; neutral witness | **OEM/embed.** Ship QAT as an evidence/policy plugin for agentgateway and Docker MCP; this is the fastest distribution path. |
| **Evidence / receipt networks and formats** | **Mysten Labs + Google Cloud VAA** (evidence layer; detailed data in customer-managed Google Cloud Storage, proofs on Sui/Walrus; dispute replay across companies); **Veridic** (Evidence Envelope Specification, SCITT AIR; independent Evidence Custodian model); **Sijil** (`draft-thaha`, v04 Dec 2026; offline bundle, admission receipts, assurance); **NovaFabric** (Apache-2.0, v0.124, one maintainer, no company/funding/revenue; capsules, replay modes, in-toto DSSE evidence bundles, RFC 3161, Merkle log, Sigstore); **Agent Passport System** (Apache-2.0; authority + permit/deny receipts; npm/PyPI; commercial gateway; IETF draft-pidlisnyi-aps; OWASP AST09 contribution); **QAT** | Format, evidence capture, some verification/custody; different trust models | Most lack **enforcement + cross-format offline verification + human/insurance recourse + neutral operating base**; some lack production maturity or independence | **Differentiate and interoperate.** QAT should verify their formats, not pretend they don't exist. Compete on the recourse loop, not the schema. |
| **Observability / tracing** | Datadog, LangSmith, Langfuse, Arize, Braintrust, AgentOps | Traces, evaluation, dashboards, debugging | Tamper-evidence, portable proofs, authority binding, offline verification | **Export to them.** OpenTelemetry-style export; QAT is the evidence root, not the analytics product. |
| **Payments / commerce / escrow** | AP2 (FIDO), x402 (LF), ACP (Stripe/OpenAI/Meta), UCP; Mastercard Verifiable Intent; TessPay (PoTE-gated escrow, arXiv 2602.00213); Agentic Settlement Protocol (refundable delayed fulfilment, arXiv 2609.02208); Proctor (x402 human gate); Kleros/UMA (dispute oracles) | Rails, mandates, checkout, conditional settlement, dispute resolution | Independent evidence of authority and effect at the agent/tool boundary; cross-rail verification; human review with professional accountability | **Be the release-condition oracle**, not the rail or custodian. Integrate via x402 lifecycle hooks/AP2/ACP; no funds, no legal escrow. |
| **Insurance / assurance** | Armilla (Lloyd's coverholder; affirmative AI liability; up to $25M aggregate, Jan 2026; Vanguard AI with Chaucer, Feb 2026); Cowbell (standalone AI Liability, release scheduled Jan 2027; underwriting factors: observability, autonomy, governance); AIUC-1 (agent certification; Q2/Zscaler certified; Schellman audit; independent evaluator pilot Q3 2026); audit firms | Risk transfer, underwriting, certification/audit brands, claims handling, distribution to risk buyers | Structured, verifiable, portable observability and governance evidence; loss data at agent-action granularity; independent human review | **Supply and partner.** Be the evidence and review layer insurers/brokers can plug in; do not become an insurer or a certification body. |
| **Sandboxes / isolation** | OpenSandbox (AAIF; Alibaba), Docker, microVM/container providers, E2B-type services, kernel security projects | Hard isolation, execution environments | Evidence/authority/receipts tied to the scope grant; cross-environment verification; recourse | **Partner for hard isolation**; position `qat-sandbox` as the lightweight confinement tied to the same scope for MCP servers, and evidence glue. |
| **Open-source "do it yourself"** | in-toto/SLSA, Sigstore/Rekor, SCITT libraries, OpenTelemetry, OPA/Cedar, NovaFabric, Agent Passport, QAT | Primitives and community patterns | Integration, operational trust, institutional acceptance, loss data | **The real competitor is DIY assembly.** Beat it on time-to-evidence, verification UX and institutional usefulness — not on primitive novelty. |

### 3.3 Head-to-head realities

- **WitnessAI** is the closest thing to a "tool-boundary control plane" with enterprise distribution: $58M, 500% ARR growth, SOC 2 Type 1/2, single-tenant architecture, and an Agentic Control product that discovers MCP servers, scores them against OWASP/CVE risk, enforces allow/block across providers, and writes an audit record naming user/agent/tool/rule ([funding](https://witness.ai/resources/witnessai-raises-58-million-for-global-expansion-and-announces-new-ways-to-secure-ai-agents/); [Agentic Control](https://witness.ai/blog/introducing-witnessai-agentic-control-one-control-plane-for-every-agent-tool-and-mcp-server/)). QAT cannot out-sell or out-breadth WitnessAI. QAT's openings: **local/offline operation, open source, third-party-verifiable proof, portable evidence that outlives the vendor relationship, neutral jurisdiction and recourse.** Those are real, but they are a niche until QAT proves them.
- **Sure and Lasso are different animals; do not misclassify them.** **Sure** sells consumer agentic identity protection — protection for the person behind the agent — not an enterprise evidence platform ([Sure](https://www.sureapp.com/ai/agentic-identity-protection)). **Lasso** is an independent runtime AI-security vendor ($30M Series A, Sept 2026; discovery, AI risk management, inspection), not an evidence layer ([Entrée](https://entreecap.com/resource/news/lasso-security-raises-30m-and-launches-leap)). Both confirm that agent identity/action risk has reached mainstream buyers; neither is a direct substitute for QAT's portable-proof/recourse position.
- **Zscaler, Cisco, Datadog, SentinelOne and Lasso** are platform/consolidation plays. They own the budget and the console. The right move is to be the thing their customers can export and check without them: an evidence root their controls can call. That is also a plausible acquisition/partnership path.
- **Mysten VAA** is the strongest "networked evidence layer" narrative: Google Cloud collaboration, customer-managed storage, proofs anchored to Sui/Walrus, dispute replay across companies ([Mysten](https://www.mystenlabs.com/blog/mysten-labs-announces-verifiable-agent-arbiter-in-collaboration-with-google-cloud); [coverage](https://www.digitaltoday.co.kr/en/view/111655/mysten-labs-google-cloud-develop-vaa-to-verify-ai-agent-actions)). It is not offline-first and not local capture. QAT can be the **local capture + offline verification** complement that anchors into VAA/SCITT-style custody.
- **Veridic / Sijil** are the closest standards-native competitors: SCITT profiles, evidence custody, offline bundles, assurance. They are further ahead than QAT on standards engagement. QAT's response should be **interop**: verify their formats, map to their fields, publish cross-verification results. If QAT tries to out-standard them, it loses.
- **NovaFabric** proves the open-source evidence tooling market can exist without a company: Apache-2.0, v0.124, no company/funding/revenue, one maintainer, 32 extras, replay modes, DSSE evidence bundles, RFC 3161 timestamps, Merkle log and Sigstore options ([FAQ](https://novafabric.ai/docs/faq/)). It is a serious substitute for QAT's replay/evidence story. QAT's distinction must be **enforcement + scope-bound decisions + multi-format verification + recourse**, not "we have replay too". QAT should consider interop (in-toto/DSSE import/export) rather than competing on replay features.
- **Agent Passport System** has npm/PyPI packages, a commercial gateway, an IETF draft and an OWASP AST09 contribution ([media page](https://agent-passport.org/media.html)). It is a credible open-core authority/receipts competitor. QAT's scope-and-ledger design is comparable; the difference again is containment, cross-format verification and recourse. Watch its commercial gateway pricing and insurer partnerships.
- **Payments/escrow** is becoming a well-funded technical frontier (TessPay, ASP, Proctor, Kleros/UMA). QAT's `qat escrow` is a local proof-gated release primitive, explicitly not a bank/custodian/legal escrow. Entering payments as an escrow provider would be regulatory and capital suicide for a solo project. The defensible role is the **evidence predicate** for release flows run by licensed parties.

**Competitive bottom line:** QAT cannot win as a horizontal platform or as a format owner. It can win as the **open, neutral, verifiable evidence-and-recourse layer** that plugs into gateways, guardrails, identity, payments and insurance. That is a smaller category with a harder-to-copy institutional moat.

---

## 4. Payments, escrow and "release": sell the condition, not the custody

### 4.1 What is actually being built

- **x402** embeds payment in HTTP 402. V2 (December 2025) adds multi-chain and legacy-rail facilitators, dynamic `payTo`, reusable sessions, and **lifecycle hooks** before/after sending a payment and before/after settlement verification ([x402 V2](https://x402.org/x402-v2-launch/)). Those hooks are the natural place to require a verified QAT receipt before release.
- **AP2** (Agent Payments Protocol) models agent payments through signed mandates; v0.2 was donated to the FIDO Alliance, where standardization continues in the Agentic Authentication and Payments working groups ([AP2 docs](https://ap2-protocol.org/); [Google/FIDO](https://blog.google/products-and-platforms/platforms/google-pay/agent-payments-protocol-fido-alliance/); [FIDO, 28 Apr 2026](https://fidoalliance.org/fido-alliance-to-develop-standards-for-trusted-ai-agent-interactions/)).
- **ACP** (Agentic Commerce Protocol), created by Stripe, OpenAI and Meta, defines a checkout contract and secure payment-credential relay between agents, buyers and sellers; it is **not a payment rail** ([ACP docs](https://www.agenticcommerce.dev/docs); [Stripe docs](https://docs.stripe.com/agentic-commerce/protocols/acp)).
- **Mastercard Verifiable Intent** (with Google) is an open, standards-based trust layer for agentic commerce aligned with AP2 and UCP, intended to leave a tamper-evident record of what was authorized ([Mastercard, Dec 2026](https://www.mastercard.com/news/ap/zh-cn/%e8%a7%82%e7%82%b9%e6%b4%9e%e5%af%9f/zh-cn/2026/%e5%8d%81%e4%ba%8c%e6%9c%88/%e5%bd%93-ai-%e5%bc%80%e5%a7%8b%e4%bb%a3%e4%bd%a0%e8%b4%ad%e7%89%a9%ef%bc%8c%e4%bf%a1%e4%bb%bb%e6%88%90%e4%b8%ba%e4%ba%a7%e5%93%81%e6%9c%ac%e8%ba%ab/); translated).
- **Escrow research** is converging on proof-gated release. TessPay locks funds while an agent executes and releases only when cryptographic evidence satisfies verification predicates, with modular rail adapters ([TessPay, arXiv 2602.00213](https://browse-export.arxiv.org/abs/2602.00213)). The Agentic Settlement Protocol explores refundable delayed-fulfilment over authorize-and-capture escrow ([arXiv 2609.02208](https://browse-export.arxiv.org/abs/2609.02208)). "Receipt" (ETHOnline 2026) demonstrated a conditional x402 facilitator. Proctor demonstrated an x402-native human-approval gate.

### 4.2 What QAT should and should not do

**Do not:**
- Hold funds, act as escrow agent/custodian, or become a money-transmission business.
- Call `qat escrow` a "trust rail", "bank", "custodian" or "legal escrow". It is a local cryptographic release gate.
- Sell "15–40 bps on proof-gated release" as a standalone business. That pricing assumes a share of payment economics QAT does not control and invites regulatory scrutiny.

**Do:**
- Define QAT as a **release-condition evidence oracle**: an independent party (or the serving party) checks a QAT proof (and/or a SCITT bundle) before a payment/fulfilment step proceeds. QAT never touches funds.
- Integrate with **x402 V2 lifecycle hooks** (before/after settlement verification), **AP2 mandates/receipts**, and **ACP order checkouts**; partner with a licensed facilitator/custodian for any conditional settlement.
- Price the evidence function modestly: **3–10 bps** on released value for high-value B2B transactions, or **$0.10–$0.50 per release**, shared with the facilitator, with a floor/platform fee. This is a feature revenue line, not the company.
- Target **agentic fulfilment** first (digital goods/services, B2B order releases, refundable holds, milestone payments) where evidence of completion is clearer than in consumer card checkout and the buyer/seller both need proof.
- Require **outcome receipts**. A decision to allow a call is not proof that the promised effect happened. QAT records decisions at the mediated boundary; end-to-end outcome and confirmed-effect binding is not shipped (the paper notes PCTC is a tested prototype, not an end-to-end property, and there is no confirmed-effect binding). For payment release, QAT must add a signed outcome/result digest and explicit recorded/confirmed effect fields — while continuing to say it attests the record, not reality.

**Why this matters strategically:** The payments frontier will generate demand for evidence, but the winners will own rails/mandates/custody. QAT should sell the **condition** that makes release safe and auditable, at a price that fits inside facilitator economics. This is a **Q4 2027/2028** revenue line, after outcome receipts and containment are real — not a 2027 wedge.

---

## 5. Liability, insurance and human-oracle networks

### 5.1 Liability: what receipts can and cannot do

Without giving legal conclusions, the realistic position is:

- **The operator/principal generally remains the party that must answer for an agent's acts**, subject to contract, statute, insurance and the facts. QAT evidence can help show what authority was granted, what decision was made at a mediated boundary, what was observed and whether the record was altered; it cannot establish that the agent acted lawfully, safely or within the principal's true intent. QAT's own [paper](../docs/paper/qat-flight-recorder-2026.md) states this more rigorously (T1–T5): a valid proof attests the recorded trace and nothing more; completeness, key custody, time and policy correctness are external.
- **Self-signed, operator-held evidence is weak in a dispute** because the operator can rewrite history. Independent custody/witnessing, key custody (HSM/TPM), outcome receipts, and a named reviewer substantially improve usefulness — but do not make a record a legal instrument. Courts and insurers will still ask: who held the key, what was the chain of custody, what was not recorded, and who can testify?
- **A "receipt" is not liability transfer.** Do not market "QAT transfers liability", "QAT makes you compliant", or "QAT-certified means safe". QAT's current governance forbids superlatives and unbacked compliance claims; keep that discipline when selling to risk buyers.

### 5.2 What the insurance market is actually doing

- **Armilla** is a Lloyd's coverholder. It launched the first affirmative AI liability policy in April 2025, backed by Lloyd's underwriters including Chaucer and Convex; raised limits to **$25M aggregate per company in January 2026**; launched **Vanguard AI** with Chaucer in February 2026, pairing cyber/tech E&O with standalone AI liability under predefined allocation rules. It markets against the three questions buyers ask: does the policy affirmatively cover AI claims (model errors, hallucinations, autonomous-agent failures, non-breach privacy events)? Does tech E&O's contractual-liability exclusion leave customer indemnities uninsured? Does the policy define how "caused by AI" is decided? ([Armilla](https://www.armilla.ai/ai-insurance-customer-requirement)).
- **Cowbell** has built a standalone **AI Liability** policy; its December 2026 retrospective says release is scheduled for **January 2027**. It frames AI liability as distinct from cyber because the loss can occur without a breach (an authorized agent acting within permissions but outside business constraints). Its underwriting factors are **observability, autonomy and governance** ([Cowbell](https://cowbell.insure/blog/agentic-ai-liability-insurance/); [retrospective](https://cowbell.insure/blog/agentic-ai-in-insurance/)).
- **AIUC-1** is an independent security/safety/reliability certification for AI agents: adversarial technical testing plus third-party audit of controls (data isolation, interaction logging, compliance controls). Q2 became the first digital-banking provider with AIUC-1-certified AI capabilities (5 Nov 2026); Zscaler's ZAgent was certified with Schellman as auditor. Evaluations are currently conducted only by AIUC, with a Q3 2026 pilot for independent technical evaluators; pricing depends on agent complexity, capabilities/blast radius, and technical set-up, with the AIUC fee separate from the auditor fee ([AIUC governance](https://standard.aiuc-1.com/standard-governance); [Q2](https://investors.q2.com/news/investor-news/news-details/2026/Q2-Becomes-First-Digital-Banking-Provider-with-AIUC-1-Certified-AI-Capabilities/default.aspx); [Zscaler](https://www.aiuc-1.com/research/zscaler-achieves-aiuc-1-certification); [pricing](https://standard.aiuc-1.com/auditors/introduce-and-scope/scope-and-price)).
- **The wider insurance market is still exclusion-heavy.** DLA Piper's December 2026 review describes insurers adding AI-specific exclusions or limited endorsements while some specialty insurers and startups offer affirmative policies; it urges governance and careful coverage review ([DLA Piper, 16 Dec 2026](https://www.dlapiper.com/en/insights/publications/2026/12/ai-governance-and-emerging-insurance); direct fetch blocked; content from the search index). AI-specific insurance is young, capacity is limited, and underwriting is hungry for data.

### 5.3 The "paid liability" model: what QAT should sell, and what it must not

**Do not become an insurer or an underwriting agent.** That requires capital, licensing, actuarial data, claims infrastructure and regulatory permission; it also creates adverse selection and moral hazard. QAT has none of those and should not claim any.

**QAT's realistic recourse products, in order:**

1. **Evidence for underwriting (2027).** Package QAT evidence into an "observability / autonomy / governance" dossier that maps to the questions Cowbell and Armilla ask: can the organisation audit, trace and reconstruct every agent decision? What can the agent do independently, and where are mandatory human checkpoints? Who sets and enforces guardrails, and who can intervene? QAT can supply signed evidence of scope decisions, blocked calls, approvals, outcomes and replay. This is a **software/data partnership**, not insurance.
2. **Evidence review for disputes and claims (2027).** A named human panel (below) reviews a `.qat-proof`/SCITT bundle, reconstructs the event, tests integrity, notes gaps, and issues a signed "Evidence Review Report" for an insurer, auditor or counterparty. Price per case; partner with a licensed forensic/audit firm for employment, professional indemnity and independence.
3. **Attestation of evidence controls (2028, partner-led).** QAT can supply the technical testing and evidence for an independent auditor's report (SOC 2-style or AIUC-style). QAT should not issue a "QAT certificate" itself; that would be self-certification and a conflict of interest.
4. **A narrow verification warranty (2028+).** Potentially: a capped warranty that the QAT verifier correctly verifies a proof within a defined scope, backed by QAT's own E&O insurance and an independent audit. If a covered tamper is shown to be missed, QAT covers defined direct costs up to a cap. This is a product warranty, not insurance, and not a guarantee that the agent behaved. Do not offer it until there is an independent security audit, a mature bug-bounty/disclosure process, a claims protocol, legal review and insurer sign-off.

**What "free core + paid liability" should mean in practice:** the core recorder, verifier and format are free and Apache-2.0. The paid layer is **custody, review, recourse and data** — the things that require a neutral institution, human accountability and insurance relationships. The code is the distribution engine; the institutional loop is the business.

**Conditions before any warranty/liability-like offer:** independent audit of the verifier; reproducible builds and SBOM; clear scope and exclusions; insurance; claims escalation; public post-mortems; strong evidence that the key-custody and timestamp assumptions hold; counsel sign-off. Until then, sell **evidence and review**, never "liability coverage".

### 5.4 Procurement readiness: what a bank, insurer or auditor will ask

| Requirement | QAT on 2026-12-26 | 12-month action |
|---|---|---|
| Independent security review / pen test | None | Commission Q2 2027; publish summary and fixes |
| SOC 2 / ISO 27001 | None | Start with hosted Evidence Office scope; readiness Q3 2027, report 2028; partner with ISO-certified Aqaba data centre for hosting |
| SBOM / provenance / SLSA / in-toto | CycloneDX SBOM exists; no certified SLSA/in-toto/Rekor | Add in-toto/DSSE export, signed releases, build provenance; publish verification path |
| Independent reproduction | None | Fund at least one external reproduction of QAT Bench and verifier conformance; publish raw results |
| Named maintainers / bus factor | One maintainer, two contributors | Recruit 2–3 maintainers/area owners; document succession and security contacts |
| DPA / PDPL / data residency | Open docs describe local-first; no DPA product | Counsel-reviewed DPA; PDPL mapping; optional Aqaba residency; retention/erasure policy |
| Insurance (E&O, cyber, PI) | Unknown/none public | Q1–Q2 2027: E&O/cyber for QAT; PI for panel partner; certificates available under NDA |
| Uptime/SLA for hosted services | None | Evidence Office/Custody pilot SLA; status page; incident response plan |
| Vulnerability disclosure | `SECURITY.md` exists | Keep; add security.txt, disclosure SLA, bug bounty if funded |
| Support / named contact | Founder | Hire partnerships/support; named technical contact for design partners |
| Exit / portability | Strong: offline proof, open verifier | Make exit a selling point: evidence verifies without QAT; export formats documented |

**The good news:** QAT's local-first, offline-verifiable architecture avoids many vendor-lock-in objections and can pass some procurement concerns *better* than a cloud platform. **The bad news:** the institutional requirements (audit, insurance, maintainers, SOC 2) are exactly where a solo project is weakest. Prioritise the smallest set that unlocks design partners: independent audit, insurance, DPA, maintainer bench. Do not chase SOC 2 before there is a hosted product to certify.

### 5.5 Human-oracle networks: the real "human-in-the-loop" opportunity

**What exists in 2026:**
- **Proctor** (ETHOnline 2026) is an x402-native human-oversight gate: an agent that reaches a consequential action stops on HTTP 402, pays a small fee, and a live, independent human witness approves or refuses before a deadline. The witness proves liveness with World ID, decisions are attested to a Hedera Consensus Service topic with no admin key, and the system fails closed on timeout. The gate ships as an MCP server; agents pay per interrupt and per second of human review ([Proctor](https://ethglobal.com/showcase/proctor-f8bk7)). It is a hackathon project, but the pattern is real.
- **Kleros** now lets an agent open a dispute, check the case, quote a live fee, see the juror ballot and submit evidence; the user's wallet signs ([Kleros, Nov 2026](https://blog.kleros.io/kleros-development-update-november-2026/)).
- **UMA's Optimistic Oracle** has experimented with an LLM "truth bot" and optimistic-oracle workflows ([UMA blog](https://blog.uma.xyz/)).
- **Research** is exploring hybrid AI/human oracle routing: a multi-agent oracle study reports that auto-resolving only unanimous, high-confidence questions can achieve high accuracy on the auto-resolved subset while flagging disagreement for human review ([arXiv 2605.30802](https://browse-export.arxiv.org/abs/2605.30802)). A December 2026 study of LLM escrow judges in a simulated agent marketplace notes that human reviewers will not scale when both sides are agents ([Zenodo 25110781](https://zenodo.org/records/25110781)).
- **Insurers already use humans** as underwriters and claims adjusters; Cowbell's underwriting factors and Armilla's coverage questions are human judgement applied to evidence. AIUC uses human auditors/evaluators. AIUC's Q3 2026 pilot opens technical evaluation to independent entities.

**What the evidence says about human oracles:**
- Real-time human approval is **slow and expensive**; per-interrupt/per-second pricing can work for high-value actions but not for every tool call.
- Humans are vulnerable to **rubber-stamping**, automation bias, fatigue and capture; a nominal "human in the loop" can worsen liability if it is not competent, independent and given time.
- Legal effect is uncertain: an approval by a paid witness does not automatically shift liability; it depends on contract, authority, insurance and the facts.
- Human judgement is most defensible where **volume is low, stakes are high, and the question is reviewable**: post-incident reconstruction, claims triage, exception approval above a threshold, and underwriting/attestation — not routine tool-call approval.

**QAT design: "QAT Witness" — a small, named, accountable panel, not a crowd:**
- **Composition:** 8–12 named reviewers with security, audit/forensic accounting, payments/financial-controls and AI-risk backgrounds; Arabic and English; contracted through (or alongside) a licensed forensic/audit firm to handle employment, conflicts and professional indemnity.
- **Functions:** (a) review QAT evidence after an incident or dispute; (b) approve/deny high-value exceptions routed from QAT's `review` verdict or a policy threshold; (c) support insurer claims/underwriting with evidence review; (d) optionally provide periodic "evidence-room" attestations.
- **Protocol:** bind every attestation to the proof hash, decision hash, policy version and nonce; require liveness/identity verification; use two-person review for high-stakes findings; publish methodology, conflicts and (where possible) error rates; rotate reviewers; no contingent fees on outcomes; fail closed on timeouts; record dissent.
- **Pricing:** per case/retainer (e.g., $1.5k–$5k per review; $15k–$30k annual panel retainer; separate fees for insurer panels). Do not tokenize the panel or sell "juror" tokens.
- **Role in the moat:** this is the human accountability layer that turns a receipt into **recourse**. It is hard to copy because trust, vetting, bilingual coverage, insurer acceptance and case data compound. It is also operationally heavy; keep it narrow and partner-led.

**Skeptical test:** If QAT Witness cannot show that insurers/auditors actually use its reports within 6–9 months, stop scaling it and keep only a partner-led evidence-review service. Do not build a marketplace of anonymous human "oracles".

---

## 6. Aqaba and the "sovereign" question

### 6.1 What is actually true

- **Jordan–EU Strategic and Comprehensive Partnership / Jordan–EU Investment Conference 2026.** The EU mobilised a **€3 billion** support package; digital infrastructure is a priority. The EU says cooperation includes plans to connect Jordan with **three European submarine cable systems** and support secure data infrastructure in Aqaba. A flagship is the expansion of **Aqaba Digital Hub**, supported by a **€12 million EBRD loan and a €3 million EU guarantee** ([EEAS](https://www.eeas.europa.eu/node/468423_ar); [EU NEAR](https://north-africa-middle-east-gulf.ec.europa.eu/news/ebrd-and-eu-back-jordans-aqaba-digital-hub-2026-11-19_en)).
- **Aqaba Digital Hub (ADH)** is described as Jordan's largest **Tier III carrier-neutral data centre**, with connectivity and data-centre infrastructure. In 2026 the EBRD (with EU support) provided a **JOD 10 million loan** for expansion under an EU-funded EFSD+ guarantee aligned with Global Gateway; the EU Commissioner for the Mediterranean said the EU shares Jordan's ambition to become a **digital gateway between Europe, the Gulf and India**. ADH joined the EBRD Blue Ribbon Programme; an Aqaba Digital Academy is being supported for ICT/cybersecurity skills, with a focus on women and youth ([EU NEAR](https://north-africa-middle-east-gulf.ec.europa.eu/news/ebrd-and-eu-back-jordans-aqaba-digital-hub-2026-11-19_en)). Note the EBRD/EEAS pages describe the financing as €12M while the EU NEAR article says JOD 10M; confirm the exact figures with the parties if used in materials.
- **ASEZA incentives.** In March 2026 ASEZA announced a new investment/regulatory package, including a full exemption from the initial registration fee (JD 1,000) for first-time enterprises and a reduction in the economic-activity registration fee from JD 500 to JD 300, with further sector-specific incentives ([Petra, 9 Mar 2026](https://petra.gov.jo/wp-content/x/index.php/en/news/aseza-launches-incentives-to-stimulate-investment-development-in-aqaba)). These are useful for a small service entity, not a moat.
- **Jordan AI strategy.** Jordan's National AI Strategy and 2023–2027 implementation plan includes 68 projects and 12 priority sectors; officials describe translating the strategy into sector action tracks ([Petra, 22 Sep 2026](https://petra.gov.jo/index.php/en/news/jordan-targets-ai-expansion-across-12-sectors-as-demand-for-new-skills-grows); [MODEE plan PDF](https://modee.gov.jo/EBV4.0/Root_Storage/EN/AI/3_AI_Strategy_2023-2027_Brochure_UNIDO_(Revised_Version)-2_.pdf)).
- **PDPL.** Jordan's Personal Data Protection Law No. 24 of 2023 permits cross-border transfer where the recipient's protection is not lower than the law, with exceptions and safeguards (consent, judicial cooperation, medical, banking, etc.); the controller must verify the recipient's protection and document it ([official English translation](https://www.modee.gov.jo/EBV4.0/Root_Storage/EN/1/PDP_Law_-_English_Version-_officail_translation.pdf)). This is a **protection-equivalence** regime, not a blanket ban on leaving Jordan.
- **Cloud policy.** Jordan's 2025 Cyber Security Policy for Cloud Computing Services (NCSC) classifies data A–D; Class-A (top secret) requires private/government cloud infrastructure inside Jordan, closed and single-tenant; lower classes have lighter rules; the Arabic data-classification section includes the statement that data created/generated in the Kingdom is national property regardless of provider location ([NCSC policy PDF](https://ncsc.jo/ebv4.0/root_storage/ar/eb_list_page/cs_policy_for_cloud_computing_services_2025.pdf); Arabic; translation ours; scope and legal effect require counsel). The earlier 2020 cloud policy allowed lower-classification data to be stored/processed inside or outside Jordan ([MODEE](https://www.modee.gov.jo/EBV4.0/Root_Storage/AR/6W2020/JordanCloudPolicy2020_(1).pdf)).

### 6.2 What Aqaba is — and is not — a moat for

**It is:**
- An **authentic, differentiated origin**: a founder building agent evidence in Aqaba, with Arabic/English reach, is credible in MENA and distinctive globally.
- A **plausible neutral operating base** for evidence custody, public witnessing and human review for customers who do not want their agent evidence held by a US, Chinese or EU platform, and who value proximity to Gulf and European markets.
- A **talent and cost base** for bilingual reviewers, security engineers and Arabic-first documentation, supported by the Aqaba Digital Academy and Jordan's universities.
- A **relationship channel**: EU/EBRD/Global Gateway programmes, Jordanian banks, telecoms, ministries, universities and the ASEZA ecosystem. The EU–Jordan digital agenda explicitly mentions cybersecurity and data-protection knowledge transfer.
- A **funding/credibility signal** if paired with real operating substance (an entity, a data-centre partner, counsel, insurance), not just a page.

**It is not:**
- A legal **data-localisation guarantee** for all data: PDPL allows cross-border transfer with safeguards; the 2025 cloud policy is stricter for government/high-classification data. "Data stays in Jordan" is a product option, not a universal legal fact.
- A **compliance certificate**: Jordanian law does not make QAT compliant with EU AI Act, DORA or anything else.
- A **substitute for institutional trust**: an insurer in London or a bank in Riyadh will ask about audits, key custody, business continuity, data protection and liability — not just the flag on the logo.
- A **large market by itself**: Jordan's economy is small and public-sector procurement is slow; for revenue, Aqaba is a base and a bridge, not the whole TAM.
- Free of **geopolitical and operational risk**: regional instability, dependency on aid/investment, talent retention, and a data-protection regime still maturing.

**Positioning recommendation:** use **"From Aqaba, with proof"** as the authentic origin, and **"neutral evidence custody and human review in Aqaba"** as the operating proposition. Drop "sovereign" as a blanket adjective. Say precisely what is true: "Jordanian entity; optional in-Kingdom custody; offline verification; no mandatory US/EU/China cloud dependency; data-protection and residency terms agreed case by case." Avoid the 2025 policy's "national property" framing in foreign-facing marketing until counsel confirms scope; do not imply government endorsement, and never use ministry/university logos without written permission.

### 6.3 A concrete Aqaba play (pilot, not a monument)

1. **Entity and counsel (Q1 2027):** decide whether STEADYWORK, a new Jordanian LLC, or a partnership with ADH holds the custody/witness entity; local counsel on PDPL, cloud policy and contracts; ASEZA registration/incentives if the entity is in Aqaba.
2. **"Aqaba Evidence Custody" pilot (Q3 2027):** with Aqaba Digital Hub as colocation/connectivity partner and a Jordanian bank or GCC financial design partner. Scope: store proof heads/anchored receipts and review reports in Jordan; keep raw evidence local/encrypted where the customer prefers; offer optional in-Kingdom residency; publish data-flow diagram and PDPL mapping. Revenue: $25k–$60k for 1–2 design partners, not $150k+.
3. **Public QAT Witness node (Q3–Q4 2027):** run the C2SP tlog-witness endpoint in Aqaba (or via ADH) with HSM-backed keys, published about page and contacts; join the Witness Network testing list when eligible; verify checkpoints for QAT and partner logs ([qat-witness OPERATING.md](../crates/qat-witness/OPERATING.md) lists what public operation requires). This is a low-cost, high-credibility finality asset.
4. **"Aqaba Agent Evidence Roundtable" (Q2/Q4 2027):** invitation-only working session with 10–15 risk, audit, insurance and security leaders from Jordan/GCC, plus EU/EBRD contacts; publish a short public note (no endorsements, no logos). Use it to learn what evidence buyers actually use, and to seed the Witness Panel and insurer partnerships.
5. **Arabic-first evidence products:** Arabic dossiers, Arabic reviewer panel, Arabic training materials with a Jordanian university. This is a real differentiator; make it a product requirement, not a translation afterthought.

**Kill criteria for the Aqaba play:** if after 6 months there is no paid pilot, no insurer/bank letter of intent, and no custody partner, keep Aqaba as brand/origin only and stop spending on standalone sovereign positioning.

---

## 7. The moat: what is genuinely defensible, and the secret formula

### 7.1 Define the four layers precisely

| Layer | What it means | QAT on 2026-12-26 | Target (12–24 months) |
|---|---|---|---|
| **Trust** | Who signed, can a third party verify, and why should they believe the signer? | **T0:** operator-held software Ed25519; self-asserted time; embedded key unless pinned; no hardware attestation. | **T2:** multi-format offline verifier; key pinning; hardware-backed keys; independent timestamp; public witness/transparency anchor; independent audit. |
| **Containment** | What can the agent/environment actually do, and what stops an effect? | **C0/C1 code:** read-only stdio gate enforced; `qat-sandbox` OS confinement exists but is not wired/default; writes/execute refused by policy; Linux eBPF unverified; unmediated tools bypass. | **C2/C3:** default OS confinement for wrapped MCP servers; scoped write/execute with approval + outcome receipts; effect-gated trial/commit/rollback for a narrow, high-value boundary; hard isolation via partner. |
| **Finality** | Can the operator deny, rewrite or truncate the record; is the action time/position fixed? | **F0:** self-signed snapshot; local witness code only; no public witness, no transparency/custody, no non-equivocation; key holder can re-sign history. | **F1/F2:** public QAT Witness; checkpoints anchored in an independent transparency service/custodian (SCITT TS, VAA, ADH, partner log); RFC 3161 timestamps; revocation/freshness; public verification. |
| **Recourse** | Can a human/insurer/auditor use the record to decide responsibility or payment? | **R0:** none; no panel, no insurer acceptance, no claims data; `qat escrow` is a local primitive. | **R1/R2:** QAT Witness review reports; insurer/broker evidence plumbing; claims/loss data; contract templates; later narrow verification warranty. |

**The gap is the strategy.** QAT today is a strong evidence primitive with weak institutional trust and almost no recourse. Closing F/C/R is the work of the next 12–24 months. Trying to sell the end state before building it is what the current $150–400k "evidence room" and "compliance attestation" copy does; that kills credibility with the exact buyers QAT needs.

### 7.2 The flywheel (the "secret formula")

```
 scoped capture at the boundary
        │
        ▼
 offline-verifiable receipt  ──►  independent witness / custody  ──►  finality
        │                                   │
        ▼                                   ▼
 multi-format verification  ──►  named human review  ──►  insurer / auditor / counterparty reliance
        ▲                                   │
        │                                   ▼
        └────  anonymised loss & review data  ◄──  claims, disputes, underwriting
                        │
                        ▼
          better risk scoring, faster approvals, lower premiums, more capture
```

**Why this is hard to copy:**
1. **Institutional acceptance is slow and sticky.** Getting an insurer, auditor or bank to accept QAT evidence requires audits, references, legal review and time. A competitor can copy the code; it cannot copy the acceptance quickly.
2. **The human network is operational, not code.** Vetted bilingual reviewers, conflict checks, liveness, professional indemnity, insurer relationships and case experience are people-and-process assets.
3. **Loss data compounds.** Anonymised agent-incident and review data at action granularity is scarce; it improves underwriting, routing, benchmarks and product design. Competitors without deployed evidence cannot generate it.
4. **Neutrality + Aqaba is a position, not a feature.** A US cloud/security vendor cannot easily become the "neutral, non-US/EU/China custody and review base" for MENA and EU buyers; a local competitor cannot easily match the standards interop and claim discipline.
5. **Switching costs in evidence retention.** Once a customer's audits, claims or regulatory evidence reference QAT receipts and an evidence room, migration is painful — provided QAT's portability promise is honoured (verification without QAT) and the customer trusts the institution.
6. **Verifier network effects.** If QAT verifies QAT, SCITT AIR, AAT, Tracekit and more, and publishes conformance vectors, counterparties can send "whatever evidence they have" and get a QAT verdict. That is a small but real standard-like position.

**What is not a moat:**
- Ed25519/BLAKE3/hash chains, `.qat-proof` schema, "offline verification" alone, Apache-2.0 code, the HUD, the "first" claim, a "sovereign" label, a badge, a zero-member alliance, compliance mappings, consulting hours, or offensive tools. NovaFabric proves an open-source evidence tool can exist with no company; Agent Passport proves open-core receipts can ship quickly; WitnessAI proves enterprise tool-boundary control can be funded. QAT's edge must be **the institutional loop**, not any single primitive.

### 7.3 Secret formula (one box)

> **Proof-carrying containment + independent finality + named human recourse, with loss data compounding.**
>
> **"Reversible where possible, provable where not, insurable either way."**

This formula tells QAT what to build (containment + receipts), what to anchor (witness/custody), what to sell (review/insurance-grade evidence), and what to refuse (being the insurer, the escrow agent, the certifier, or the standards owner).

### 7.4 Honest moat scorecard (1–5; subjective, as of 2026-12-26)

| Dimension | QAT | Strongest comparator | Comment |
|---|---|---|---|
| Evidence/replay tooling | 3 | NovaFabric 4; Agent Passport 4 | QAT has enforcement/scope; competitors are more mature on replay/otel/packaging and community. |
| Containment | 3 | OpenSandbox/Docker 4 | QAT's sandbox is promising but unwired; gate is read-only; hard isolation must be partnered. |
| Multi-format offline verification | 4 | Veridic/Sijil 3–4 | Real differentiator if productized and tested; currently invisible. |
| Finality / public witness / custody | 1 | Mysten VAA 4 | Local witness only; no public service; QAT can close quickly with a public witness + partner anchor. |
| Human accountability / review | 1 | AIUC/auditors 3–4 | None today; QAT Witness is a credible 2027 build. |
| Insurance acceptance / loss data | 0 | Armilla/Cowbell/AIUC 3–4 | No insurer relationships or claims data; this is the biggest gap and the biggest upside. |
| Aqaba neutrality / Arabic | 5 | few peers | Authentic, but not yet an operating asset. |
| Claim discipline / trust brand | 5 | most vendors 2–3 | Rare asset; protect it; the brand/claims lag and offensive Labs are threats to it. |
| Distribution / developer adoption | 1 | agentgateway/Docker 5; NovaFabric 3 | 1 star, no published launchers; gateway integration is the fastest fix. |

The pattern: QAT is **strong where it is invisible and weak where the money is**. The plan must move the invisible strengths into the public product and attach them to distribution and institutions.

---

## 8. Product, offer and pricing architecture

### 8.1 Product surfaces (one project, four surfaces)

| Surface | What it is | Free/paid | Why it exists |
|---|---|---|---|
| **QAT Record** | The core recorder: scope gate, ledger, `.qat-proof`, replay, wrap, evidence-room export, local witness. | **Free, Apache-2.0** | Distribution, credibility, developer love; never paywall verification or the format. |
| **QAT Shield** | Containment: default OS confinement for wrapped MCP servers (`qat-sandbox`), approvals/quorum, effect-gated trial/commit/rollback for a narrow tool class. | Core library free; **enterprise features/ops paid** | The "containment" pillar; makes QAT relevant to consequential actions, not just read-only lookups. |
| **QAT Verify** | Multi-format offline verifier and conformance suite (QAT, SCITT AIR, AAT, Tracekit; add Sijil/WIMSE/AST09); public witness node; anchoring. | Verifier **free**; **witness/custody/anchoring** paid | The "trust/finality" pillar; distribution through being the tool that checks everyone's evidence. |
| **QAT Witness** | Named human review panel + evidence-review reports + insurer/auditor data plumbing + Aqaba custody. | **Paid** (per case/retainer/pilot) | The "recourse" pillar; the hard-to-copy institutional layer. |
| **QAT Labs** | Offensive/experimental: recon, fuzzing, RSI, HUD, mesh, etc. | Free/open research | Keep separate brand/repo; not part of trust/enterprise sales. |

**Brand fix:** stop using "QAT Shield" as the name of the whole project. The i18n pages currently define "QAT Shield" as the public name of QAT ([i18n index](../docs/i18n/INDEX.md)); that conflicts with "QAT — Agent Flight Recorder." Use **QAT** for the project/category, **QAT Shield** for containment, **QAT Verify** for verification, **QAT Witness** for recourse. Rename the proof format from "Sijill" to **"QAT Proof"** (or "QAT Receipt") in English to avoid collision with the IETF "Sijil" draft; keep Arabic "سجل" as a translation if desired. Check trademarks and domain names.

### 8.2 Critique of the current offer ladder

The [enterprise page](../docs/enterprise.html) lists six tracks with bands from $8k to $150–400k ACV plus a $5k/yr badge, $0.005–0.03/call OEM pricing, and 15–40 bps on proof-gated release. Problems:

1. **Too many buyers and problems.** Agent vendors, enterprises, banks, ministries, marketplaces, MCP gateways, universities and public-interest entities cannot all be served by one solo maintainer in year one. The offer ladder is a menu, not a strategy.
2. **The top is not credible yet.** A $150–400k "Sovereign Agent Evidence Room" requires SOC 2/ISO, audit, insurance, named team, references and a track record QAT does not have. It also invites procurement to compare QAT with Big Four/audit firms and AIUC-certified platforms.
3. **The badge and attestation are premature.** "QAT Verified" has issued zero certificates; "Sovereign Compliance Attestation" risks being read as legal/compliance certification. Drop both. QAT should supply evidence and technical review; independent auditors/certifiers issue attestations.
4. **Escrow economics and perimeter.** 15–40 bps and "escrow trust rail" invite regulatory and partner conflict. Be a release-condition evidence provider, not a custodian.
5. **Services-heavy.** A $8–35k audit/sprint business can pay bills, but it competes with the founder's only scarce asset (product time) and does not compound. Cap it.
6. **Pricing anchors are missing.** "From $" is not a price. Design partners need a clear starter offer; after two references, publish list prices.

### 8.3 Recommended offer architecture

| Offer | Buyer | Price (proposed, USD) | What is included | Conditions |
|---|---|---|---|---|
| **Open core** | Developers, students, evaluators | Free | QAT Record, QAT Verify (CLI/library), sandbox library, local witness, spec, conformance vectors | Apache-2.0; no paywall on verification |
| **QAT Evidence Audit (entry)** | Agent vendors, MCP server vendors, platform teams | **$5k–$12k** fixed scope | 1–2 agents/MCP surfaces; threat model; evidence run; offline-verified proof; dossier; findings; 2-week handover | Time-boxed; 2 per month max; not a compliance opinion |
| **72h MCP Hardening Sprint** | Teams about to expose/adopt MCP tools | **$8k–$15k** | Threat model, staging proxy pilot, wargame baseline, proof, dossier, prioritized backlog | Keep as lead-gen; do not custom-build |
| **QAT Evidence Office (subscription)** | Teams operating many agents/servers | **Team $6k–$15k/yr** (up to 25 agents); **Enterprise $25k–$60k/yr** (up to 250 agents, SSO, retention, evidence review hours) | Fleet/evidence console, policy packs, retention/legal hold, SSO/RBAC, witness/anchoring, support, updates | Requires SSO/fleet/audit/insurance readiness; sell after design partners |
| **QAT Evidence Custody / Aqaba pilot** | Jordan/GCC regulated institutions, EU/MENA teams needing neutral custody | **$25k–$60k/yr** for 1–2 design partners | In-Kingdom custody option, anchoring, PDPL mapping, named reviewer hours, quarterly evidence review | Pilot only in 2027; not $150k+; local counsel/partner |
| **QAT Witness** | Insurers/brokers, law firms, audit firms, enterprises in dispute | **$1.5k–$5k per review**; **$15k–$30k annual panel retainer**; insurer panel separately | Named reviewers; signed Evidence Review Report; liveness/conflict controls; optional testimony support | Partner with licensed forensic/audit firm; PI insurance; no outcome-contingent fees |
| **OEM / embedded** | MCP gateways, agent platforms, SIEM/observability vendors | **$25k+/yr** platform fee + **$0.002–$0.01 per verified call** (or revenue share) | Embed QAT capture/verification; evidence exports; support; joint roadmap | Best distribution channel; target agentgateway/Docker MCP; no open-core feature gates |
| **Proof-gated release** | Payment facilitators, agentic commerce platforms, B2B marketplaces | **3–10 bps** on released value or **$0.10–$0.50 per release**; shared with facilitator | Release-condition check; evidence exports; outcome receipts | QAT never holds funds; licensed custodian/facilitator; Q4 2027+ |
| **Verification warranty (later)** | Buyers of QAT Verify in regulated contexts | Priced like insurance/product warranty; 2028+ | Capped direct-loss warranty for verifier misses within scope | Only after independent audit, E&O insurance, claims process, legal sign-off; not insurance |

**Price logic:**
- **Charge for the scarce things**: independent custody/finality, named human review, insurer/auditor-grade evidence, fleet operations and integrations. Do **not** charge per seat for dashboards or for the format.
- **Anchor to the cost of the alternative**: a disputed agent action or a delayed audit can cost far more than $5k–$50k; an insurer's underwriting/claims process values structured evidence; a gateway OEM values enterprise deals it cannot close without evidence. Price against those, not against a log tool.
- **Comparable signals**: WitnessAI's AWS Marketplace listing shows Agentic Visibility at **$60k for 12 months / 2,500 agents** (~$24/agent/year) and per-unit usage ([third-party listing summary](https://aicompliancevendors.com/nist-ai-rmf/telecommunications); *secondary*). Datadog AI Guard lists **$0.80 per 1M input tokens scanned/month** ($1.20 on-demand) ([Datadog pricing](https://www.datadoghq.com/pricing/)). AIUC-1 pricing is scope/complexity-based plus a separate auditor fee. QAT should not try to undercut WitnessAI per agent; it should sell a different good (portable evidence + recourse).
- **Publish clear prices** for the entry audit and subscriptions after two design-partner references. "From $" without a range signals immaturity.

### 8.4 12-month revenue scenarios (Jan–Dec 2027)

| Scenario | Paying customers | ARR exiting 2027 | Services/data | Key assumptions |
|---|---|---|---|---|
| **Bear** | 2–3 | $40k–$75k | $30k–$50k | No OEM; two design partners; payments delayed; founder-led services; Aqaba pilot slips |
| **Base** | 8–12 | $150k–$300k | $75k–$150k | One gateway/OEM integration; 2 paid design partners; 1 insurer/broker MOU; 1 Aqaba custody pilot; 10–20 reviews |
| **Bull** | 20–30 | $500k–$750k | $150k–$250k | OEM deal with volume; insurer product uses QAT evidence; two verticals; strong design-partner references |

These are planning ranges, not forecasts. They assume a small team and a funded plan (below). **Do not build the 2027 budget on $150–400k ACV deals.**

---

## 9. Integrations, standards and partnerships: what to build, what to join, what to ignore

### 9.1 Integration priority matrix

| Integration | Effort | Distribution | Strategic fit | Timing | Decision |
|---|---|---|---|---|---|
| **agentgateway** (AAIF) | Medium | Very high (100M image pulls; open source; AAIF) | High: evidence/policy plugin for agent/tool traffic; AAIF home of MCP/A2A | Q1–Q2 2027 | **Build.** Ship a plugin/sidecar that emits QAT evidence and can enforce scope; publish integration guide. |
| **Docker MCP Gateway/Toolkit** | Medium–high | Very high with developers | High: containerized MCP servers; gateway is the choke point | Q2–Q3 2027 | **Build/partner.** Explore a gateway extension or sidecar; even a verified image + compose profile is useful. |
| **OpenSandbox** (AAIF) | Medium | Medium | High: containment partner; QAT evidence for sandbox runs | Q3 2027 | **Partner.** Don't compete on isolation; provide evidence/attestation for sandboxed runs. |
| **OpenTelemetry / SIEM / observability** | Low | High | Medium: evidence root for existing telemetry | Q1–Q2 2027 | **Build export.** OTel-style export, signed receipt links; integrate with Datadog/Splunk/Sentinel consoles via export, not competition. |
| **Identity: OpenID AAuth / WIMSE / Okta / Entra** | Low–medium | High | Medium: consume identity and authorization claims; bind them to evidence | Q1–Q2 2027 | **Align/consume.** Map QAT scope tokens/agent IDs to AAuth/WIMSE; no parallel IAM. |
| **SCITT transparency services / Mysten VAA / Veridic** | Medium | Medium | High: finality/custody; standards alignment; avoid competing | Q2–Q4 2027 | **Interop.** Export SCITT statements; anchor QAT heads; verify their formats; publish mapping. |
| **Payment rails: x402 lifecycle hooks, AP2, ACP** | High | Medium | High but regulated; later | Q4 2027–2028 | **PoC only** after outcome receipts + licensed partner; don't lead with it. |
| **Insurers/brokers: Armilla, Cowbell, AIUC-1, audit firms** | Medium | Medium | Very high: recourse, data, credibility | Q2–Q4 2027 | **Partner.** Evidence/data plumbing and review panel; no underwriting. |
| **Aqaba Digital Hub / EBRD / EU programmes** | Medium | Low–medium | High for neutrality/sovereignty | Q2–Q4 2027 | **Pilot.** Custody/witness node, roundtable, grant/loan applications via partners. |
| **QAT Labs (offensive tools)** | — | — | Negative brand fit for trust buyers | — | **Separate.** Keep out of QAT Trust/enterprise materials; consider separate repo/brand. |

### 9.2 Standards strategy: implementation leadership, not ownership

1. **Make QAT Verify the most useful offline verifier for the formats that exist.** It already covers QAT Sijill, SCITT AIR (emirdag-01), AAT (sharif-12), Tracekit v2. Add **Sijil (thaha)**, **WIMSE AIMS evidence binding**, **AST09 execution-receipt shape**, **SCITT COSE receipts** when the profile is ready. Publish test vectors and results. This is QAT's best standards play; it is concrete, useful and non-territorial.
2. **Contribute to the IETF work where QAT has real implementation experience**: offline bundle verification, admission/outcome receipt semantics, policy-version binding, key custody and freshness. Prefer co-authoring/commenting on existing drafts (thaha, emirdag, WIMSE) over submitting a competing QAT protocol. If QAT submits a draft, make it a narrow **"offline verification and evidence bundle"** profile with a co-author from another organization — not "the QAT protocol".
3. **Join AAIF's integration layer rather than creating a new alliance.** Build a gateway/sandbox integration; publish an "agent evidence" pattern for MCP/A2A; participate in MCP/A2A tooling. The AEA's conformance/benchmark artifacts can be contributed here or to OWASP; do not maintain a parallel institution with zero members.
4. **Use OWASP for reach and vocabulary.** Publish mappings to OWASP Top 10 for Agentic Applications 2026 and Agentic Skills Top 10 AST09 (bilateral admission + outcome receipts, `attempt_id`, policy-version binding). OWASP is not a certification; it is a distribution channel for practitioners.
5. **Align with OpenID AAuth / WIMSE / FIDO for identity and payments.** Do not invent agent identity or payment mandates. Bind QAT evidence to their identifiers and receipts; expose QAT verification to their ecosystems.
6. **Fix the name collision.** "Sijill" vs "Sijil" in the same evidence space is a discoverability and trademark risk. Rename the English format/receipt brand to "QAT Proof"/"QAT Receipt"; keep the Arabic term as a translation if desired; check trademark/domain availability before spending on the brand.
7. **Conformance, not claims.** QAT's 36/36 first-party conformance and 128/128 seeded wargame are useful but not third-party validation. Publish cross-verification results against other implementations; invite adversarial vectors; never call it "conformant" or "audited" without an external receipt.

### 9.3 Partnership strategy: who to partner with, and why

| Partner type | Specific targets (2026 evidence) | What QAT gives | What QAT gets | Risk |
|---|---|---|---|---|
| **MCP gateway / agent plumbing** | agentgateway (AAIF), Docker MCP Gateway/Toolkit, OpenSandbox | Evidence plugin, policy gate, sandbox integration, verification | Distribution, credibility, feedback at scale | Gateway bundles evidence itself; keep plugin open and best-in-class |
| **Insurer / broker / MGA** | Armilla (Lloyd's coverholder), Cowbell (AI Liability, Jan 2027), specialist brokers; AIUC-1 as certification partner | Observability/autonomy/governance evidence; review reports; loss-data feedback | Acceptance, distribution, data, revenue share/service fees | Insurer conservatism; QAT has no claims history; start with evidence plumbing/claims review |
| **Audit / forensic / certification** | Licensed audit/forensic firm (for panel employment/PI), AIUC-1, SOC 2 auditors | Technical evidence and review tooling | Independent attestation credibility; procurement coverage | Conflict of interest if QAT both certifies and sells; keep roles separate |
| **Standards / foundations** | IETF SCITT/WIMSE, AAIF, OWASP, OpenID AAuth, FIDO, W3C agent identity CG | Implementation, test vectors, field experience | Legitimacy, co-authoring, distribution | Slow; don't depend on it for revenue |
| **Cloud / sovereign infrastructure** | Aqaba Digital Hub, EBRD/EU programmes, Jordanian/GCC banks | Custody/witness operations, Arabic-first evidence, neutral base | Credibility, pilots, funding/loans, talent | Geopolitical/operational risk; small local market; "national property" policy scope |
| **Open-source evidence projects** | NovaFabric, Agent Passport, Veridic, Sijil, Tracekit | Interop/mapping, cross-verification, shared vectors | Reach, reduced fragmentation, combined credibility | Competitive overlap; avoid merging roadmaps prematurely; license compatibility review |
| **Observability / security platforms** | Datadog, SentinelOne, Zscaler, Cisco, WitnessAI | Evidence export/evidence root | Channel/partnership; avoid fighting for budget | They may build or acquire; be ready to partner or be acquired |

**Acquisition/exit considerations:** QAT's sandbox + verifier + witness + Aqaba position could be attractive to an observability/security platform, an insurer/broker, or a sovereign infrastructure/defence-adjacent buyer. Keep the open-source core clean, IP/provenance documented, and the brand/brand-license separable. Do not optimize for acquisition in year one; optimize for the institutional loop that makes QAT valuable to any partner.

---

## 10. The 12-month plan (January–December 2027)

### 10.1 Operating principles

1. **One category, one wedge, one vertical, one partner at a time.** Default: MCP-tool-boundary containment + evidence, with GCC/Jordan financial institutions as the vertical design partners and agentgateway/Docker MCP as the distribution channel.
2. **Ship only what can be claimed.** Every customer-facing capability gets tests, a raw receipt, a claim-register entry and docs. No "audit-ready", "compliant", "insurance-grade" or "secure" without a defined, narrow claim.
3. **Productize the hidden assets first.** Wire `qat-sandbox`, productize `qat-evidence-verify`, and run `qat-witness` publicly before building new crates.
4. **Human/insurance layer only where it compounds.** Start with 1–2 insurer/broker relationships and a small named panel; do not build a marketplace or generalize.
5. **Protect the brand.** Separate QAT Labs; fix the name; stop the badge/alliance/ACV overreach.
6. **Cash discipline.** Services pay for product; grants/pre-seed fund the institutional build; do not assume enterprise ACVs.

### 10.2 North Star and metrics

**North Star:** the number of **third-party-verified, independently anchored receipts that a counterparty (insurer/auditor/customer) actually used in a decision.** Not stars, not downloads, not proofs generated.

| Metric | 2026 baseline | 2027 target (base) | Why |
|---|---|---|---|
| Independent verifier implementations (Python/TS/Go) | 0 | 2 | Trust in the format; non-Rust users |
| External benchmark reproduction | 0 | 1 | Claim credibility |
| Independent security review | 0 | 1 | Procurement/insurer gate |
| Public witness/custody anchor live | 0 | 1 (QAT Witness node or SCITT TS/VAA partner) | Finality |
| Gateway integrations merged | 0 | 2 (agentgateway; Docker MCP or OpenSandbox) | Distribution |
| Design partners | 0 | 5–8 | Product-market fit |
| Paying customers | 0 | 8–12 | Revenue |
| ARR + services | ~0 public evidence | $150k–$300k + $75k–$150k | Sustainability |
| Insurer/broker MOU | 0 | 1–2 | Recourse layer |
| Human evidence reviews | 0 | 10–20 | QAT Witness validation |
| Aqaba custody/witness pilot | 0 | 1 | Sovereign/neutral positioning |
| External contributors/maintainers | 2 contributors, 1 maintainer | ≥10 contributors, 2–3 maintainers | Bus factor/community |
| Claims register integrity | Good | Zero unbacked claims; corrections logged | Trust brand |

**Guardrail metrics:** no public superlative/compliance claim without a receipt; no security regression in QAT Verify/proxy; median/max verification latency; false-allow/false-deny in wargame; support response time; claim correction rate.

### 10.3 Quarterly plan

#### Q1 2027 (Jan–Mar) — "Productize and focus"

**Theme:** stop spreading; make the hidden assets real; pick the design partners.

- **Product/engineering**
  - Freeze feature work on HUD, QAT Labs, new crates. Publish a one-page "QAT 2027: four surfaces" architecture.
  - Wire `qat-sandbox` into `qat proxy` / `qat wrap` behind a fail-closed flag; add Linux and Windows confinement tests; update docs/claims so the public product says "the wrapped MCP server is confined to the scope grant (with platform limits)" — and continues to say "not a sandbox for arbitrary code." Run on a real Linux host; publish receipts.
  - Ship **outcome receipts**: record tool result digest/status and explicit recorded/confirmed effect fields for allowed calls; distinguish "decision" from "observed result"; update threat model. This is required for insurer/audit/recourse use.
  - Productize **QAT Verify** as a standalone CLI + library: `qat-evidence-verify` covering QAT, SCITT AIR, AAT, Tracekit; add `verify` examples; publish test vectors; add npm/PyPI launchers for the core CLI (`qat-proxy`, `qat` or at least verified downloads).
  - Open the **QAT Witness** endpoint in test mode; write the about page/key ceremony plan; run a public testnet witness; prepare HSM/key custody options.
- **Standards**
  - Publish a mapping to OWASP AST09 / Agentic Top 10 2026; contribute test vectors; comment on SCITT/WIMSE drafts; start an AAIF/agentgateway integration issue/PR.
  - Decide: no new "Agent Evidence Alliance" institution; publish a short note that QAT is contributing artifacts to existing venues; archive/park the AEA page as "draft, not operating."
- **GTM/recourse**
  - Kill/suspend the six-track ladder; publish three offers: Evidence Audit ($5–12k), Evidence Office (pre-order/design partner), QAT Witness (pilot). Remove "QAT Verified", "Sovereign Compliance Attestation", "$150–400k evidence room" and "escrow trust rail" from primary sales copy.
  - Recruit 5–8 design partners (2 GCC/Jordan banks/financial ops; 2 agent/MCP vendors; 1 gateway; 1 insurer/broker; 1 audit/forensic firm). Offer paid pilots (or heavily discounted design-partner terms with reference rights).
  - Commission RFP for independent security review; engage counsel for entity/DPA/insurance; obtain E&O/cyber quotes.
- **Hiring/finance**
  - Founder + one senior Rust/security engineer (sandbox/witness/verifier); one part-time standards/partnerships lead; fractional counsel.
  - Budget: ~$120k–$180k Q1; secure at least one paid pilot or LOI to validate.
- **Gate (Mar 31):** 2 signed design partners; 1 gateway integration PR; `qat-sandbox` wired/tested; independent verifier in a second language; outcome-receipt design/tests. If no design partners or gateway PR, narrow to the gateway plugin only and drop the broad vertical plan.

#### Q2 2027 (Apr–Jun) — "Prove containment and recourse in one vertical"

**Theme:** one vertical, real evidence, first audit.

- **Product**
  - QAT Shield v1: OS confinement + scoped write/execute with explicit approvals/quorum; **effect-gated trial/commit/rollback** slice for one high-value tool class (e.g., filesystem writes or a specific payment/ledger API), built only if the sandbox/replay research shows a safe, narrow path. Label trial/rollback precisely; no "sandbox for arbitrary code."
  - QAT Verify 1.0: multi-format CLI/library, conformance vectors, signed releases, OTel export. Add Sijil/WIMSE/AST09 formats if feasible.
  - QAT Witness local + hosted pilot: C2SP checkpoint cosigning; if feasible, anchor proof heads in a partner transparency service (SCITT TS / VAA / partner log). Publish inclusion/anchor verification instructions.
  - Evidence Office alpha (if funded): SSO (OIDC), RBAC, retention/legal hold, audit export, hosted or self-hosted.
- **Standards**
  - Submit/co-author a narrow IETF individual draft or profile on offline verification/evidence bundles with a partner author (only if it adds value; otherwise contribute to existing drafts). Publish SCITT AIR/AAT/Tracekit cross-verification results.
  - AAIF/agentgateway integration in review/merged; Docker MCP integration prototype.
- **GTM/recourse**
  - 2 paid pilots in the chosen vertical (one GCC/Jordan financial institution; one agent/payment platform) + 1 insurer/broker MOU for evidence review/claims data.
  - QAT Witness pilot: 4–6 named reviewers via a licensed forensic/audit partner; complete 3–5 evidence reviews; publish methodology and (anonymized) lessons. **No outcome-contingent fees; no "liability transfer" claims.**
  - Price list published; design-partner references documented; no logo use without written permission.
  - Aqaba: entity/counsel; ADH pilot scope; PDPL/data-flow mapping; apply for EU/EBRD-linked programmes if eligible (via partner, not as a grant-dependent plan).
- **Assurance**
  - Independent security review/pen test complete; publish summary and remediation. Commission external reproduction of QAT Bench and verifier conformance.
  - E&O/cyber insurance bound; DPA and security addendum ready.
- **Gate (Jun 30):** 2 paid pilots; 1 insurer/broker MOU; independent audit published; QAT Witness pilot active; Aqaba pilot scoped. If no insurer/broker MOU, stop building the human/insurance layer broadly; keep a partner-led evidence-review service only.

#### Q3 2027 (Jul–Sep) — "Launch the recourse layer"

**Theme:** launch QAT Witness, QAT Verify 1.0, and the Evidence Custody pilot; make the moat visible.

- **Product**
  - **QAT Verify 1.0** public launch: free offline verifier (QAT, SCITT AIR, AAT, Tracekit, Sijil/WIMSE if ready); conformance vectors; browser verifier; cross-verification report. This is the top-of-funnel.
  - **QAT Witness** public launch: 8–12 named reviewers (bilingual), published scope/methodology/conflicts, liveness/identity, two-person review, signed reports, SLAs. First 10–20 reviews across disputes/claims/underwriting.
  - **QAT Evidence Office / Aqaba Evidence Custody pilot**: 1–2 design partners; in-Kingdom custody option; anchoring/public witness; retention; SSO/RBAC; quarterly evidence review. Publish PDPL mapping and data-flow diagram.
  - Outcome receipts and effect-gated slice moved from pilot to documented product for the selected tool class (if proven).
- **Standards/community**
  - Publish SCITT/OWASP/AIMS mappings and test vectors; AAIF/agentgateway plugin merged/released; OWASP contribution; IETF draft/co-author progress.
  - Recruit 2–3 maintainers/area owners; publish governance succession and security contacts; fix brand (QAT/QAT Shield/QAT Verify/QAT Witness; rename Sijill; separate QAT Labs).
  - Launch "QAT Evidence Index" (quarterly, anonymized aggregate): number of verified actions, blocked calls, evidence reviews, dispute outcomes, common failure modes. **No customer-identifying data; no unbacked claims.**
- **GTM**
  - First 5–8 paying customers (Evidence Office/Custody/pilots); first OEM contract (agentgateway/Docker MCP/other); publish case studies (with permission) focused on evidence/dispute/audit outcomes, not "security guarantee".
  - Insurer/broker partnership: 1–2 active; explore a claims/underwriting evidence pilot; no underwriting by QAT.
  - Aqaba roundtable; Arabic-first materials; university/Academy collaboration (no implied endorsement).
- **Gate (Sep 30):** 3+ paying customers; QAT Verify 1.0 shipped with independent verifier(s); QAT Witness launched with 5+ completed reviews; 1 custody pilot; independent audit closed. If fewer than 3 paying customers or Witness reviews are not used, cut burn and focus on gateway/OEM + Verify; do not raise a growth round.

#### Q4 2027 (Oct–Dec) — "Institutionalize and compound"

**Theme:** turn the loop into a business; prepare 2028.

- **Product**
  - QAT Shield v2 for one more tool boundary; effect-gated actions for the selected class; outcome receipts v2; key rotation/HSM/TPM support; revocation/freshness; public witness production.
  - Evidence Office GA (if hosted): SOC 2 readiness, uptime SLA, support; Aqaba Evidence Custody production for 2–3 customers; evidence retention/legal hold.
  - QAT Verify: add formats, performance, browser verification; explorer/dashboard for public witness.
- **Standards/recourse**
  - Publish annual "State of Agent Evidence" report with anonymized loss data; contribute to IETF/AAIF/OWASP/OpenID; if a SCITT profile is adopted, be the reference offline verifier; consider a joint conformance program with a partner (not a QAT-owned badge).
  - Insurer/broker data partnership: 1 insurer uses QAT evidence in a live claims/underwriting workflow; publish method (not customer data). Begin actuarial/legal feasibility for a narrow verification warranty (2028+), only if audit/insurance/claims process are in place.
  - Double the Witness panel only if utilization/support justifies it; publish error rates and conflict statistics.
- **Finance/org**
  - Base case: 8–12 paying customers, $150k–$300k ARR + $75k–$150k services; 2–3 maintainers; team of 4–6; runway 12+ months.
  - If metrics support: raise pre-seed/seed ($500k–$1.5M) from strategic angels in insurance/fintech/MENA/agent infrastructure; or stay bootstrapped with services + OEM. Avoid a large raise on the back of AI-hype without insurer/gateway pull.
  - Prepare 2028: payments release-condition pilot with a licensed partner; effect-gated actions expansion; Aqaba custody scale; possible foundation/spin-out of QAT Labs.
- **Gate (Dec 31):** ≥$150k ARR; ≥2 independent verifier implementations; 1 external reproduction; 1 insurer/broker live use; 10–20 reviews; 1 Aqaba custodian/witness pilot; 2–3 maintainers. If ARR <$75k and no insurer/gateway pull, cut to a 2-person OSS+services model and drop the recourse build until demand is proven.

### 10.4 Budget (base case, 12 months)

| Line | Lean (2–3 people) | Base (4–6 people) |
|---|---|---|
| Founder/CEO | $0–$60k | $90k–$120k |
| Rust/security engineer(s) | $80k–$160k | $180k–$280k |
| Standards/recourse/partnerships | $0–$60k | $90k–$140k |
| GTM/support (fractional or 1) | $0–$40k | $70k–$110k |
| Independent security review | $25k–$40k | $50k–$80k |
| Legal / insurance / DPA | $20k–$35k | $35k–$60k |
| External benchmark reproduction | $10k–$20k | $20k–$40k |
| Aqaba/ADH pilot, travel, roundtable | $10k–$20k | $25k–$45k |
| Cloud/dev/tooling/audit | $10k–$20k | $20k–$35k |
| **Total** | **~$155k–$455k** | **~$580k–$910k** |

The lean plan is possible if the founder stays unpaid/low-paid and services cover costs; the base plan needs pre-seed/grants/LOIs. Do not hire for breadth before the Q1 gate.

### 10.5 First 30 days (checklist)

1. Delete/de-emphasize the six-track offer ladder, "QAT Verified", "Sovereign Compliance Attestation", $150–400k ACV and 15–40 bps escrow claims from primary sales pages; replace with the four-surface architecture and three starter offers.
2. Open a public "QAT 2027 plan" issue/PR with this thesis (redacted for confidentiality); invite design partners and maintainers.
3. Wire `qat-sandbox` into `qat proxy`/`qat wrap` behind a fail-closed flag; add tests; update docs/claims.
4. Ship outcome receipts (result digest/status + recorded/confirmed effect) and a clear "decision vs effect" doc.
5. Productize `qat-evidence-verify`; write a one-command demo verifying QAT, SCITT AIR, AAT and Tracekit bundles; publish test vectors.
6. Stand up a test QAT Witness endpoint and about page; plan HSM/key ceremony; apply to the Witness Network testing list when eligible.
7. Start design-partner outreach: 10 conversations in 3 weeks (2 GCC/Jordan banks, 2 agent-platform/MCP vendors, 1 gateway, 1 insurer/broker, 1 audit/forensic firm, 1 MCP gateway).
8. Send RFP to 3 security firms; get E&O/cyber quotes; engage counsel for entity/DPA/PDPL.
9. Create a public brand/claims cleanup PR: QAT vs QAT Shield vs Sijill vs Sijil vs QAT Labs; separate QAT Labs from trust materials.
10. Set up the metrics/North Star dashboard and weekly review; no new crates until the gate.

### 10.6 What not to do in 2027

- Do not become an insurer, underwriting agent, escrow agent, custodian of funds, or certification body.
- Do not launch a new standards body/alliance; do not sell "QAT Verified" badges.
- Do not claim "compliance", "audit-ready", "insurance-grade", "secure", "zero-trust", "unhackable" or "first" without a defined, evidenced scope.
- Do not build a payments/escrow product before outcome receipts, licensed partners and legal review.
- Do not market QAT Labs' offensive tools under the trust brand; do not accept offensive-testing work from unauthorized parties.
- Do not chase every vertical (healthcare, defence, telecom, universities, ministries, marketplaces) in year one.
- Do not raise a large round before insurer/gateway/customer pull; do not price the company on AI-hype forecasts.
- Do not over-invest in HUD, new formats, or kernel-level enforcement; partner or defer.
- Do not hide failures; publish and correct. The claim discipline is the brand.

---

## 11. Risks, falsifiers and alternatives

### 11.1 Risk register

| Risk | Likelihood | Impact | Mitigation | Leading indicator |
|---|---|---|---|---|
| **Gateways/platforms bundle evidence for free** (agentgateway, Docker, WitnessAI, Datadog) | High | High | Be the open verifier/cross-format layer; partner early; keep standard-compatible; focus on recourse/insurance where platforms don't play | Gateway shipping generic receipt features; enterprise buyers accepting vendor-only evidence |
| **Insurers/auditors standardize on AIUC-1 or their own telemetry** | Medium–high | High | Partner/integrate; supply technical evidence for AIUC-style audits; don't compete on certification | AIUC/insurer procurement requirements; QAT not named in underwriting questionnaires |
| **SCITT/Sijil/Veridic wins the receipt format** | Medium | Medium | Interop; make QAT Verify the best offline verifier; contribute to their drafts; don't push qat-sijill/1 as the standard | IETF adoption of a profile; reference implementations; customer requests for SCITT export |
| **Open-source clone/OSS evidence project copies sandbox + witness** | Medium | Medium | Speed, execution quality, institutional partnerships, loss data, Aqaba/recourse; not code secrecy | New OSS forks; competing verifier support |
| **No insurer/broker accepts QAT evidence** | Medium | High | Start with evidence plumbing/claims review, not underwriting; hire insurance advisor; narrow claims; prove with a broker | MOU conversion; claims review usage; insureds' willingness to share data |
| **Human review is slow, captured or legally weak** | Medium–high | High | Named small panel via licensed firm; conflicts; PI insurance; published methodology/error rates; use only for high-stakes decisions; no outcome-contingent pay | Turnaround times; review accuracy; insurer/auditor acceptance; complaints |
| **Aqaba/geopolitical/operational risk; local market too small** | Medium | Medium | Aqaba as base/brand, not only revenue; GCC/EU/global design partners; data residency optional; partner with ADH; no over-dependence on grants | Paid pilot conversion; regional instability; talent retention |
| **Regulatory overreach/claim incident** (compliance/insurance/escrow wording) | Medium | High | Counsel review; narrow claims; remove "attestation" and "trust rail"; no legal conclusions; incident response; corrections policy | Buyer/regulator questions; complaints; partner concerns |
| **Brand confusion** (QAT Shield, Sijill/Sijil, QAT Labs) | High | Medium | Brand architecture; rename; separate Labs; consistent claims | Search confusion; customer/partner feedback; press misquotes |
| **Key-person/bus factor; funding gap** | High | High | Maintainers; docs; reproducible builds; maintainer bench; lean plan; services revenue; don't build fixed costs ahead of demand | Contributor pipeline; cash runway; key-person dependency |
| **Security vulnerability in QAT** (proxy bypass, sandbox escape, verifier bug) | Medium | High | Independent audit; fuzzing; wargame; disclosure process; bug bounty; fail-closed; narrow claims; `SECURITY.md`; post-mortems | Findings; regression tests; bypass reports |
| **AI-hype cycle cools; agent adoption slower** | Medium | High | Sell evidence/audit value in financial ops and MCP security, not only "agentic commerce"; keep costs low; services bridge | Agent production deployments; customer budgets; Gartner/analyst updates |
| **EU AI Act delay reduces urgency** | Already happened | Medium | Pivot demand narrative to DORA/MAS/OSFI, insurance, contractual audit rights; AI Act as 2028 tailwind | Customer buying drivers; compliance budget timing |

### 11.2 What would make this thesis wrong

1. **Buyers only want dashboards and guardrails; portable evidence has no budget.** If design partners won't pay for evidence/verification after 10+ conversations, pivot to being a feature/plugin inside a gateway/security platform (acquire or partner) and stop selling a standalone recourse layer.
2. **Insurers and auditors don't accept third-party evidence formats; they rely on AIUC-1/certifications and their own telemetry.** Then QAT's recourse layer collapses to evidence plumbing/certification support; pivot to supplying technical evidence to accredited assessors and insurers rather than owning the acceptance.
3. **SCITT/Sijil/Veridic becomes the default and ships a strong open verifier.** Then QAT Verify's wedge erodes; pivot to containment/effect-gating + Aqaba human review, and become a conforming implementation rather than a verification destination.
4. **Gateways bundle evidence and verification for free.** Then distribution/pricing must shift to recourse/insurance and high-assurance containment; the open recorder becomes a commodity.
5. **Human review proves too costly/slow or legally unusable.** Then drop the panel; keep insurer data/evidence plumbing and narrow verification warranty as the recourse path.
6. **Aqaba cannot attract customers, talent or partners.** Then keep Aqaba as origin/brand (still authentic) and operate from wherever the design partners are; do not build a sovereign institution on a small base.
7. **A major security/trust incident damages the claim brand.** Then the honest thing is to publish, fix, pause claims-dependent offers, and rebuild under independent audit — the claim discipline makes this survivable; hiding it is not.

### 11.3 Strategic alternatives (non-recommended, for completeness)

- **"Security platform" path:** build discovery, guardrails, DLP, dashboards, agent identity. Requires capital and breadth QAT lacks; competes with WitnessAI/Zscaler/Datadog/Cisco; not recommended.
- **"Standards body" path:** scale the Agent Evidence Alliance, run working groups, certify users. Requires members, governance and years; 0 members today; not recommended for 2027. Fold artifacts into AAIF/IETF/OWASP.
- **"Payments escrow" path:** become the trust rail for agent payments. Requires licenses/custody/capital; crowded by TessPay/ASP/Proctor/x402/AP2/ACP; not recommended. Supply evidence, not custody.
- **"Insurance" path:** underwrite agent risk. Requires capital, actuaries, licensing; not recommended. Partner.
- **"OSS foundation + services" path:** keep it small, Apache-2.0, paid audits/sprints/support. Viable fallback; limits upside; may be the right lean plan if funding/insurer pull fails.
- **"Acquisition/feature" path:** be the evidence/sandbox/verifier component inside a security/observability/insurance platform. Viable; protect open-source core and brand; not the primary plan but a real option.

### 11.4 Evidence limits of this memo

- External research is based on web sources accessed 2026-12-26; some pages (DLA Piper, EP press, Zscaler GCS) blocked direct fetch and were read through search snippets/secondary coverage; they are labelled accordingly. Some sources are vendor claims or surveys; they are not independent evaluations.
- QAT internal facts reflect the working tree at commit `04b43bb` on `feat/aegis-omega` and GitHub API data sampled on 2026-12-26; stars/forks can change; claims/roadmap may be updated by other work in parallel. The code ahead of the docs is a snapshot, not a coordinated release.
- This memo is deliberately skeptical about QAT's own assets and about the categories it could enter. It is not a legal opinion on liability, insurance coverage, data protection, export control or corporate structure.
- The "Aqaba" facts are drawn from EU/EBRD/Jordanian official or state-affiliated sources and the NCSC policy (Arabic, translated by the author); confirm scope/figures with counsel and the institutions before using them in public materials.

---

## 12. Sources (accessed 2026-12-26 unless noted)

### QAT internal / primary

- [QAT README](../README.md) · [ROADMAP](../ROADMAP.md) · [CHANGELOG](../CHANGELOG.md) · [GOVERNANCE](../GOVERNANCE.md) · [SPONSORS](../SPONSORS.md)
- [QAT paper v0.1: Offline-Verifiable Receipts for Autonomous Agent Actions](../docs/paper/qat-flight-recorder-2026.md) (20 Dec 2026)
- [CLAIMS](../docs/CLAIMS.md) · [STANDARDS](../docs/STANDARDS.md) · [ENTERPRISE](../docs/ENTERPRISE.md) · [SANDBOX](../docs/SANDBOX.md) · [COMPARISON](../docs/COMPARISON.md) · [THREAT_MODEL](../docs/THREAT_MODEL.md)
- [Enterprise & Sovereign page](../docs/enterprise.html) · [Agent Evidence Alliance page](../docs/alliance.html) · [i18n index](../docs/i18n/INDEX.md)
- Crate docs: [qat-sandbox](../crates/qat-sandbox/src/lib.rs) · [qat-witness OPERATING](../crates/qat-witness/OPERATING.md) · [qat-evidence-verify](../crates/qat-evidence-verify/src/lib.rs) · [qat-scitt-air-verify](../crates/qat-scitt-air-verify/src/lib.rs) · [qat-aat-verify](../crates/qat-aat-verify/src/lib.rs) · [qat-tracekit-verify](../crates/qat-tracekit-verify/src/lib.rs)
- GitHub API: [repo metadata](https://api.github.com/repos/Yousofalali/qat) · [releases](https://api.github.com/repos/Yousofalali/qat/releases) · [contributors](https://api.github.com/repos/Yousofalali/qat/contributors)
- [QAT v2.5.0 release](https://github.com/Yousofalali/qat/releases/tag/v2.5.0)

### Standards & identity

- IETF RFC 9943 (SCITT architecture, June 2026): https://www.rfc-editor.org/rfc/rfc9943.html
- IETF RFC 9942 (COSE Receipts, June 2026): https://www.rfc-editor.org/rfc/rfc9942.html
- draft-emirdag-scitt-ai-agent-execution-01: https://datatracker.ietf.org/doc/draft-emirdag-scitt-ai-agent-execution/01/
- draft-thaha-scitt-agent-execution-evidence-04: https://datatracker.ietf.org/doc/draft-thaha-scitt-agent-execution-evidence/04/
- draft-ietf-wimse-aims-00: https://datatracker.ietf.org/doc/draft-ietf-wimse-aims/00/
- draft-thaha-wimse-agent-evidence-binding-00: https://datatracker.ietf.org/doc/html/draft-thaha-wimse-agent-evidence-binding-00
- OpenID Foundation, Agent Auth (AAuth) WG (24 Nov 2026): https://openid.net/announcing-the-agent-auth-aauth-working-group/
- FIDO Alliance, agentic interactions (28 Apr 2026): https://fidoalliance.org/fido-alliance-to-develop-standards-for-trusted-ai-agent-interactions/
- W3C Agent Identity Registry Protocol CG (Apr 2026): https://lists.w3.org/Archives/Public/public-new-work/2026Apr/0007.html
- Agentic AI Foundation (AAIF), 10 projects (22 Oct 2026): https://www.linuxfoundation.org/press/agentic-ai-foundation-announces-four-new-projects-agent-skills-open-responses-openenv-and-opensandbox
- AAIF agentgateway: https://aaif.io/projects/agentgateway
- OWASP Top 10 for Agentic Applications 2026 (9 Dec 2025): https://genai.owasp.org/resource/owasp-top-10-for-agentic-applications-for-2026/
- OWASP Agentic Skills Top 10, AST09: https://owasp.org/www-project-agentic-skills-top-10/ast09.html
- X402 V2 (LF project): https://x402.org/x402-v2-launch/
- AP2: https://ap2-protocol.org/ ; Google/FIDO donation: https://blog.google/products-and-platforms/platforms/google-pay/agent-payments-protocol-fido-alliance/
- ACP: https://www.agenticcommerce.dev/docs ; Stripe: https://docs.stripe.com/agentic-commerce/protocols/acp
- Mastercard Verifiable Intent (Dec 2026, Chinese; translated): https://www.mastercard.com/news/ap/zh-cn/%e8%a7%82%e7%82%b9%e6%b4%9e%e5%af%9f/zh-cn/2026/%e5%8d%81%e4%ba%8c%e6%9c%88/%e5%bd%93-ai-%e5%bc%80%e5%a7%8b%e4%bb%a3%e4%bd%a0%e8%b4%ad%e7%89%a9%ef%bc%8c%e4%bf%a1%e4%bb%bb%e6%88%90%e4%b8%ba%e4%ba%a7%e5%93%81%e6%9c%ac%e8%ba%ab/
- C2SP tlog-witness (referenced by qat-witness): https://c2sp.org/tlog-witness

### Competitors & open source

- WitnessAI funding (13 Jan 2026): https://witness.ai/resources/witnessai-raises-58-million-for-global-expansion-and-announces-new-ways-to-secure-ai-agents/
- WitnessAI Agentic Control (17 Jun 2026): https://witness.ai/blog/introducing-witnessai-agentic-control-one-control-plane-for-every-agent-tool-and-mcp-server/
- Zscaler agentic security (9 Dec 2026): https://www.zscaler.com/jp/press/zscaler-unveils-new-innovations-secure-agentic-enterprise
- Cisco AI Defense: https://www.cisco.com/c/en/us/products/collateral/security/ai-defense/ai-defense-so.html
- Palo Alto Networks Prisma AIRS (referenced in QAT's paper): https://www.paloaltonetworks.com/ai-security/prisma-airs
- Datadog AI Guard docs: https://docs.datadoghq.com/security/ai_guard/ ; pricing: https://www.datadoghq.com/pricing/
- SentinelOne/Prompt Security acquisition (announced 5 Aug 2025): https://www.sentinelone.com/es/press/sentinelone-to-acquire-prompt-security-to-advance-genai-security-and-agent-security-strategy/ ; Bedrock AgentCore integration (1 Dec 2026): https://www.sentinelone.com/press/sentinelone-brings-ai-security-guardrails-to-agents-on-amazon-bedrock-agentcore/
- Check Point/Lakera (16 Sep 2025): https://www.checkpoint.com/tw/press-releases/check-point-acquires-lakera-to-deliver-end-to-end-ai-security-for-enterprises/
- Lasso Security $30M Series A (2 Sep 2026): https://entreecap.com/resource/news/lasso-security-raises-30m-and-launches-leap ; Dealroom profile: https://dealroom.co/companies/lasso-security/
- Docker MCP Toolkit/Gateway docs: https://docs.docker.com/ai/mcp-catalog-and-toolkit/get-started/
- Sure consumer agentic identity protection: https://www.sureapp.com/ai/agentic-identity-protection
- Mysten Labs VAA: https://www.mystenlabs.com/blog/mysten-labs-announces-verifiable-agent-arbiter-in-collaboration-with-google-cloud ; coverage: https://www.digitaltoday.co.kr/en/view/111655/mysten-labs-google-cloud-develop-vaa-to-verify-ai-agent-actions
- Veridic EES: https://theveridic.github.io/VERIDIC/standards/ees/v0.1/ ; GitHub: https://github.com/THEVERIDIC/VERIDIC
- NovaFabric FAQ (Apache-2.0; no company/funding/revenue; v0.124): https://novafabric.ai/docs/faq/
- Agent Passport System: https://agent-passport.org/media.html ; draft: https://datatracker.ietf.org/doc/draft-pidlisnyi-aps/
- TessPay (arXiv 2602.00213): https://browse-export.arxiv.org/abs/2602.00213
- Agentic Settlement Protocol (arXiv 2609.02208): https://browse-export.arxiv.org/abs/2609.02208
- Proctor (ETHOnline 2026): https://ethglobal.com/showcase/proctor-f8bk7
- Kleros update (Nov 2026): https://blog.kleros.io/kleros-development-update-november-2026/
- UMA blog: https://blog.uma.xyz/
- Hybrid AI/human oracle study (arXiv 2605.30802): https://browse-export.arxiv.org/abs/2605.30802
- LLM escrow judge study (Zenodo, Dec 2026): https://zenodo.org/records/25110781

### Insurance, liability & regulation

- Armilla AI insurance: https://www.armilla.ai/ai-insurance-customer-requirement
- Cowbell AI Liability: https://cowbell.insure/blog/agentic-ai-liability-insurance/ ; 2026 retrospective: https://cowbell.insure/blog/agentic-ai-in-insurance/
- AIUC-1 governance: https://standard.aiuc-1.com/standard-governance ; pricing: https://standard.aiuc-1.com/auditors/introduce-and-scope/scope-and-price ; Zscaler certification: https://www.aiuc-1.com/research/zscaler-achieves-aiuc-1-certification ; Q2 certification (5 Nov 2026): https://investors.q2.com/news/investor-news/news-details/2026/Q2-Becomes-First-Digital-Banking-Provider-with-AIUC-1-Certified-AI-Capabilities/default.aspx
- DLA Piper, AI governance & insurance (16 Dec 2026; direct fetch blocked, search-index content): https://www.dlapiper.com/en/insights/publications/2026/12/ai-governance-and-emerging-insurance
- Regulation (EU) 2026/1744 (Digital Omnibus on AI; EUR-Lex): https://eur-lex.europa.eu/eli/reg/2026/1744/oj ; DLA Piper Innovation Law Insights (6 Aug 2026; direct fetch blocked, search-index content): https://www.dlapiper.com/en/insights/publications/innovation-law-insights/2026/innovation-law-insights-6-august-2026 ; European Parliament legislative train (updated 13 Dec 2026): https://www.europarl.europa.eu/legislative-train/theme-internal-market-and-consumer-protection-imco/file-digital-omnibus-on-ai
- Revised Product Liability Directive (EU) 2024/2853: https://eur-lex.europa.eu/eli/dir/2024/2853/oj/eng ; European Commission news (3 Dec 2026): https://ec.europa.eu/newsroom/growth/items/969554/en
- AI Liability Directive withdrawal: https://www.europarl.europa.eu/legislative-train/theme-a-europe-fit-for-the-digital-age/file-ai-liability-directive
- MAS AI risk management guidelines (Oct 2026): https://www.mas.gov.sg/news/media-releases/2026/mas-sets-out-supervisory-expectations-on-responsible-ai-adoption-by-financial-institutions
- OSFI bulletin on generative/agentic AI: https://www.osfi-bsif.gc.ca/en/risks/technology-cyber-risk-management/technology-risk-bulletin/generative-agentic-artificial-intelligence-implications-technology-cyber-security-operational

### Jordan / Aqaba

- EEAS, Jordan–EU Investment Conference 2026: https://www.eeas.europa.eu/node/468423_ar
- EBRD/EU back Aqaba Digital Hub (19 Nov 2026): https://north-africa-middle-east-gulf.ec.europa.eu/news/ebrd-and-eu-back-jordans-aqaba-digital-hub-2026-11-19_en
- ASEZA incentives (Petra, 9 Mar 2026): https://petra.gov.jo/wp-content/x/index.php/en/news/aseza-launches-incentives-to-stimulate-investment-development-in-aqaba
- Jordan AI strategy / 12 sectors (Petra, 22 Sep 2026): https://petra.gov.jo/index.php/en/news/jordan-targets-ai-expansion-across-12-sectors-as-demand-for-new-skills-grows ; implementation plan PDF: https://modee.gov.jo/EBV4.0/Root_Storage/EN/AI/3_AI_Strategy_2023-2027_Brochure_UNIDO_(Revised_Version)-2_.pdf
- Jordan PDPL No. 24 of 2023 (official English translation): https://www.modee.gov.jo/EBV4.0/Root_Storage/EN/1/PDP_Law_-_English_Version-_officail_translation.pdf
- Jordan Cyber Security Policy for Cloud Computing Services 2025 (NCSC, Arabic): https://ncsc.jo/ebv4.0/root_storage/ar/eb_list_page/cs_policy_for_cloud_computing_services_2025.pdf
- Jordan Cloud Policy 2020 (MODEE, Arabic): https://www.modee.gov.jo/EBV4.0/Root_Storage/AR/6W2020/JordanCloudPolicy2020_(1).pdf

### Demand / market context (secondary or forecast where noted)

- Salt Labs survey (13 Oct 2026): https://salt.security/blog/agents-are-acting-most-organizations-cannot-stop-them
- UK AISI incident report (23 Oct 2026): https://www.aisi.gov.uk/blog/investigating-alignment-failures-in-aisis-incident
- Forter agentic transaction data: https://www.forter.com/blog/agentic-transaction-data/
- Sherlock x402 analysis (Oct 2026; secondary): https://sherlock.xyz/post/x402-explained-the-http-402-payment-protocol
- Gartner AI security spending forecast (secondary summary of Gartner): https://banyanhill.com/chart-of-the-week-ais-7-7-billion-blind-spot/
- WitnessAI AWS Marketplace listing signal (secondary summary): https://aicompliancevendors.com/nist-ai-rmf/telecommunications

---

## Closing

**QAT should become the recourse layer for agent actions: contain the action where it happens, verify the evidence anywhere offline, anchor it where it cannot be quietly rewritten, and give a named human and an insurer a reason to rely on it — starting with the MCP tool boundary, one gateway, one regulated vertical, and Aqaba as the neutral base.**
