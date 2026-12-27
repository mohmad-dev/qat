# The Battlefield — what shipped, what is preview, and what is still missing

**Status:** public research summary · **date and access date:** 2026-12-27 · **branch:** `feat/aegis-omega`.
**Companion detail and full source list:** [research/14-bigcorp-battlefield.md](../research/14-bigcorp-battlefield.md) (88 sources).
**QAT claim boundaries:** [AEGIS_CLAIMS.md](AEGIS_CLAIMS.md), [FRONTIER_STACK.md](FRONTIER_STACK.md).

> **One paragraph.** Large vendors have shipped a great deal of agent identity, gateway, runtime-control and audit plumbing in 2026. Two IETF drafts anchor the authorization conversation: the **Workload Authorization Grant (WAG)** — adopted by WIMSE on 2026-12-22, public beta in Claude Tag and private beta in Claude Managed Agents — and the **Agent Passport** — an individual draft that binds an agent's key, controller and build digest, plus delegation receipts. Neither specifies an offline, recomputable receipt of what the agent actually changed. Neither do the named vendors' public docs, as far as we could find on 2026-12-27. That is the gap QAT works on — narrowly, for mediated file effects, with a research preview that is not audited. (Implementation update: QAT's Aegis receipt now has an **optional preview hash-only authorization binding** — a WAG-token or Agent Passport artifact digest plus unverified metadata; it does not validate tokens/passports or implement the full profile. See [AUTH_BINDING.md](AUTH_BINDING.md).)

**This page is not an attack on any vendor or a claim that their products are insecure.** It compares evidence objects. Vendors change; verify current documentation before repeating any status. If you have a primary source that corrects something here, please open an issue or PR on the repo (see the end of this page).

---

## 1. What we checked, and how

- **Sources:** vendor documentation, release notes, security blogs and press releases; IETF Datatracker and RFC Editor; OpenID, Linux Foundation/AAIF, OASIS/CoSAI and C2PA materials. Where a primary page was navigation-only or truncated, we used the official excerpt and marked it as such in the research memo.
- **Access date:** 2026-12-27. Status labels: **GA**, **beta**, **preview**, **announced**, **draft**, **WG-adopted**, **not found**.
- **Not a hands-on evaluation.** We did not test any vendor product, run any benchmark, interview customers, or see non-public material. "Not found" means no public primary document located on the access date; it is not proof that a feature does not exist.
- **No rumours, no invented 2027 releases.** The only 2027 signals we repeat are stated targets: OpenID's proposed AAuth working group aims for AAuth Protocol 1.0 in **Q2 2027**; MCP's 2026 roadmap lists DPoP finalisation, Workload Identity Federation and ID-JAG as next-spec work, without a release date. No vendor 2027 GA date is asserted.

**Source count:** 88 entries in the research memo; the key primary links are repeated in §8 below.

---

## 2. Five findings

1. **WAG is a specific standard now.** The Workload Authorization Grant is an OAuth grant co-authored by engineers from Anthropic, OpenAI, Okta, Defakto and Ping Identity, and adopted by the IETF WIMSE working group on 2026-12-22. It is in public beta in Claude Tag and private beta in Claude Managed Agents. It answers "may this agent get a scoped token from this authorization server?" The WAG assertion is a bearer credential; proof-of-possession and replay are open issues in the draft. It carries no effects.
2. **"Agent Passport" is a specific draft, not an Okta product.** `draft-le-agent-passport-03` (2026-12-05, individual draft) binds a holder key to a controller origin and a build digest, chains delegation receipts, and signs requests. Its own non-goals say it does not prove the agent is actually running the build it names; runtime attestation is out of scope. We could not find an Okta product called "Agent Passport". Okta's named surfaces are Agent SSO, Cross App Access, Agent Gateway, Okta for AI Agents and the AI Agent Registry.
3. **No named-vendor public doc was found for a portable, offline, recomputable receipt of observed post-execution effects.** What exists is (a) call-time identity/authorization, (b) runtime controls, and (c) vendor- or customer-hosted audit/telemetry. Those are useful and complementary. They are not the same object as a signed bundle containing before/after state, observed effects, a policy verdict and commit state that verifies without the vendor.
4. **"Receipt" is not a differentiator.** SCITT RFC 9943/9942 (June 2026) define transparency receipts; `draft-noa-scitt-ai-agent-receipt-01` defines a per-action signed receipt with a reference implementation and multi-language verifiers; delegation receipts and Agent Passport use the word for authority; payment protocols use mandates. QAT is not first or only. The distinction has to be the **recomputed effect**, not the noun.
5. **Vendors are not "blind inside the runtime".** Microsoft has OS-enforced containment (MXC GA in Windows 11 since October 2026), Windows 365 for Agents GA (week of 2026-06-01), Agent 365 GA (2026-05-01) and Entra Agent ID GA. Okta has Agent Gateway and a Preview runtime kill switch. AWS AgentCore Policy intercepts every Gateway tool call before execution. Anthropic has blocking `PreToolUse` hooks and per-tool permission policies. WitnessAI, Datadog, CrowdStrike, Zscaler, Palo Alto, Check Point/Lakera and SentinelOne sell runtime enforcement. The accurate gap is **portable, offline, recomputable effect evidence**, not runtime awareness.

---

## 3. Triage table

Statuses and dates are from primary sources on 2026-12-27. "Evidence model" says how a third party could check a claim today.

| Vendor / artifact | Status (date) | What it enforces or proves | Evidence model | Gap vs QAT's effect-receipt thesis |
|---|---|---|---|---|
| **Anthropic** — WAG | Public beta Claude Tag; private beta Claude Managed Agents (2026-12-08); WIMSE-adopted (2026-12-22) | Short-lived per-agent credential exchanged at an AS for a scoped access token | OAuth; token issuance | Authorization only; no token-to-effect binding; PoP/replay open |
| **Anthropic** — Claude Code hooks | Shipped; `PreToolUse` can block; default fail-open on hook failure unless `onFailure: block` | Runtime gate on tool calls in terminal/IDE/Desktop/cloud sessions | Local hook decisions; not signed receipts | Enforcement, not effect evidence; fail-open default |
| **Anthropic** — Claude Code/API OTel | Claude Code events; API tracing GA 2026-12-16; MCP client spans incl. `tools/call` | Tool decisions, results, hook events, MCP activity to customer backend | Unsigned OTel to customer SIEM/collector | Telemetry, not a portable signed receipt |
| **Anthropic** — Managed Agents / Compliance API | Beta; Security center out of beta 2026-12-09 | Sandboxed sessions, permission policies, hosted transcripts, control posture | Vendor-hosted records + Compliance Access Key | Durable session record, not an offline effect receipt |
| **Anthropic** — Claude in Chrome | GA 2026-08-26 | Browser actions checked by a safety classifier before execution; permissions | Vendor-hosted; Compliance API transcripts | Pre-action safety + transcript; no signed effect proof |
| **Anthropic** — FlashProve | Research prototype (Nov 2026; update Dec 2026), no independent audit | Reply is close to what a committed model would produce | ZK proof; Lean/Rust/WASM verifier | Model-output integrity, not agent action |
| **OpenAI** — Agents SDK guardrails | Shipped | Input/output/tool guardrails and tripwires for local function tools/local MCP | In-process check | Partial runtime check; no effect receipt |
| **OpenAI** — AgentKit / Agent Builder | Agent Builder shut down 2026-11-30; Evals deprecated; ChatKit remains | Agent-building surfaces | Build-time tooling | Not an evidence product; surface still moving |
| **OpenAI** — Workspace Agents | GA 2026-04-22 | Shared agents; RBAC; approvals; audit logs; Compliance API; pause agents | Vendor-hosted audit/Compliance API | Hosted audit, not portable signed evidence |
| **OpenAI** — Frontier / dots | Frontier limited (2026-02-05); dots launched 2026-09-29; expert dots preview | Enterprise agent platform; always-on consumer agent with identity/approvals in preview | Vendor platform | Platform governance; no open effect receipt |
| **OpenAI + AWS** — Bedrock Managed Agents for OpenAI | Preview (2026-09-29) | OpenAI harness in AWS; IAM/SigV4; session items; CloudTrail | Vendor records + CloudTrail | Hosted session record; preview |
| **Microsoft** — Agent 365 | GA 2026-05-01 | Agent registry, ownership, approval, Purview audit/data security, Defender blocking, Entra access | Vendor-hosted Purview/Defender/Agent 365 | Governance + audit; not a portable receipt |
| **Microsoft** — Entra Agent ID | GA; updated 2026-12-09 | Agent identities, blueprints, Conditional Access, ID Protection, lifecycle, OBO/autonomous policies | OAuth/OIDC + audit logs | Identity/authorization half |
| **Microsoft** — MXC / Windows 365 for Agents | MXC SDK 2026-06-02, GA in Windows 11 since Oct 2026; W365 for Agents GA week of 2026-06-01 | OS-enforced per-agent file/network policies; managed Cloud PCs | Windows/Intune/Entra/Agent 365 | Containment, not effect evidence |
| **Google** — Gemini Enterprise Agent Platform | Introduced 2026-04-22; updated 2026-07-30 | Agent Runtime, Agent Identity, Agent Registry, Agent Gateway | IAM + Cloud Audit Logs | Identity/gateway/audit; not an effect receipt |
| **Google** — Agent Identity | Available to all per 2026-07-30 post; API in Preview per 2026-09-09 release notes | SPIFFE-based strongly attested per-agent identity; audit logging | SPIFFE + IAM + Cloud Audit Logs | Call-time identity; hosted audit |
| **Okta** — Agent SSO / XAA | Agent SSO GA 2026-08-24; external-IdP ID-JAG accepted | First-class agent identity; IdP-mediated agent-to-app authorization | Okta System Log → SIEM | Authorization/identity |
| **Okta** — Agent Gateway / Okta for AI Agents | APIs v2 GA 2026-12-09; XAA for Gateway GA in Preview 2026-12-09; kill switch GA in Preview 2026-12-02 | Gateway in front of MCP/API/A2A; token exchange; rapid revocation; audit trail | Okta-hosted gateway + System Log | Runtime control + audit; not offline proof |
| **AWS** — Bedrock AgentCore | GA; Policy GA 2026-03-03; broad component set | Policy intercepts every Gateway tool call pre-execution; OTel observability; identity; registry | OTel → CloudWatch; platform records | Strong pre-action control; no offline effect receipt |
| **Cloudflare** — AI Gateway + Access | Identity-aware controls 2026-08-05; user insights GA | Verified Access user ID in gateway logs; spend/route/filter controls | Cloudflare request logs | Edge identity + logs; no action receipt |
| **Cloudflare** — Wallets / Sandboxes | Wallets announced 2026-08-04; Sandboxes GA | Stable agent identity/payment limits; isolated agent computers + egress proxy | Cloudflare-hosted | Identity/commerce/isolation; no effect receipt |
| **Runtime security** — WitnessAI, Datadog, CrowdStrike, Zscaler, Palo Alto, Check Point/Lakera, SentinelOne, Docker | Shipped/announced 2026 (dates in memo) | Tool-boundary allow/block, prompt/tool guardrails, discovery, detection, kill switch, AI gateway, OS/network controls | Vendor consoles; some SIEM export; Datadog spans; WitnessAI audit record per blocked call | Enforcement/telemetry; no portable recomputable effect receipt found |
| **Standards** — SCITT RFC 9943/9942 | Proposed Standard, June 2026 | Transparency-service architecture; COSE inclusion/consistency/non-inclusion receipts | Log + signed statement | Generic transparency; not an effect receipt |
| **Standards** — NOA action receipts | Individual draft 2026-08-15; reference implementation + four further language verifiers | Issuer-recorded per-action receipt: agent, principal class, action hashes, verdict, chain; offline verification | Signed receipt + chain; optional SCITT registration | Closest existing action-receipt work; explicitly does **not** claim a physical effect occurred |
| **Standards** — Agent Passport / WAG / Agent Delegation Receipts | Individual drafts; WAG WG-adopted 2026-12-22 | Identity/build/delegation; call-time authorization; pre-execution authority | Signed tokens + receipts | Authority, not observed effects |
| **Standards** — AAIF / CoSAI / C2PA / in-toto / SLSA / Sigstore | AAIF 10 projects (2026-10-22); CoSAI MCP Security v2.0 (2026-08-12, Draft); C2PA 2.4 (2026-04-01); supply-chain provenance | Agent plumbing; MCP security guidance with L1–L4 assurance profiles; media provenance; build provenance | Guidance/standards; not per-action effect evidence | Complementary; different objects |

---

## 4. The post-execution proof gap

Three questions, three different artifacts:

| Question | What answers it today | What it cannot do |
|---|---|---|
| **"May this agent call this, now?"** | WAG, Agent Passport, Entra Agent ID, Okta Agent SSO/XAA, Google Agent Identity, ID-JAG, AgentCore Identity | Does not say what the call changed. Tokens expire; effects do not. |
| **"What happened at the boundary?"** | `PreToolUse` hooks, guardrails, AgentCore Policy, MXC, Agent 365/Defender/Purview, Okta Agent Gateway, runtime-security vendors | Typically a decision, a block, or a log/trace; vendor-hosted; often pre-action. |
| **"What actually changed, and can a third party recompute it after the token, gateway and vendor are gone?"** | QAT Aegis for one bounded command's regular-file effects; closest standards work is NOA action receipts (issuer account, hash-chained, offline-verifiable) | QAT: files only, trusted recorder, no anchor, self-consistent unless key pinned. NOA: issuer record; does not claim physical effect. |

**What the market has that is real:**
- **Identity and delegation** at call time, now standardizing fast (WAG adopted by WIMSE; Agent Passport, ID-JAG, AAuth in progress; MCP next-spec work on DPoP/WIF/ID-JAG).
- **Runtime containment and control**, deeper than the old "identity at the gate" story suggests (MXC, Agent 365/Defender, Agent Gateway, AgentCore Policy, hooks, guardrails, runtime-security platforms).
- **Audit trails and transcripts** that persist after token expiry: Purview Audit/eDiscovery, CloudTrail, Cloud Audit Logs, Okta System Log→SIEM, Anthropic Compliance API/OTel, Datadog spans, session items. These are useful. They are vendor-hosted and not portable signed receipts.

**What we could not find:**
- A named-vendor public artifact that (i) records observed effects from before/after state, (ii) binds policy and outcome, (iii) is signed, and (iv) verifies offline, without the vendor, token, or gateway.
- A WAG or Agent Passport field that binds the authorization artifact to observed effects. WAG's draft has open PoP/replay issues and no effect semantics; Agent Passport explicitly does not prove the build ran.
- A 2027 GA commitment for such a vendor receipt.

**Two documented defaults matter for design:**
- Claude Code hooks let the action proceed when a hook crashes or times out unless `onFailure: block` is set.
- Datadog AI Guard's default is Monitor only; automatic/manual integrations let calls proceed when evaluation is rate-limited.

**And one honest note from a Microsoft-hosted Ignite 2026 session:** THR996, "Your Agent Has Access. Now Prove What It Did." (repo in Microsoft's GitHub organization; content owner listed as a Microsoft MVP), reconstructs an incident from audit events and explicitly asks what logs can prove and what they cannot — warning against mistaking recorded activity for proof of intent. That is the same boundary this page is drawing.

---

## 5. What QAT has, and what it lacks

**QAT Aegis is a research preview**, not production-ready, not independently audited, not a standard. This table is deliberately two-sided.

| QAT has (implemented, in tree) | QAT lacks (do not claim) |
|---|---|
| A bounded command run in a trial copy; real regular-file content diff; before/after tree roots; effect root; policy verdict on observed effects; commit/rollback; signed `qat-aegis.bundle/1`; **optional preview** hash-only authorization digest (kind + SHA-256 + optional unverified metadata; strict verify flags; 48 Aegis tests, 22 unit + 15 integration + 11 composition) | **C1 is partial:** only the optional preview hash commitment exists. Mandatory binding, token/passport validation, nonce/expiry/DPoP context, issuer pinning and the full `qat-authorization-binding/1` / receipt-v2 profile are not implemented |
| Native offline verifier with 14 checks (15 with the optional authorization binding); key-pinning support; self-consistent verification without a pinned key | A verified browser-native offline verifier: the Lens is **WIP per the brief**; do not put it in launch copy until independently checked |
| Signed MCP `tools/call` decisions for routed calls; digest-only arguments/results; session proof | Coverage of unproxied tools, the agent's own shell, syscalls, network, process, payments, messages, screen actions |
| Sijill hash-chained ledger, per-transaction proof, tamper-evidence tests; redacted-proof projection (unsigned, not encryption, not ZK) | Persistent Aegis ledger, cross-call Merkle chain, external anchor, witness network, TEE/hardware attestation, PQC |
| Honest coverage statements and a public claim ledger | Independent verifier, external audit, formal assurance, SLSA/Sigstore provenance for QAT releases, published npm/PyPI/Action |
| An integration position: verifiers for SCITT AIR, AAT and Tracekit formats in tree (draft-format, first-party, not conformance-tested) | Any standards status, AAIF/CoSAI membership or endorsement, customers, revenue, design partners, insurance acceptance |

**QAT's object in one sentence:** *a local-first effect transaction for a mediated action — run the action in a confined trial copy, observe the real file effects, rule on them, commit or roll back, and emit a signed bundle a third party can recompute offline.* "Mediated" and "file effects" are doing a lot of work in that sentence. So is "research preview".

---

## 6. Testing the five phrases against the evidence

| Phrase | What the evidence supports | What we will say instead |
|---|---|---|
| **"Identity at the gate, blindness inside the runtime."** | Gate identity is real; runtime controls and hosted telemetry also exist (Microsoft MXC/Agent 365/Defender, Okta Agent Gateway/kill switch, AWS AgentCore Policy, hooks, guardrails, runtime-security vendors) | *"Identity at the gate is not an execution record. Runtime controls and logs exist; portable, offline, recomputable effect evidence is the gap we work on."* |
| **"WAG + Passport = Half a System."** | WAG is call-time workload authorization; Agent Passport is call-time identity/build/delegation; neither specifies observed-effect receipts | *"WAG + Agent Passport are the authorization half. Neither is post-execution proof. They are two standards, not a QAT product."* |
| **"Optional signatures + heavy enterprise SIEM plumbing."** | Audit records are generally unsigned OTel/SIEM/audit logs by design; cryptographic material is used for authorization tokens and model proofs, not effect records | *"Vendor-hosted telemetry and audit trails are not portable signed receipts."* |
| **"Zero post-execution proof once a short-lived token is used."** | Logs, traces and transcripts persist after token expiry; they are hosted/pipeline records, not portable receipts | *"Tokens expire. Logs remain, but they are not portable receipts. After the token, gateway and vendor are gone, can a third party recompute what changed?"* |
| **"Mandatory post-action receipt binding to a WAG token hash or Agent Passport digest + browser-native offline verification."** | A coherent design direction; no such field in WAG/Agent Passport; QAT has only an optional preview hash-only digest binding and no mandatory or validated binding; browser verifier is WIP | *"Proposed next step, not shipped. QAT C1 is partial today — optional preview hash only; we say so before asking anyone else."* |

---

## 7. What would change this page

We will update this page, and say so plainly, if any of these happens:

1. A vendor publishes a signed, offline-verifiable receipt of observed effects (before/after state, effect list, policy verdict, outcome) with a verifier and test vectors.
2. WAG, Agent Passport, NOA/SCITT or MCP adds a binding from authorization context or build identity to observed outcomes.
3. An independent verifier or auditor accepts a vendor's effect receipt, or publishes a comparison that beats QAT's object.
4. A vendor or standards editor sends a primary-source correction to any status, date or capability here.
5. QAT's own gaps close: the full WAG/Agent Passport binding lands (only the optional preview hash binding exists today), an independent verifier reproduces the bundle, an external audit is done, or an anchor/witness ships.

We will not use this page to claim that a named vendor is insecure, that "all competitors are blind", that QAT is "first", "only" or "best", or that any vendor has endorsed, partnered with or evaluated QAT.

**Invitation to correct the record.** If you work on one of these products or standards: open an issue or PR on [Yousofalali/qat](https://github.com/Yousofalali/qat) (or the fork/PR #83 used for the preview) with the primary URL, the date and the exact correction. We will check it against the source, update the research memo and this page together, and record the correction. No @-tags, mass emails or direct messages are needed; a public link is enough. If you already ship the effect receipt we could not find, show us the artifact, verifier/spec and trust model — that is the strongest possible correction.

---

## 8. Key primary sources (all accessed 2026-12-27)

**Authorization and identity**
- WAG article (2026-12-08): https://claude.com/resources/articles/workload-authorization-grant
- `draft-carleton-workload-authz-grant-02` and history (WIMSE adoption 2026-12-22): https://datatracker.ietf.org/doc/draft-carleton-workload-authz-grant/ · https://datatracker.ietf.org/doc/draft-carleton-workload-authz-grant/history/
- Agent Passport `draft-le-agent-passport-03` (2026-12-05): https://datatracker.ietf.org/doc/draft-le-agent-passport/ · https://www.ietf.org/archive/id/draft-le-agent-passport-03.html
- Agent Delegation Receipts `draft-nelson-agent-delegation-receipts-15`: https://datatracker.ietf.org/doc/draft-nelson-agent-delegation-receipts/
- ID-JAG: https://datatracker.ietf.org/doc/draft-ietf-oauth-identity-assertion-authz-grant/ · AAuth WG proposal: https://lists.openid.net/pipermail/openid-specs-council/2026-October/000499.html
- MCP roadmap (2026-08-22): https://blog.modelcontextprotocol.io/posts/mcp-roadmap/

**Evidence, receipts and transparency**
- SCITT RFC 9943: https://www.rfc-editor.org/rfc/rfc9943.html · COSE Receipts RFC 9942: https://www.rfc-editor.org/rfc/rfc9942.html
- NOA action receipts `draft-noa-scitt-ai-agent-receipt-01`: https://datatracker.ietf.org/doc/draft-noa-scitt-ai-agent-receipt/ · https://www.ietf.org/archive/id/draft-noa-scitt-ai-agent-receipt-01.html
- DPoP RFC 9449: https://www.rfc-editor.org/rfc/rfc9449.html
- AAIF 10 projects (2026-10-22): https://www.linuxfoundation.org/press/agentic-ai-foundation-announces-four-new-projects-agent-skills-open-responses-openenv-and-opensandbox
- CoSAI MCP Security v2.0 (updated 2026-08-12): https://www.coalitionforsecureai.org/mcp-security-version-2-0-from-threat-taxonomy-to-a-model-you-can-actually-audit-against/
- C2PA 2.4 (2026-04-01): https://spec.c2pa.org/specifications/specifications/2.4/specs/C2PA_Specification.html

**Vendor primary docs used in the table**
- Anthropic: https://code.claude.com/docs/en/hooks · https://code.claude.com/docs/en/monitoring-usage · https://platform.claude.com/docs/en/managed-agents/overview · https://platform.claude.com/docs/en/release-notes/overview · https://www.anthropic.com/research/progress-on-flashprove
- OpenAI: https://openai.com/index/introducing-workspace-agents-in-chatgpt/ · https://developers.openai.com/api/docs/guides/agent-builder · https://openai.github.io/openai-agents-python/guardrails/ · https://openai.com/index/introducing-dots/
- Microsoft: https://learn.microsoft.com/en-us/microsoft-agent-365/overview · https://learn.microsoft.com/en-us/entra/agent-id/whats-new-agent-id · https://blogs.windows.com/windowsexperience/2026/11/17/microsoft-ignite-2026-building-windows-for-the-next-era-of-work/ · https://github.com/microsoft/ignite26-THR996-your-agent-has-access-now-prove-what-it-did
- Google: https://docs.cloud.google.com/iam/docs/agent-identity-overview?hl=en · https://docs.cloud.google.com/gemini/platform/agents?hl=en
- Okta: https://www.okta.com/newsroom/press-releases/okta-brings-first-class-identity-to-ai-agents-with-agent-sso/ · https://developer.okta.com/docs/release-notes/2026-okta-identity-engine/
- AWS: https://docs.aws.amazon.com/bedrock-agentcore/latest/devguide/what-is-bedrock-agentcore.html · https://aws.amazon.com/blogs/aws/amazon-bedrock-agentcore-adds-quality-evaluations-and-policy-controls-for-deploying-trusted-ai-agents/
- Cloudflare: https://developers.cloudflare.com/changelog/post/2026-08-05-access-user-id-metadata/ · https://blog.cloudflare.com/agents-week-in-review/
- Runtime security: https://witness.ai/blog/introducing-witnessai-agentic-control-one-control-plane-for-every-agent-tool-and-mcp-server/ · https://docs.datadoghq.com/security/ai_guard.md · https://www.crowdstrike.com/en-us/platform/quarterly-falcon-platform-release-highlights/ · https://www.zscaler.com/press/zscaler-unveils-new-innovations-secure-agentic-enterprise

The full list, with retrieval grade and correction notes, is §12 of the research memo.

---

## 9. Confidence

- **High:** WAG adoption/dates and beta status; Agent Passport text/non-goals; Claude Code hook semantics and OTel; Agent 365/Entra/MXC/Windows 365 statuses; Okta release-note dates; AgentCore/Policy; Cloudflare AI Gateway identity controls; Datadog defaults; WitnessAI per-block audit claim; SCITT RFC dates; NOA/Agent Passport/delegation drafts; AAIF project list.
- **Medium:** Zscaler feature detail; CrowdStrike Fall '26 exact status; Google Agent Gateway/Registry GA status; OpenAI dots/Workspace Agents feature granularity; third-party-assurance-level control counts.
- **Low / unverified:** any universal "no vendor offers X"; "Okta Agent Passport" (not found); "Microsoft Windows Agent Gateway/WAG" product naming; QAT browser Lens live state (WIP per brief); 2027 dates beyond the AAuth target and MCP roadmap.

*Corrections welcome; the goal is an accurate map, not a victory lap.*
