# 14 — The big-corp agent-evidence battlefield (late 2026 / 2027 triage)

**Status:** research memo for QAT Aegis · branch `feat/aegis-omega` · **written and accessed 2026-12-27** (America/Chicago).
**Companion public summary:** [docs/BATTLEFIELD.md](../docs/BATTLEFIELD.md).
**Question:** what did large vendors and standards bodies actually ship, preview, announce or leave unproven in agent identity, gateways, runtime security, audit, receipts and supply-chain provenance — and what does that mean for QAT's post-execution proof-of-effect thesis?
**Claim discipline:** [docs/AEGIS_CLAIMS.md](../docs/AEGIS_CLAIMS.md), [docs/FRONTIER_STACK.md](../docs/FRONTIER_STACK.md). This memo records facts about third parties; it does not create a QAT product claim.

> **How to read.** This is a public-source triage, not a hands-on evaluation, benchmark or procurement review. Status labels: **GA**, **beta**, **preview**, **announced** (stated intent, no general availability), **draft** (standards work in progress), **WG-adopted**, **not found** (no public primary doc located on 2026-12-27). "Not found" is not "does not exist"; vendors may ship unpublicised features. Dates are announcement, GA or last-update dates as stated by the source. No 2027 release date is asserted unless a primary source states it.

> **Revision note (2026-12-27, post-merge).** This memo was written and accessed on 2026-12-27 before PR #83 merged and before the optional preview authorization binding landed. Its vendor findings and source claims are unchanged, and the WAG and Agent Passport definitions stand (WAG = IETF Workload Authorization Grant; Agent Passport = `draft-le-agent-passport-03`). Only QAT's self-status has moved: PR #83 was merged into `Yousofalali/qat` main at `d78ad1c`, profile PR #3 merged, and canonical Pages are live at <https://yousofalali.github.io/qat/> (including `aegis.html`, `verify-receipt.html`, `whitepaper.html`, `aegis-attack-range.html`); `verify-receipt.html` is therefore hosted, while `verify.steadywrk.app` still does not resolve. `qat-aegis` now implements an **optional preview hash-only authorization binding** (`qat-aegis.authorization-binding/1`: kind `wag-token`/`agent-passport`, SHA-256 digest, optional unverified `action_id`/`issuer`; covered by receipt id, transaction node and Sijill proof; 14 checks unbound / 15 bound; strict flags `--require-auth-binding --expect-auth-kind --expect-auth-digest`) and has **48 tests** (22 unit + 15 integration + 11 composition). **C1 is now partial, not met:** token/passport validation, DPoP, nonce/expiry, issuer pinning and the full proposed `qat-authorization-binding/1` / receipt-v2 profile remain unimplemented. Sentences below that say C1 fails, that binding is not implemented, or that the browser verifier is WIP are preserved as the pre-revision record; read them with this note.

---

## 0. Executive summary

1. **"WAG" is a specific standard, not a generic gateway.** The Workload Authorization Grant (`draft-carleton-workload-authz-grant`) is an OAuth grant co-authored by engineers from Anthropic, OpenAI, Okta, Defakto and Ping Identity [S7][S9]. It was adopted by the IETF WIMSE working group on **2026-12-22** [S10], and is in public beta in Claude Tag and private beta in Claude Managed Agents [S7][S8]. It is **call-time authorization**: a platform-signed JWT grant gets an agent an access token. It carries no observed-effect evidence, and the draft's own open issues include proof of possession and replay [S9].
2. **"Agent Passport" is also a specific artifact — an individual IETF draft, not an Okta product.** `draft-le-agent-passport-03` (2026-12-05, Redthread Security, intended Standards Track) binds an agent's holder key to a controller origin and a build digest (model, config, tools, code), and adds attenuating delegation receipts and per-request HTTP Message Signatures [S71][S72]. Its non-goals say it **does not prove the agent is actually running the named build** and remote attestation is out of scope [S72]. I could not find any Okta product called "Agent Passport"; Okta's named products are Agent SSO, Cross App Access (XAA), Agent Gateway, Okta for AI Agents and the AI Agent Registry [S40]–[S43].
3. **No named vendor public documentation was found for an offline, third-party-recomputable receipt of observed post-execution effects.** What I found are three different things: (a) call-time identity/authorization (WAG, Agent Passport, Entra Agent ID, Okta Agent SSO, Google Agent Identity); (b) runtime controls (hooks, guardrails, AgentCore Policy, Agent 365/Defender, MXC, CrowdStrike, WitnessAI, Datadog); and (c) vendor- or customer-hosted audit/telemetry (Purview Audit, Cloud Audit Logs, CloudTrail, OTel, SIEM, session transcripts). (c) is evidence-adjacent but is not a portable signed receipt.
4. **"Identity at the gate, blindness inside the runtime" is too broad.** Microsoft now has OS-enforced containment (MXC GA on Windows 11 since October 2026) and Windows 365 for Agents GA (week of 2026-06-01) [S31][S32]; Okta has an Agent Gateway plus a Preview runtime kill switch [S42]; AWS AgentCore Policy intercepts every Gateway tool call before execution [S45]; Anthropic has blocking hooks [S12]; WitnessAI, Datadog, CrowdStrike, Zscaler, Palo Alto, Check Point and SentinelOne sell runtime controls [S52]–[S62]. Vendors are not blind inside the runtime. What remains rare is a **portable, offline-verifiable, recomputable record of the effect**.
5. **The "optional signatures + heavy SIEM plumbing" framing is mechanically wrong.** Most vendors do not offer optional signatures on action evidence; they provide unsigned telemetry and vendor-hosted audit logs by design: Anthropic OTel events exported to a customer SIEM [S11], Okta System Log streamed to SIEM [S43], AWS OTel traces to CloudWatch [S44], Google Cloud Audit Logs [S36], Datadog AI Guard spans retained in Datadog [S53], Microsoft Purview Audit/eDiscovery [S25][S29]. The accurate critique is **"vendor-hosted telemetry, not portable signed evidence"**, not "optional signatures".
6. **Fail-open defaults exist and are documented.** Claude Code hooks allow the action when a hook crashes or times out unless `"onFailure": "block"` (v2.1.295+) is set [S12]. Datadog AI Guard's default is Monitor only; automatic/manual integrations let calls proceed when evaluation is rate-limited [S53]. This makes QAT's default-on/fail-closed requirement (FRONTIER_STACK R8) a real differentiator — on the surface QAT mediates.
7. **The evidence-format layer is crowded.** SCITT RFC 9943 and RFC 9942 were published in June 2026 [S67][S68]. `draft-noa-scitt-ai-agent-receipt-01` (individual draft, 2026-08-15) defines a per-action signed receipt with hash chains, offline verification, SCITT registration and a reference implementation plus four further language verifiers [S69][S70]. It is the closest existing work to "post-execution action receipt" — but it records the issuer's account at the governed boundary and explicitly does not claim that a physical effect occurred [S70]. QAT cannot claim "first" or "only"; its distinction must be **recomputed effect facts**, not the word "receipt".
8. **Where the wedge is real:** QAT's trial-copy → before/after state roots → observed file diff → policy on effects → commit/rollback → recomputable bundle is a different object from a log line, a verdict, or an issuer-asserted receipt. No vendor public doc I found recomputes an effect from state. Where the wedge is not real: identity, authorization, gateways, runtime detection, observability, general-purpose agent coverage, or "no one else has receipts".
9. **QAT's own gaps are real and should stay in the copy:** WAG-token or Agent Passport digest binding is **not implemented**; the browser verifier is a **WIP page per this task's brief** and is excluded from claims here; Aegis is file-content only; the recorder is trusted; there is no TEE, PQC, anchor, independent verifier or external audit; C1 of the WAG+Passport challenge fails today [S1][S2][S4]. *(Revision note: C1 is now **partial** — optional preview hash-only binding; full profile/validation not — and `verify-receipt.html` is hosted on canonical Pages; other limits unchanged.)*
10. **Launch copy needs correction:** define WAG and Agent Passport by their actual drafts; stop redefining WAG as "web/agent gateway"; narrow "blindness"/"zero proof" claims; acknowledge vendors' runtime controls; replace "optional signatures" with "unsigned vendor-hosted telemetry"; mark the Lens WIP; and add a corrections invitation.

---

## 1. Method and limits

- **Sources:** vendor documentation, release notes, security blogs and official press releases; IETF Datatracker and RFC Editor; Linux Foundation/AAIF, OASIS/CoSAI, C2PA, OpenID mailing-list proposals; QAT claim/context docs. No status rests on secondary coverage alone; where a primary page was truncated or navigation-only, the official excerpt is used and labelled `[B]`.
- **Access date:** every URL in §12 was accessed on **2026-12-27**. Pages are live and change; re-check dates and statuses before repeating a capability in launch copy.
- **Retrieval grades:** `[A]` primary page fetched and read in relevant part; `[B]` primary URL fetched but body truncated/navigation-only, or official press release read only via search-index excerpt; `[C]` secondary reporting/analysis; `[Q]` QAT internal document.
- **Hard limits:** no hands-on testing, no customer interviews, no NDA information, no procurement data. Some pages returned only navigation (Okta, Zscaler, Cloudflare blog, Google blog bodies); their facts are drawn from official search excerpts and labelled `[B]`. "Not found" is an absence-of-public-evidence statement, not proof of absence. I did not rely on anonymous posts or rumours; the one "rumour" item (a possible 2027 OpenAI device) is excluded.
- **No 2027 releases are invented.** Where a 2027 signal exists it is labelled: OpenID's AAuth WG proposal targets AAuth Protocol 1.0 in **Q2 2027**, with final **Q1 2028** [S75]; MCP's 2026-08-22 roadmap lists DPoP finalisation, Workload Identity Federation and ID-JAG as next-spec work, without a release date in the post [S79].
- **Source count:** 88 entries in §12 (some entries bundle related pages).

---

## 2. Naming the objects (read this before the matrix)

The words in the brief are overloaded; the triage is only useful if the objects are separated.

| Term | What it actually denotes on 2026-12-27 | What it is not |
|---|---|---|
| **WAG** | Workload Authorization Grant, `draft-carleton-workload-authz-grant-02`; WIMSE WG-adopted 2026-12-22; platform signs a JWT grant naming one workload; the AS returns an access token [S9][S10] | Not a "web/agent gateway". QAT's launch draft currently uses WAG generically for a gateway [S4]; that will collide with the adopted standard. |
| **Agent Passport** | `draft-le-agent-passport-03` (individual, 2026-12-05): JWT binding holder key + controller origin + build digest; delegation receipts; HTTP Message Signatures [S71][S72] | Not an Okta product (not found); not a proof the build actually ran (explicit non-goal) [S72]. Separate projects also use the name (e.g. Agent Passport System, `draft-pidlisnyi-aps`) [S88]. |
| **Delegation / Action Receipts** | Pre-execution authority artifacts. `draft-nelson-agent-delegation-receipts-15` (2026-10-21) signs scope, boundaries, window and instruction hash **before** the agent acts [S73]. Agent Passport's "delegation receipts" are also authority chains [S72] | Not post-execution evidence. The Nelson draft says it is not a control and that verifying what the agent produced is the role of content profiles [S73]. |
| **SCITT / COSE Receipts** | RFC 9943 architecture and RFC 9942 COSE Receipts (June 2026): transparency-service inclusion/consistency/non-inclusion proofs over registered signed statements [S67][S68] | Not a per-action effect receipt, not an agent-specific format, not a guarantee of real-world outcome. |
| **NOA Action Receipt** | `draft-noa-scitt-ai-agent-receipt-01` (individual, 2026-08-15): signed per-action record of what the governed boundary recorded, hash-chained, offline-verifiable, optionally carried as a SCITT Signed Statement [S69][S70] | Not a recomputed state transition; explicitly not proof that a physical effect occurred [S70]. |
| **QAT effect receipt** | Signed `qat-aegis.bundle/1` for one bounded command: before/after tree roots, observed file effects, policy verdict, commit/rollback, Sijill proof; 14-check verifier [S1][S2] | Not a per-call MCP receipt, not identity, not complete coverage, not independently audited, no anchor/witness. |

**Three layers to keep separate in every comparison:**

1. **Call-time authorization** — "may this caller attempt this call, now, under this grant?" (WAG, Agent Passport, Entra Agent ID, Agent SSO, ID-JAG, AgentCore Identity).
2. **Runtime enforcement / telemetry** — "did the tool call, process, network connection or content get allowed, blocked, observed, logged?" (hooks, guardrails, AgentCore Policy, Agent 365/Defender/Purview, MXC, WitnessAI, Datadog, CrowdStrike, etc.).
3. **Post-execution effect evidence** — "what actually changed, under what policy, and can a third party recompute that after the token, gateway and vendor are gone?" (QAT; the narrow class where I found almost no vendor product — but several adjacent standards and open-source projects).

---

## 3. Triage matrix

### 3.1 Frontier labs and cloud platforms

| Vendor / product | Status and date | What it enforces or proves | Verification / evidence model | Gap vs post-execution effect proof |
|---|---|---|---|---|
| **Anthropic** — Workload Authorization Grant (WAG) | Public beta Claude Tag; private beta Claude Managed Agents (2026-12-08); self-hosted Managed Agents beta (2026-12-09) [S7][S8][S14] | Short-lived per-agent credential; platform-signed JWT grant exchanged at an AS for a scoped access token [S7][S9] | OAuth; token issuance; no effect evidence. Draft open issues: bearer assertion, proof-of-possession and replay undecided [S9] | Authorization only. No receipt, no token digest binding to effects. |
| **Anthropic** — Claude Code hooks | Shipped; `PreToolUse` can block, `PostToolUse` observes after success; default fail-open on hook error/timeout unless `onFailure: block` (v2.1.295+) [S12] | Runtime gate on tool calls in Claude Code/IDE/desktop/cloud sessions; user-defined shell, HTTP, MCP or LLM handlers [S12] | Local hook decisions; hook output is not a signed effect receipt; OTel events separate | Enforcement can be fail-closed if configured; evidence remains local/telemetry. No observed file diff or commit state. |
| **Anthropic** — Claude Code / Claude API OTel | Claude Code OTel events (tool_decision, tool_result, prompt/tool correlation, MCP audit) [S11]; API tracing GA out of beta 2026-12-16; MCP client spans incl. `tools/call` [S14] | Telemetry to customer SIEM/OTel backend; identity stamped via Claude apps gateway OIDC [S11] | Unsigned OTel records; retention/correlation depends on backend; not offline-verifiable | Rich telemetry, but no portable signed receipt; a tampered/deleted log is a pipeline problem. |
| **Anthropic** — Claude Managed Agents | Beta (`managed-agents-2026-04-01`); self-hosted available; sessions stateful; not ZDR-eligible except self-hosted [S13] | Managed sandbox/self-hosted harness; permission policies (`auto`/`always_ask`); sessions and event history retained; session viewer [S13][S14] | Vendor-hosted transcripts + Compliance API; per-tool permission evaluation events [S14] | Durable session record, not a signed effect proof; deleting a session deletes it; no before/after state root. |
| **Anthropic** — Compliance API / Security center | Security center out of beta for Claude Enterprise 2026-12-09; local Cowork/Claude Code/Claude in Chrome session transcripts in Compliance API [S14] | Enterprise governance, control posture, activity feed, session/message retrieval [S14] | Compliance Access Key; vendor-hosted; audit of admin actions | Control attestation and transcripts, not an offline receipt of what an action changed. |
| **Anthropic** — Claude in Chrome | GA 2026-08-26; autonomous browser actions with a safety classifier validating each action; permissions [S15] | Browser action gating and safety checks; existing logins; prompt-injection safeguards [S15] | Compliance API can return Chrome session transcripts [S14] | Pre-action classifier and transcript; no signed observed-effect receipt. |
| **Anthropic** — FlashProve | Open-source research prototype released Nov 2026; update Dec 2026; no independent audit; not deployed [S16] | Cryptographic proof that a reply is close to what a committed model would produce; architecture hiding; proof-of-safeguards prototype [S16] | ZK proof; verifier in Lean/Rust/WASM; model-provider recomputation server | Model-output integrity, not agent action or effect evidence. Different trust object entirely. |
| **OpenAI** — Agents SDK guardrails | Shipped; input/output/tool guardrails, tripwires; local function tools and local MCP servers [S23] | Pre/post checks that can tripwire a run; content safety and validation | In-process guardrail result; not a signed record; hosted/built-in tools (computer, shell, apply-patch) do not use the tool-guardrail pipeline per QAT's prior read of the docs [S3] | Partial runtime check, no effect evidence. |
| **OpenAI** — AgentKit / Agent Builder | Agent Builder shut down 2026-11-30; Evals deprecated; ChatKit remains [S21][S22] | Agent-building surface; ChatKit UI | Build-time/workflow tooling | Not an evidence product; the retirement shows the surface is still moving. |
| **OpenAI** — Workspace Agents | GA in Business/Enterprise/Edu; 2026-04-22 [S19] | Shared agents; RBAC; admin permissions/approvals/monitoring; audit logs; Compliance API; admins can pause agents [S19] | Vendor-hosted audit logs and Compliance API; run traces | Hosted audit/monitoring, not portable signed effect evidence. |
| **OpenAI** — Frontier | Announced 2026-02-05; limited customers, expanding [S20] | Enterprise platform to build/deploy/manage agents; shared context, onboarding, permissions and boundaries [S20] | Vendor platform; details limited in accessible page | Platform governance, not an open receipt format. |
| **OpenAI** — dots | Launched 2026-09-29; expert dots in preview [S18] | Always-on consumer agent; expert dots preview with independent identity, IT-configured hardware, action review/approval and enterprise-system integration [S18, search excerpt] | Vendor identity + approvals | Preview; not an offline evidence object. |
| **OpenAI** — Bedrock Managed Agents for OpenAI (with AWS) | Preview; 2026-09-29 [S24] | OpenAI agent harness running in AWS; IAM/SigV4; item/event records; CloudTrail [S24] | Vendor records + CloudTrail; session items durable until deleted | Hosted session record; no signed effect receipt; preview. |
| **Microsoft** — Agent 365 | GA (Commercial) 2026-05-01 [S25][S26] | "Observability platform for AI": registry, ownership/approval, Entra access control, Purview data security/audit, Defender protection and blocking; cost/usage [S25] | Microsoft 365 admin center, Purview Audit/eDiscovery, Defender; vendor-hosted [S25][S29] | Strong governance and audit; not a portable, offline, recomputable effect receipt. Microsoft-hosted Ignite 2026 session THR996 asks "what the logs can prove and what they cannot" [S29]. |
| **Microsoft** — Entra Agent ID | GA; updated 2026-12-09 [S27] | Agent identities, blueprints, conditional access, ID Protection, lifecycle/governance, OBO/autonomous policies; local agent auth preview; CIMD preview [S27] | OAuth/OIDC tokens; Conditional Access; audit logs | Identity/authorization half; no effect evidence. |
| **Microsoft** — MXC (Microsoft Execution Containers) | SDK at Build 2026 (2026-06-02); GA in Windows 11 since October 2026; Windows/Linux/macOS [S30][S31] | OS-enforced per-agent file/network policies; contained environments; Intune policy [S30][S31] | Windows enforcement; no portable receipt | Runtime containment, not proof of what changed. |
| **Microsoft** — Windows 365 for Agents | GA week of 2026-06-01 [S32] | Managed Cloud PC for agent workloads; access/permissions via Agent 365; Intune/Entra [S31][S32] | Entra/Intune/Agent 365 audit | Execution environment + governance; no signed effect bundle. |
| **Google** — Gemini Enterprise Agent Platform | Introduced 2026-04-22; updates 2026-07-30 [S33][S34] | Agent Runtime, Agent Identity, Agent Registry, Agent Gateway; build/scale/govern [S33][S35] | Google Cloud IAM + Audit Logs | Strong identity/gateway/registry; no effect receipt. |
| **Google** — Agent Identity | Available to all per 2026-07-30 post; Agent Identity API in Preview per 2026-09-09 release notes [S34][S38] | SPIFFE-based strongly attested identity per agent; OBO/autonomous; audit logging [S36] | SPIFFE ID + IAM + Cloud Audit Logs; online | Identity at call time; audit log is vendor-hosted. |
| **Google** — Agent Gateway / Agent Registry | Documented; Gateway setup via IAP/Agent Registry [S37]; Registry in Agents overview [S35] | Authenticates/verifies agent, endpoint/server traffic; egress control; registry metadata and capabilities [S35][S37] | Google Cloud controls + logs | Traffic control/registry; not portable evidence. |
| **Google** — Workspace Gemini log events | Documented [S39] | Agent ID/name/product in audit log events | Admin console audit log | Audit log only. |

### 3.2 Identity, cloud and gateway vendors

| Vendor / product | Status and date | What it enforces or proves | Verification / evidence model | Gap vs post-execution effect proof |
|---|---|---|---|---|
| **Okta** — Agent SSO | GA 2026-08-24; included in core SSO [S40] | First-class agent identity; XAA at app connection; short-lived identity-governed tokens instead of static keys [S40] | Okta System Log; SIEM streaming [S43] | Authorization/identity; no effect evidence. |
| **Okta** — Cross App Access (XAA) | GA; external-IdP ID-JAG accepted (Ping, Descope, Oracle, other Okta orgs, any OIDC XAA IdP) [S41] | IdP-mediated agent-to-app authorization; scope set by policy [S41] | OAuth/ID-JAG; System Log | Authorization; no receipt. |
| **Okta** — Agent Gateway / Okta for AI Agents | APIs v2 GA 2026-12-09; XAA for Agent Gateway "GA in Preview" 2026-12-09; runtime kill switch GA in Preview 2026-12-02 [S42] | Gateway fronts MCP/API/A2A resources; XAA token exchange to MCP servers; deactivating an agent stops gateway requests "usually within seconds"; audit trail [S42] | Okta-hosted gateway + System Log→SIEM | Runtime control and audit, not offline evidence; "audit trail for every action" is Okta's claim [S42]. |
| **Okta** — "Agent Passport" | **Not found** in Okta docs/press on 2026-12-27 | — | — | Do not attribute an Agent Passport product to Okta. The passport is an IETF individual draft [S71]. |
| **AWS** — Bedrock AgentCore | GA; components include Harness, Runtime, Gateway, Identity, Policy, Observability, Evaluations, Optimization, Registry, Code Interpreter, Browser, Memory, Payments [S44] | Policy intercepts every Gateway tool call pre-execution (GA 2026-03-03) [S45]; Identity OBO/token exchange; runtime isolation; Registry catalogue [S44] | AgentCore Observability OTel→CloudWatch; Evaluations; CloudTrail for BMA; no offline receipt | Deep runtime/gateway control and telemetry; no signed effect bundle found. |
| **AWS** — Bedrock Managed Agents for OpenAI (BMA) | Preview; 2026-09-29 [S24] | OpenAI Agent API-compatible managed sessions; IAM/SigV4; session role; AgentCore Runtime or self-hosted execution [S24] | CloudTrail + durable session items/events; vendor-hosted | Hosted record; no effect receipt; preview. |
| **Cloudflare** — AI Gateway + Access | Identity-aware controls 2026-08-05; identity-aware AI Gateway open beta; User Insights GA [S46][S47][S48] | Access-protected gateway; verified Access user ID in logs (`cf.user_id`), spend limits, routing, filters [S46] | Cloudflare request logs/metadata; online | Identity at the network edge + logs; not an offline receipt. |
| **Cloudflare** — Wallets / cloudflare.pay | Announced 2026-08-04 [S49][S50] | Stable agent identity linked to a Cloudflare account; agent as delegate; Web Bot Auth keypair becomes human-readable; payments within limits [S49][S50] | Cloudflare-hosted identity/payment rail | Identity/commerce layer; not action-effect evidence. |
| **Cloudflare** — Sandboxes / Outbound Workers | Sandboxes GA; Outbound Workers egress proxy; managed OAuth for Access [S51] | Persistent isolated agent computer; programmable zero-trust egress; credential injection outside untrusted code [S51] | Runtime isolation + proxy controls | Containment/egress, not proof of effects. |
| **Docker** — MCP Gateway | Open-source; current docs [S62] | Containerized MCP servers; `--verify-signatures`, `--log-calls`, `--block-secrets` flags; secret management [S62] | Local logs; optional call logging | Gateway hygiene and local logs; no signed offline receipt documented. |

### 3.3 Runtime-security vendors (representative, not exhaustive)

| Vendor / product | Status and date | What it enforces or proves | Verification / evidence model | Gap vs post-execution effect proof |
|---|---|---|---|---|
| **WitnessAI** — Agentic Control | Available to all customers; 2026-06-17 [S52] | Discovery of agents/MCP/tools; OWASP/CVE risk catalog; org-wide approved-tool policy enforced at the tool boundary; runtime prompt/response protection [S52] | Vendor console; every blocked call writes an audit record naming user, agent, tool, rule [S52] | Enforcement + vendor audit record; not portable/signed/offline. |
| **Datadog** — AI Guard | Shipped; AI Guard for coding agents Preview [S53] | Inline evaluation of prompts/responses/tool calls; ALLOW/DENY; default **Monitor only**, "Block unsafe" opt-in; blocks before the agent acts [S53] | Datadog spans (30-day default retention), signals; SDK/HTTP API; model-based detection [S53] | Runtime guardrail + Datadog-hosted telemetry; default monitor-only; rate-limit can fail open for auto/manual integrations [S53]. |
| **CrowdStrike** — Falcon Guardian (Fall '26 release) | Fall 2026 platform release highlights [S54] | OS-level visibility, endpoint network inspection, agent-level controls, AI gateway; AI Kill Switch terminates malicious agents and prevents re-execution [S54] | Falcon platform telemetry/console | Runtime detection/response; no effect receipt; date not pinned beyond "Fall '26". |
| **Zscaler** — agentic AI security | Announced 2026-12-09 [S55] | Discovery, threat detection, policy enforcement, data protection across endpoints, servers, containers, VMs and cloud [S55, excerpt] | Zscaler platform | Detection/enforcement; press page body not fully retrievable; no receipt. |
| **Palo Alto Networks** — Prisma AIRS + Idira | Idira Agent Identity Security GA with Prisma AIRS 2026-10-22; agreement to acquire Clutch Security announced 2026-12-17 [S56][S57] | Agent identity + privilege control/tracking in Prisma AIRS AI Gateway; runtime security; identity/visibility [S56][S57] | Platform console; identity + policy | Identity/runtime control; no offline effect receipt. |
| **Check Point** — AI Defense Plane + Lakera | AI Defense Plane 2026-03-23 [S58]; Lakera AI Agent Security Early Access 2026-06-01 [S59] | Discovery, posture, runtime control; Agent Behavior Defense (off-task action detector, tool allow/deny) at tool invocation [S58][S59] | Vendor policy engine / Guard API | Runtime enforcement; vendor-side logs; no receipt. |
| **SentinelOne** — Prompt Security | AgentCore integration announced 2026-06-17; available 2026-12-01 [S60][S61] | Runtime guardrails/tool-use validation, third-party guardrails via AgentCore Policy; allow/deny decisions on selected actions [S60] | SentinelOne platform + AgentCore | Runtime guardrails; no effect evidence. |
| **Lasso** — Intent Deputy | Announced [S63] | Behavioral baseline / intent-alignment checks for agent actions | Vendor platform | Detection/behavioral; not receipt. |

---

## 4. Vendor detail

### 4.1 Anthropic

- **Identity/authorization.** WAG is now the clearest artifact: Anthropic + OpenAI + Okta + Defakto + Ping co-author; WIMSE adoption 2026-12-22; public beta in Claude Tag and private beta in Claude Managed Agents; Datadog and PostHog accept WAG at MCP servers, Defakto supports, Okta "is building support" [S7][S9][S10]. Claude in Slack switched to the Claude Tag experience on 2026-08-03 [S17]. Self-hosted Managed Agents WAG in beta 2026-12-09 [S14]. The draft covers workloads acting on their own behalf; on-behalf-of is out of scope, and proof-of-possession/replay remain open issues [S9].
- **Runtime control.** Claude Code hooks are real: `PreToolUse` can block; `PostToolUse` runs after success and cannot undo; `onFailure: block` is opt-in; hooks run in terminal, IDE, Desktop and cloud sessions; admins can restrict to managed hooks [S12]. Claude in Chrome has a per-action safety classifier [S15]. Managed Agents evaluate each tool call (`auto`) or require approval [S14].
- **Evidence/observability.** Claude Code OTel events include `tool_decision`, `tool_result`, hook execution and MCP attribution; default fails are reported but data is unsigned and goes to the configured collector [S11]. Claude API tracing went GA 2026-12-16 and now includes MCP client spans for `initialize`, `tools/list`, `tools/call` [S14]. Compliance API returns transcripts of Cowork, Claude Code, Claude in Chrome and Microsoft 365 sessions and has a Security center with control posture [S14]. That is a serious enterprise audit surface — and it is **vendor-hosted**, not a portable signed effect receipt.
- **Attestation.** The enterprise "attestation" Anthropic shipped is **control posture** (Security center/Compliance API) [S14], not cryptographic attestation of agent effects. FlashProve is a model-inference research prototype [S16], not an action-evidence system.
- **Gap:** no public doc found for a signed, offline, third-party-recomputable record of the file/API/effect a Claude agent produced. WAG does not carry effects. No Agent Passport equivalent from Anthropic.

### 4.2 OpenAI

- **Authorization/identity.** OpenAI co-authors WAG [S9]. Workspace Agents expose RBAC, approvals, audit logs and a Compliance API [S19]. Frontier (limited, 2026-02-05) offers shared context, permissions and boundaries [S20]. dots (2026-09-29) is a consumer/always-on agent; expert dots are in preview with independent identity, IT-configured hardware and action review/approval [S18, excerpt]. I found no OpenAI product called "Agent Passport" or a signed receipt/credential for effects.
- **Runtime.** Agents SDK input/output/tool guardrails and tripwires cover local function tools and local MCP servers [S23]; QAT's earlier read records that hosted/built-in execution tools do not use the tool-guardrail pipeline [S3]. AgentKit's builder/Evals surfaces are being retired (Agent Builder shut down 2026-11-30) [S21][S22], so the developer surface is moving.
- **Evidence.** Workspace Agents audit logs/Compliance API and Bedrock Managed Agents session items/CloudTrail are hosted records [S19][S24]. No export format with signatures/offline verification was found.
- **Dates/status caution:** the English OpenAI pages are short; details for dots and Workspace Agents come from official pages plus excerpted text; treat specific feature granularity as `[B]`.

### 4.3 Microsoft

- **The "gate" layer is mature.** Entra Agent ID is GA with blueprints, conditional access, ID Protection, lifecycle/sponsor workflows, OBO and autonomous-agent policies [S27]. Agent 365 is GA (2026-05-01) as an observability/control plane: registry, ownership, approval, Purview data security/audit, Defender protection/blocking [S25][S26]. Copilot Studio auto-provisions Entra Agent IDs [S28].
- **The "runtime" layer is deeper than the category folklore.** MXC is a cross-platform policy-driven execution layer for agents; GA in Windows 11 since October 2026; Windows/Linux/macOS; OpenAI and Meta are building on it per Microsoft's Ignite post [S30][S31]. Windows 365 for Agents went GA the week of 2026-06-01 [S32]. This directly contradicts a blanket "blindness inside the runtime" claim.
- **The evidence layer is audit/forensics, not receipts.** Purview Audit/eDiscovery and Agent 365 audit records are the source of truth; the Microsoft Ignite 2026 session repo THR996 (hosted in Microsoft's GitHub organization; content owner listed as a Microsoft MVP) reconstructs an incident from `InvokeAgent`, `ExecuteToolBySDK`, `FileAccessed`, `FileCopied`, `SendAs` and warns "what the logs can prove and what they cannot", explicitly not mistaking recorded activity for proof of intent [S29]. That is an honest statement of the same gap QAT points at, from a Microsoft-hosted Ignite session.
- **"WAG" and "Windows gateway" caution.** WAG is not Microsoft's; I found no Microsoft product called "Windows Agent Gateway". Microsoft docs reference an "Agent Gateway" in Dynamics 365 MCP and Azure/Foundry gateway contexts; I could not confirm a standalone product/GA status [not verified]. Microsoft's relevant gateway surface is Azure AI Gateway/Foundry plus Agent 365 governance.

### 4.4 Google

- **Agent Identity** is a native IAM type based on SPIFFE: strongly attested, lifecycle-bound, mapped to the hosting resource URI, usable for MCP servers, cloud resources, endpoints and other agents, with audit logging integration [S36]. The July 30 post says Agent Runtime and Agent Identity are available for everyone; the September 9 release notes say the new Agent Identity API is in Preview and replaces the legacy IAM Connectors API [S34][S38]. Product vs API status should be stated separately.
- **Agent Registry and Agent Gateway**: Registry is a queryable catalogue of Google, third-party and own agents/MCP servers; Agent Gateway authenticates/verifies agent, endpoint and server traffic and handles egress via IAP [S35][S37]. Status of each surface is not uniformly published; do not state "GA" without re-checking.
- **Evidence:** Cloud Audit Logs carry agent identity/actions [S36]; Gemini for Workspace log events include Agent ID/name/product [S39]. No signed, offline effect receipt found.
- **Gemini Enterprise Agent Platform** (introduced 2026-04-22, updated 2026-07-30) is the umbrella; it is not an evidence product [S33][S34].

### 4.5 Okta

- **Actual products:** Agent SSO (GA 2026-08-24; included in core SSO; XAA at the point of connection), Cross App Access/XAA (ID-JAG; external IdPs now accepted), Okta for AI Agents (registry, credentials, resource connections, delegation links, Agent Gateway; APIs v2 GA 2026-12-09), Agent Gateway (MCP/API/A2A; XAA-to-MCP; runtime kill switch GA in Preview 2026-12-02; XAA for Agent Gateway GA in Preview 2026-12-09) [S40]–[S42]. Okta's September 22 press release says it already captures agent events in System Log and streams them to SIEMs, and now extends visibility into the execution path with real-time runtime enforcement [S43].
- **"Agent Passport":** not found. The word appears in unrelated projects (ComputeID AgentPassport, ECZ-ID Agent Passport, Agent Passport System) and in the IETF draft [S71][S88]. Do not attribute it to Okta.
- **WAG:** Okta is a co-author and is "building support" [S7][S9].
- **Gap:** Okta can authorize, gateway, kill and log. Its evidence is System Log/SIEM and gateway telemetry; I found no portable signed receipt of observed effects. "Identity at the gate" understates Okta's runtime controls; "post-execution proof" is still not its object.

### 4.6 AWS

- AgentCore is the broadest agent runtime/gateway suite in the set: Runtime, Gateway, Identity, Policy, Observability, Evaluations, Optimization, Registry, Harness, Browser, Code Interpreter, Memory and Payments [S44]. Policy is GA (2026-03-03) and intercepts **every Gateway tool call before execution** [S45]. Identity supports OBO token exchange and IdP integration [S44].
- Observability is OTel-compatible telemetry to customer stacks; Evaluations and Optimization operate on traces [S44]. BMA adds CloudTrail and durable session items [S24].
- **Gap:** Policy is pre-action enforcement; Observability is traces/metrics; BMA session items are service records. I found no offline effect receipt, no before/after state root, no portable bundle. The "audit intermediate outputs" language in the AgentCore docs is observability, not adversarial evidence [S44].

### 4.7 Cloudflare

- AI Gateway + Access gives identity-aware controls: verified Access user ID in logs/metadata (`cf.user_id`), per-user spend limits, gateway access control, log filtering; identity-aware AI Gateway open beta, User Insights GA [S46][S47][S48].
- Wallets/`cloudflare.pay` give an agent a stable identity tied to a Cloudflare account and human-readable Web Bot Auth keys, plus payment limits [S49][S50]. This is identity/commerce at the edge, not action evidence.
- Sandboxes GA + Outbound Workers provide isolated agent computers and programmable zero-trust egress [S51].
- **Gap:** identity and network control; evidence is Cloudflare logs. No signed offline action receipt found.

### 4.8 Runtime-security vendors

- The segment is real and consolidating: WitnessAI (tool-boundary allow/block, per-block audit record naming user/agent/tool/rule) [S52]; Datadog AI Guard (inline ALLOW/DENY with model-based detectors, 30-day spans, monitor-only default) [S53]; CrowdStrike Falcon Guardian (OS visibility, AI gateway, kill switch) [S54]; Zscaler (discovery, detection, policy enforcement, data protection) [S55]; Palo Alto Prisma AIRS/Idira (agent identity + gateway, acquiring Clutch) [S56][S57]; Check Point AI Defense Plane/Lakera (runtime agent behavior defense) [S58][S59]; SentinelOne Prompt Security (AgentCore integration, Dec 2026) [S60][S61]; Lasso (intent/behavior baselines) [S63]; Docker MCP Gateway (open-source gateway with signature verification, call logging, secret blocking) [S62].
- **Common shape:** enforcement at a boundary (tool call, network, model call, endpoint), detection models, a console, and vendor-held logs/alerts. Some offer export/streaming to SIEM; I found no vendor whose differentiator is a portable, offline-verifiable effect receipt. This is where QAT should integrate/export, not compete on detection breadth.

---

## 5. Standards and consortia

| Artifact | Body / status (date) | What it covers | Post-execution effect evidence? | Gap / note |
|---|---|---|---|---|
| **WAG** `draft-carleton-workload-authz-grant-02` | IETF WIMSE WG-adopted 2026-12-22; -02 dated 2026-11-02 [S9][S10] | Platform-signed JWT grant; AS issues scoped access token; opaque non-reassignable agent ID; no per-agent client registration [S9] | No | Open: PoP, replay, ownership. Bearer assertion; no effects; no token-to-effect binding. |
| **Agent Passport** `draft-le-agent-passport-03` | Individual IETF draft, 2026-12-05, intended Standards Track; not WG-adopted [S71][S72] | Passport JWT (key, controller, build digest); delegation receipts with attenuation; HTTP Message Signatures; status lists; transparency SHOULD [S72] | No | Explicit non-goal: does not prove the build is running; remote attestation out of scope; refusal-record format out of scope; R10 human authorization only at root [S72]. |
| **Agent Delegation Receipts** `draft-nelson-agent-delegation-receipts-15` | Individual IETF draft, 2026-10-21, Informational [S73] | Pre-execution signed authorization: scope, boundaries, window, instruction hash; JWS/COSE; attenuation; revocation registry [S73] | No | "Not a control that stops a malicious operator"; verification of what was produced is left to content profiles [S73]. |
| **SCITT Architecture** RFC 9943 and **COSE Receipts** RFC 9942 | IETF Proposed Standard, June 2026 [S67][S68] | Transparency-service architecture; signed statements; inclusion/consistency/non-inclusion receipts [S67][S68] | No (generic) | Infrastructure for transparency, not agent semantics; a self-signed bundle does not get non-equivocation without a log. |
| **NOA SCITT AI-Agent Action Receipts** `draft-noa-scitt-ai-agent-receipt-01` | Individual IETF draft, Standards Track intended, 2026-08-15; not WG-adopted [S69][S70] | Per-action signed record: agent, principal class, action, risk class, params hash, governance verdict, chain, signature; SCITT Signed Statement envelope; offline verification; checkpoints [S70] | Partial / issuer-record | Reference implementation (Apache-2.0) + "separately implemented verifiers in four further languages" [S70, search excerpt]. Does not claim physical effect; controller-reported outcome and physical completion are separate artifacts; policy replay out of scope [S70]. **Closest existing work to "post-execution receipt"; QAT must differentiate on recomputed state effects.** |
| **Post-hoc accountability architecture** `draft-sato-agent-accountability-refarch-02` | Individual IETF draft, Nov 2026 [S77] | Reference architecture for post-hoc agent accountability; event log; evidence | Architecture only | Not a shipped product; adjacent framing, not a receipt format with effects. |
| **ID-JAG** `draft-ietf-oauth-identity-assertion-authz-grant` | IETF OAuth WG active draft (-04 May 2026, -06 Oct 2026) [S74] | Identity assertion JWT authorization grant; XAA; SSO-like agent-to-app authorization | No | Authorization only; not an RFC; used by Okta XAA. |
| **AAuth** | OpenID Foundation proposal to create Agent Auth WG (Oct 2026); AAuth Protocol 1.0 targeted Q2 2027, final Q1 2028 [S75]; IETF individual draft -08 [S87] | Agent identity, who it acts for, cross-domain authorization | No | Roadmap, not shipped; 2027 signal is a target, not a release. |
| **WIMSE AI-agent applicability** `draft-ni-wimse-ai-agent-identity` | Individual/WIMSE draft [S76] | Dual-identity credential, attestation evidence, agent identity/audit requirements | No | Framework/requirements; not a receipt. |
| **SECDISPATCH "Authorization Evidence for High-Risk Actions"** | Joint survey of PSEA/EP/DRP/ScopeBlind, 2026-06-12 [S78] | Survey of independent authorization-evidence efforts; one-time state, relying-party results, key custody | Adjacent | Survey for discussion, not a standard. Signals IETF interest in evidence, not consensus. |
| **MCP 2026-07-28 + roadmap** | Spec release 2026-07-28; roadmap 2026-08-22 [S79] | Sessions removed; issuer validation/CIMD/enterprise-managed authorization (stable extension); next: DPoP finalisation, Workload Identity Federation, ID-JAG, token exchange [S79] | No | Authorization hardening; no per-call evidence receipt. DPoP is on the roadmap, not a finished core-spec feature as of the roadmap post. |
| **DPoP** RFC 9449 | IETF Proposed Standard (Sept 2024) [S84] | Sender-constrained access tokens; `jkt`/`ath`/proof-of-possession | No | Call-time; a token, not evidence. |
| **RATS** RFC 9334 and **EAT** RFC 9711 | IETF Standards [S85][S86] | Attestation architecture and entity attestation tokens | Attestation evidence | Platform/runtime attestation; not action effect evidence. |
| **CoSAI MCP Security v2.0** | OASIS Open Project / CoSAI whitepaper; v1 approved 2026-01-08; v2.0 updated 2026-08-12 for MCP 2026-07-28; status Draft [S65][S66] | Threat taxonomy + Security Assurance Profiles L1 Sandbox / L2 Internal / L3 Production / L4 Regulated; controls across dimensions [S65] | Guidance; not a receipt | It is a draft whitepaper with assurance levels, not a certifiable standard or an evidence format. |
| **AAIF** | Linux Foundation; 10 hosted projects as of 2026-10-22 [S64] | MCP, A2A, agentgateway, Agent Router, AGENTS.md, goose, Agent Skills, Open Responses, OpenEnv, OpenSandbox [S64] | No | Plumbing/distribution foundation, not an evidence standard. No QAT membership. |
| **C2PA 2.4** | Technical Specification 2.4, 2026-04-01 [S80] | Content credentials for media; assertions, ingredients, manifests | Media provenance | Different object; Anthropic uses C2PA for some generated media [S14]; not an action receipt. |
| **in-toto / SLSA / Sigstore** | in-toto (supply-chain metadata), SLSA v1.2 (2025-11-24), Sigstore (Fulcio/Rekor) [S81]–[S83] | Build provenance, signing, transparency for software artifacts | Software supply chain | Useful as Tool Attestation (Agent Passport cites in-toto) [S72]; QAT itself has no SLSA/Sigstore provenance yet. |
| **Agent Passport System** `draft-pidlisnyi-aps` | Individual IETF draft; separate open-source project [S88] | Authority + permit/deny receipts; commercial gateway | Adjacent | Name collision with `draft-le-agent-passport`; verify which "Agent Passport" a counterparty means. |

---

## 6. What is genuinely unshipped or unproven (source-backed)

Only claims with a source or a clearly-labelled absence-of-evidence:

1. **Portable, offline, third-party-recomputable effect receipts from the named vendors: not found.** The evidence I found is identity/authorization, runtime control, or hosted audit/telemetry. No public vendor doc described a signed bundle containing before/after state, observed effects, policy verdict and commit state that verifies without the vendor. *This is a "not found" finding, not proof of absence.*
2. **WAG itself does not settle proof-of-possession or replay.** The draft lists both as open issues and calls the assertion a bearer credential; on-behalf-of is out of scope [S9]. Any "WAG proves what the agent did" claim is unsupported.
3. **Agent Passport does not prove the build is running.** Build digest is the issuer's assertion; remote attestation is out of scope [S72]. Its transparency log is a SHOULD, and RPs are not required to check inclusion [S72].
4. **NOA action receipts do not prove physical effects.** The draft explicitly separates pre-execution authorization, controller-reported outcome and physical completion, and states a bare receipt cannot establish them [S70]. Its "reference implementation + four further language verifiers" is real implementation work, but not independent evaluation of effect truth.
5. **Vendor audit logs are not portable receipts.** The Microsoft-hosted Ignite 2026 session repo says logs have limits and must not be mistaken for proof of intent [S29]. Anthropic's OTel and Compliance API, Okta's System Log→SIEM, AWS OTel→CloudWatch, Google Cloud Audit Logs, Cloudflare request logs and Datadog spans are all hosted/pipeline records [S11][S14][S42]–[S44][S46][S53].
6. **Fail-open is a documented default in at least two major surfaces.** Claude Code hooks (unless `onFailure: block`) [S12] and Datadog AI Guard monitor-only/rate-limit behaviour [S53]. This is not a universal vendor claim; it is evidence that "default-on, fail-closed" is not the market default.
7. **Model-output proofs are research, not deployed evidence.** FlashProve is an open-source prototype with no independent audit, no deployment, and a "closeness" guarantee rather than token-for-token equality [S16].
8. **2027 is mostly roadmap language.** AAuth's WG proposal targets Q2 2027 for Protocol 1.0 [S75]; MCP's roadmap lists DPoP/WIF/ID-JAG without a date [S79]. I found no announced 2027 GA date for a vendor post-execution effect receipt.
9. **"Receipt" is not a differentiator by itself.** SCITT receipts, COSE receipts, delegation receipts, NOA action receipts, Agent Passport, and PACT/AP2-class payment mandates all use the word [S67]–[S73]. QAT's novelty is the **recomputed effect object**, not the noun.

---

## 7. Testing the five framings against evidence

| Framing | Verdict | Evidence and precise rewording |
|---|---|---|
| **"Identity at the gate, blindness inside the runtime."** | **Partly true; overbroad as written.** | Gate identity is real (WAG, Agent Passport, Entra, Okta, Google). But Microsoft has MXC OS containment + Defender + Purview + Windows 365 for Agents [S25][S27][S30]–[S32]; Okta has Agent Gateway and a kill switch [S42]; AWS Policy intercepts Gateway tool calls [S45]; Anthropic hooks, WitnessAI, Datadog, CrowdStrike and others enforce/observe inside the run [S12][S52][S53][S54]. Better: *"Gateways and identity establish who may call. Runtime controls and logs show some of what happened. What remains rare is a portable, offline, recomputable record of the effect."* |
| **"WAG + Passport = Half a System."** | **Supported as a statement about the authorization/identity half; needs the right names.** | WAG = call-time workload authorization [S9]; Agent Passport = call-time key/controller/build/delegation [S72]. Neither specifies observed-effect receipts; Agent Passport says so explicitly [S72]. But vendors also ship runtime control and hosted audit, so "half a system" must not imply "nothing else exists". Better: *"WAG + Agent Passport are the authorization half. Neither is post-execution proof. They are two different standards, not a QAT product."* |
| **"Optional signatures + heavy enterprise SIEM plumbing."** | **Mechanically inaccurate; the real pattern is unsigned telemetry.** | There are no "optional signatures" on most audit records; they are unsigned OTel/SIEM/audit logs by design [S11][S42][S44][S53]. Cryptographic material is used for authorization tokens (WAG, DPoP) and model proofs (FlashProve), not for effect records. Better: *"Vendor-hosted telemetry, not portable signed evidence."* |
| **"Zero post-execution proof once a short-lived token is used."** | **Overbroad.** | Logs, traces and transcripts persist after token expiry (Purview, CloudTrail, System Log, Compliance API, OTel) [S11][S14][S24][S25][S42]. What is missing is a **portable, signed, offline-recomputable** record, and a binding from the token/authorization to the observed effect. Better: *"Logs remain, but they are not portable receipts. No named vendor doc found an offline, recomputable effect receipt that outlives the token and vendor."* |
| **"Mandatory post-action receipt binding to a WAG token hash or Agent Passport digest + browser-native offline verification."** | **Coherent direction; not implemented by QAT and not mandated by WAG/Passport.** | WAG has no such field/open issue; Agent Passport binds authority, not effects [S9][S72]. QAT's own claim ledger says C1 (authorization-artifact binding) is not implemented [S4]; the brief says the browser verifier is WIP. Treat the whole sentence as **proposal**, not claim. *(Revision note: C1 is now **partial**; see the revision note at the top.)* |

---

## 8. Implications for QAT — where the wedge is real and where it is not

**Real wedge (repeatable only if demonstrated):**
- **Effect-level recomputation.** Before/after tree roots, observed file-content diff, effect root, policy verdict on observed effects, commit/rollback — recomputed by a 14-check native verifier [S1][S2]. None of the vendor docs above describe this object. NOA records the issuer's verdict and hashes; it does not recompute a state transition from before/after trees [S70]. QAT's claim is narrower than "agent evidence" and sharper than "signed log": it is **an effect transaction with a recomputable state delta**.
- **Trial/commit discipline.** Running the action in a copy, diffing real effects, then committing only allowed effects is a different control model from allow/deny at the gateway. It earns its keep for high-impact, reversible file/workspace actions (and eventually other effect classes).
- **Fail-closed + signed at the point of mediation (on mediated surfaces).** Documented vendor defaults lean fail-open/monitor-only in places [S12][S53]; QAT can make default-on evidence a design property — while stating coverage is opt-in and narrow.
- **Offline, pinned-key verification + cross-format verifier.** QAT already verifies QAT, SCITT AIR, AAT and Tracekit formats [S2][S6]. The neutral verifier role is a plausible integration asset (not a moat yet).
- **Neutral custody/jurisdiction (Aqaba) and insurer/audit recourse.** Institutional, not technical; still early (no customers).

**Not a wedge:**
- Identity, authorization, SSO, token issuance, gateways, runtime detection/blocking, prompt-injection/content safety, fleet observability, cost analytics, MCP routing, or "all effects".
- "No one else has receipts" / "first" / "only". NOA action receipts, SCITT transparency receipts, delegation receipts and Agent Passport exist [S67]–[S73]; the Nelson draft also surveys PACT/AP2 payment-mandate work [S73]. Claim the object, not the word.
- "We cover the whole runtime." Aegis is file-content only; the proxy sees only routed calls; recorder trust remains [S1][S2].
- A generic "WAG + Passport challenge" that asks vendors to bind a WAG token hash if QAT itself has not done it. It is fine as a **co-development challenge** if QAT states C1 fails, but it is not yet a differentiator. *(Revision note: C1 is now **partial** via the optional preview hash-only binding; the gap critique stands for the full requirement.)*

**Strategic read:** QAT should position as the **effect-evidence sidecar for mediated actions**, compatible with WAG/Agent Passport/ID-JAG at the authorization layer and with AgentCore/agentgateway/Docker/guardrail consoles at the runtime layer. The nearest competing *standard* is NOA/SCITT action receipts; the nearest competing *products* are runtime-security consoles with hosted audit. QAT's only defensible technical distinction is recomputed observed effects under a bounded trial/commit transaction, with offline verification; its defensible institutional distinction (neutral custody, recourse) is unproven until a design partner accepts it.

**Falsifiers to watch:** a vendor or NOA/SCITT profile shipping before/after state-diff recomputation; a gateway embedding an evidence receipt; a WAG/Agent Passport extension binding token/build digests to observed outcomes; an independent verifier or auditor accepting a vendor receipt; design partners saying hosted audit is sufficient.

---

## 9. Claims QAT can and cannot make

### 9.1 Can make now (sourced)

| Claim | Basis |
|---|---|
| WAG is a real, WIMSE-adopted OAuth grant (adopted 2026-12-22), co-authored by Anthropic, OpenAI, Okta, Defakto and Ping; public beta in Claude Tag, private beta in Claude Managed Agents | [S7]–[S10] |
| Agent Passport is an individual IETF draft (2026-12-05) binding key, controller and build, with delegation receipts; it does not prove the build actually runs | [S71][S72] |
| No named vendor public doc found for an offline, third-party-recomputable post-execution effect receipt; vendors commonly provide runtime controls plus hosted audit/telemetry | `not found` + [S11][S14][S25][S42][S44][S53] |
| Microsoft Agent 365 is GA (2026-05-01); Entra Agent ID is GA; MXC is GA in Windows 11 since October 2026; Windows 365 for Agents GA week of 2026-06-01 | [S25][S27][S31][S32] |
| Okta Agent SSO GA 2026-08-24; Agent Gateway/kill switch Preview Dec 2026; XAA external IdP support | [S40]–[S42] |
| AWS AgentCore Policy GA 2026-03-03 intercepts Gateway tool calls pre-execution | [S45] |
| SCITT RFC 9943/9942 published June 2026; NOA action-receipt draft-01 (Aug 2026) has a reference implementation and multi-language verifiers but does not claim physical effects | [S67]–[S70] |
| QAT Aegis produces a signed receipt for a bounded command's regular-file effects, verifiable offline with 14 checks; files only, recorder trusted, self-consistent unless key pinned | [S1][S2] |
| QAT's own WAG/Passport binding, cross-call chain, anchor, TEE/PQC, independent audit and published packages are not implemented | [S1][S2][S4] *(Revision note: the binding is now **partial** via the optional preview hash-only commitment; cross-call chain, anchor, TEE/PQC, independent audit and published packages remain unimplemented.)* |

### 9.2 Cannot make (or must qualify)

| Claim | Why not |
|---|---|
| "All competitors are blind inside the runtime." | Microsoft, Okta, AWS, Anthropic, CrowdStrike, WitnessAI, Datadog and others ship runtime controls/telemetry [S12][S25][S30][S42][S44][S45][S52]–[S54]. |
| "No one else has receipts." | SCITT transparency receipts, NOA action receipts, delegation receipts and Agent Passport exist; the Nelson draft also surveys PACT/AP2 payment-mandate work [S67]–[S73]. |
| "First / only / category-defining." | Not established; no head-to-head or independent evaluation. |
| "Okta Agent Passport" or "Microsoft WAG/Windows Agent Gateway" as products. | Not found; WAG is an IETF grant; Agent Passport an IETF draft; Microsoft's gateway naming is inconsistent in public docs [S71][S9][not verified]. |
| "Zero post-execution proof." | Logs/transcripts persist; the precise claim is lack of portable, signed, recomputable effect evidence [S11][S14][S24][S42]. |
| "Vendors rely on optional signatures." | Their audit records are generally unsigned telemetry; the critique should be "hosted telemetry, not signed receipts" [S11][S42][S44][S53]. |
| "QAT binds a WAG token hash or Agent Passport digest." | Not implemented; C1 fails today [S4]. *(Revision note: C1 is now **partial** — an optional preview hash-only binding is implemented; this remains not met for validation/full profile.)* |
| "QAT's browser Lens verifies offline today." | Brief states it is a WIP page; not independently verified here. Exclude from launch claims until checked [task brief]. |
| "QAT is production-ready / enterprise-ready / audited / a standard / SCITT-conformant." | Explicitly not claimed [S1][S2]. |
| "This or that vendor will ship X in 2027." | Only AAuth Q2 2027 target and MCP roadmap items are sourced; no vendor effect-receipt date exists [S75][S79]. |

---

## 10. Questions for design partners

1. After an agent run, what do you actually need: a vendor audit export, a SIEM query, or a signed bundle a third party can verify offline?
2. Which effects matter (workspace files, API mutations, payments, emails, browser actions), and which of them can be observed and rolled back?
3. What would you pin out of band: WAG issuer keys, Agent Passport build digest, gateway decision hash, recorder key?
4. Is SIEM retention/ingest acceptable, or must the evidence outlive the vendor, the gateway and the token?
5. Who is the relying party — auditor, insurer, counterparty, regulator, internal risk — and what would they accept in a dispute?
6. Would you run high-impact actions in a trial copy and commit only allowed effects, or is post-hoc review the only realistic mode?
7. Can you share redacted WAG/Agent Passport headers or gateway audit exports for an interop test?
8. What false-block / latency cost is acceptable for fail-closed evidence on mediated actions?
9. Which authorization mechanism are you actually deploying in 2027: XAA/ID-JAG, WAG, Entra Agent ID, SPIFFE, or static keys?
10. What would make you say a third-party verifier is independent enough to trust?

---

## 11. Recommended launch-copy changes

| Current copy | Problem | Proposed replacement |
|---|---|---|
| "WAG" used generically for a "web/agent gateway" [S4] | Collides with the adopted IETF Workload Authorization Grant; factually confusing. | "Workload Authorization Grant (WAG), the IETF WIMSE-adopted OAuth grant co-authored by engineers from Anthropic, OpenAI, Okta, Defakto and Ping Identity [link]. 'Passport' means the Agent Passport draft [link] — not a QAT or Okta product." |
| "WAG + Passport = Half a System" | Good framing, wrong nouns if undefined; can sound like vendors have only two products. | "WAG + Agent Passport are the authorization half. Neither is post-execution proof. Show us the receipt of observed effects. (WAG and Agent Passport are standards, not QAT products.)" |
| "Identity at the gate, blindness inside the runtime." | Overbroad; contradicted by MXC, Agent 365/Defender, Okta Agent Gateway, AWS Policy, hooks and runtime-security vendors. | "Identity at the gate is not an execution record. Runtime controls and logs exist; portable, offline, recomputable effect evidence is the gap we work on." |
| "Optional signatures + heavy enterprise SIEM plumbing." | No vendor offers "optional signatures" on action evidence; they use unsigned telemetry by design. | "Vendor-hosted telemetry and audit trails (OTel, SIEM, Purview, CloudTrail, Cloud Audit Logs) are not portable signed receipts." |
| "Zero post-execution proof once a short-lived token is used." | Logs/transcripts remain after expiry; "zero" invites easy rebuttal. | "Tokens expire. Logs remain, but they are not portable receipts. After the token, gateway and vendor are gone, can a third party recompute what changed?" |
| Any claim that the challenge has been accepted, or that vendors were contacted. | Not true; no contact made. | Keep: "No one has been contacted; no claim is made about any product; corrections welcome with primary sources." |
| "QAT's browser Lens verifies offline." | Brief says WIP; claims doc and brief conflict. | Remove from launch copy until independently verified; say "in-tree native verifier; browser verification WIP". |
| Implied "no one else has receipts." | NOA/SCITT/delegation receipts exist. | "Receipts exist in several forms. What is rare is a receipt of recomputed observed effects — before/after state, policy, commit — verified offline." |
| "Zero post-execution proof" applied to Okta/Microsoft/AWS by name. | Unfair and inaccurate; they ship audit/control. | "They have authorization, runtime control and audit. We are asking a narrower question: is there an offline, recomputable effect receipt?" |
| QAT's own C1 gap buried. | Self-serving challenge loses credibility. | Lead with "QAT C1 (WAG/Passport binding) is not implemented; here is the object we do have and its file-only limits." *(Revision note: QAT's C1 is now **partial** — optional preview hash-only binding; the instruction to lead with the gap still applies.)* |

Also update the category map's evidence-standard rows: cite NOA/Agent Passport/WAG explicitly; distinguish pre-execution authorization receipts from effect receipts; and note Microsoft/Okta/AWS runtime layers so "blindness" is not overstated.

---

## 12. Source list (accessed 2026-12-27)

Retrieval grades: **A** full primary page read in relevant part; **B** primary URL fetched but body truncated/nav-only, or official excerpt; **C** secondary; **Q** QAT internal.

**QAT context**
- S1 [A/Q] [docs/AEGIS_CLAIMS.md](../docs/AEGIS_CLAIMS.md)
- S2 [A/Q] [docs/FRONTIER_STACK.md](../docs/FRONTIER_STACK.md)
- S3 [A/Q] [docs/launch/LAUNCH_MECHANICS.md](../docs/launch/LAUNCH_MECHANICS.md)
- S4 [A/Q] [docs/launch/WAG_PASSPORT_CHALLENGE.md](../docs/launch/WAG_PASSPORT_CHALLENGE.md)
- S5 [A/Q] [docs/ECOSYSTEM.md](../docs/ECOSYSTEM.md)
- S6 [A/Q] [research/06-strategy-and-moat.md](06-strategy-and-moat.md)

**Anthropic**
- S7 [A] Workload Authorization Grant (2026-12-08) — https://claude.com/resources/articles/workload-authorization-grant
- S8 [A] WAG beta changelog (2026-12-08) — https://claude.com/changelog/workload-authorization-grant-beta
- S9 [A] `draft-carleton-workload-authz-grant-02` — https://datatracker.ietf.org/doc/draft-carleton-workload-authz-grant/
- S10 [A] WAG history (WG adoption 2026-12-22) — https://datatracker.ietf.org/doc/draft-carleton-workload-authz-grant/history/
- S11 [A] Claude Code monitoring/OTel — https://code.claude.com/docs/en/monitoring-usage
- S12 [A] Claude Code hooks reference — https://code.claude.com/docs/en/hooks
- S13 [A] Claude Managed Agents overview (beta) — https://platform.claude.com/docs/en/managed-agents/overview
- S14 [A] Claude Platform release notes (2026-12-09 Security center; 2026-12-16 OTel; 2026-12-09 WAG self-hosted; 2026-09-10 permission policies) — https://platform.claude.com/docs/en/release-notes/overview
- S15 [A/B] Claude in Chrome GA (2026-08-26) — https://claude.com/resources/articles/claude-in-chrome-generally-available
- S16 [A] Progress on FlashProve (Dec 2026; initial Nov 2026) — https://www.anthropic.com/research/progress-on-flashprove
- S17 [B] What is Claude Tag? (switch 2026-08-03) — https://support.claude.com/en/articles/15594475-what-is-claude-tag

**OpenAI**
- S18 [B] Introducing dots (2026-09-29) — https://openai.com/index/introducing-dots/
- S19 [A/B] Workspace agents in ChatGPT (2026-04-22) — https://openai.com/index/introducing-workspace-agents-in-chatgpt/
- S20 [A/B] Introducing OpenAI Frontier (2026-02-05) — https://openai.com/index/introducing-openai-frontier/
- S21 [A] Agent Builder retirement (shutdown 2026-11-30) — https://developers.openai.com/api/docs/guides/agent-builder
- S22 [A/B] Introducing AgentKit (Agent Builder/Evals deprecation note) — https://openai.com/index/introducing-agentkit/
- S23 [A] OpenAI Agents SDK guardrails — https://openai.github.io/openai-agents-python/guardrails/
- S24 [A] Bedrock Managed Agents for OpenAI (preview) — https://docs.aws.amazon.com/bedrock/latest/userguide/bedrock-managed-agents-openai.html

**Microsoft**
- S25 [A] Microsoft Agent 365 overview — https://learn.microsoft.com/en-us/microsoft-agent-365/overview
- S26 [B] Agent 365 GA announcement (2026-05-01; linked from S25) — https://www.microsoft.com/security/blog/2026/05/01/microsoft-agent-365-now-generally-available-expands-capabilities-and-integrations/
- S27 [A] What's new in Entra Agent ID (updated 2026-12-09) — https://learn.microsoft.com/en-us/entra/agent-id/whats-new-agent-id
- S28 [A] Copilot Studio agent identities (updated 2026-11-13) — https://learn.microsoft.com/en-us/microsoft-copilot-studio/govern-agents-identities-overview
- S29 [A] Ignite 2026 THR996 session repo, "Your Agent Has Access. Now Prove What It Did." — https://github.com/microsoft/ignite26-THR996-your-agent-has-access-now-prove-what-it-did
- S30 [B] Windows platform security for AI agents / MXC SDK (2026-06-02) — https://blogs.windows.com/windowsdeveloper/2026/06/02/windows-platform-security-for-ai-agents/
- S31 [B] Ignite 2026: Building Windows for the next era of work (MXC GA since October; 2026-11-17) — https://blogs.windows.com/windowsexperience/2026/11/17/microsoft-ignite-2026-building-windows-for-the-next-era-of-work/
- S32 [B] What's new in Windows 365 for Agents (GA week of 2026-06-01) — https://learn.microsoft.com/en-us/windows-365/agents/whats-new

**Google**
- S33 [B] Introducing Gemini Enterprise Agent Platform (2026-04-22) — https://cloud.google.com/blog/products/ai-machine-learning/introducing-gemini-enterprise-agent-platform
- S34 [B] What's new in Gemini Enterprise Agent Platform (2026-07-30) — https://cloud.google.com/blog/products/ai-machine-learning/whats-new-in-gemini-enterprise-agent-platform
- S35 [A] Agents overview (Gemini platform docs) — https://docs.cloud.google.com/gemini/platform/agents?hl=en
- S36 [A] Agent Identity overview — https://docs.cloud.google.com/iam/docs/agent-identity-overview?hl=en
- S37 [A] Set up Agent Gateway — https://docs.cloud.google.com/gemini-enterprise-agent-platform/govern/gateways/set-up-agent-gateway?hl=en
- S38 [B] Gemini Enterprise Agent Platform release notes (Agent Identity API Preview, 2026-09-09) — https://docs.cloud.google.com/gemini-enterprise-agent-platform/release-notes
- S39 [B] Gemini for Workspace log events — https://knowledge.workspace.google.com/admin/reports/gemini-for-workspace-log-events?hl=en

**Okta**
- S40 [B] Okta brings first-class identity to AI agents with Agent SSO (GA 2026-08-24) — https://www.okta.com/newsroom/press-releases/okta-brings-first-class-identity-to-ai-agents-with-agent-sso/
- S41 [A/B] Secure AI agents in Okta from any XAA-supported IdP — https://www.okta.com/blog/product-innovation/secure-ai-agents-okta-xaa/
- S42 [A] Okta Identity Engine API release notes 2026 (kill switch 2026-12-02; XAA for Agent Gateway 2026-12-09; v2 APIs; resource indicators) — https://developer.okta.com/docs/release-notes/2026-okta-identity-engine/
- S43 [B] New Okta for AI Agents innovations (2026-09-22) — https://www.okta.com/en-au/newsroom/press-releases/ai-innovations-oktane-2026/

**AWS**
- S44 [A] Amazon Bedrock AgentCore overview — https://docs.aws.amazon.com/bedrock-agentcore/latest/devguide/what-is-bedrock-agentcore.html
- S45 [B] AgentCore quality evaluations and policy controls (Policy GA 2026-03-03) — https://aws.amazon.com/blogs/aws/amazon-bedrock-agentcore-adds-quality-evaluations-and-policy-controls-for-deploying-trusted-ai-agents/

**Cloudflare**
- S46 [A] Identity-aware controls in AI Gateway (2026-08-05) — https://developers.cloudflare.com/changelog/post/2026-08-05-access-user-id-metadata/
- S47 [B] Catching rogue AI behavior with identity-aware analytics — https://blog.cloudflare.com/identity-aware-ai-gateway/
- S48 [B] Cloudflare Gives Companies Full Visibility to Audit & Analyze AI Use (2026-08-05) — https://www.cloudflare.com/press/press-releases/2026/cloudflare-gives-companies-full-visibility-to-audit-and-analyze-ai-use/
- S49 [A/B] Cloudflare Gives AI Agents an Identity and a Wallet (2026-08-04) — https://www.cloudflare.com/press/press-releases/2026/cloudflare-gives-ai-agents-an-identity-and-a-wallet/
- S50 [B] Announcing Cloudflare Wallets — https://blog.cloudflare.com/wallets/
- S51 [B] Agents Week 2026 in review (Sandboxes GA, outbound workers) — https://blog.cloudflare.com/agents-week-in-review/

**Runtime-security vendors**
- S52 [A] WitnessAI Agentic Control (2026-06-17) — https://witness.ai/blog/introducing-witnessai-agentic-control-one-control-plane-for-every-agent-tool-and-mcp-server/
- S53 [A] Datadog AI Guard docs — https://docs.datadoghq.com/security/ai_guard.md
- S54 [B] CrowdStrike quarterly Falcon platform release highlights (Fall '26) — https://www.crowdstrike.com/en-us/platform/quarterly-falcon-platform-release-highlights/
- S55 [B] Zscaler Unveils New Innovations to Secure the Agentic Enterprise (2026-12-09) — https://www.zscaler.com/press/zscaler-unveils-new-innovations-secure-agentic-enterprise
- S56 [B] Idira Agent Identity Security now GA for Prisma AIRS (2026-10-22) — https://origin-researchcenter.paloaltonetworks.com/blog/identity-security/idira-agent-identity-security-now-ga-for-prisma-airs/
- S57 [B] Palo Alto Networks to acquire Clutch Security (2026-12-17) — https://www2.paloaltonetworks.com/blog/ai-security/prisma-airs-clutch-security/
- S58 [B] Check Point launches AI Defense Plane (2026-03-23) — https://www.checkpoint.com/press-releases/check-point-launches-ai-defense-plane-to-secure-the-agentic-enterprise-at-scale/
- S59 [A/B] Lakera changelog: AI Agent Security Early Access (2026-06-01) — https://docs.lakera.ai/changelog/2026-06-01.md
- S60 [B] SentinelOne brings AI security guardrails to AgentCore (2026-12-01) — https://www.sentinelone.com/press/sentinelone-brings-ai-security-guardrails-to-agents-on-amazon-bedrock-agentcore/
- S61 [B] SentinelOne AgentCore integration announcement (2026-06-17) — https://www.sentinelone.com/fr/press/sentinelone-announces-ai-security-integration-with-amazon-bedrock-agentcore-to-deliver-runtime-guardrails-for-ai-agents/
- S62 [B] Docker MCP Gateway: unified, secure infrastructure for agentic AI — https://www.docker.com/blog/docker-mcp-gateway-secure-infrastructure-for-agentic-ai/
- S63 [B] Lasso Intent Security: behavioral protection for agentic AI — https://www.lasso.security/blog/intent-security-behavioral-for-agentic-ai

**Standards and consortia**
- S64 [A] Linux Foundation: AAIF announces four new projects (2026-10-22) — https://www.linuxfoundation.org/press/agentic-ai-foundation-announces-four-new-projects-agent-skills-open-responses-openenv-and-opensandbox
- S65 [B] CoSAI: MCP Security v2.0 (published 2026-08-12) — https://www.coalitionforsecureai.org/mcp-security-version-2-0-from-threat-taxonomy-to-a-model-you-can-actually-audit-against/
- S66 [B] CoSAI MCP Security Whitepaper V2 PR, merged 2026-08-12 — https://github.com/cosai-oasis/ws4-secure-design-agentic-systems/pull/141
- S67 [A/B] RFC 9943, SCITT architecture (June 2026) — https://www.rfc-editor.org/rfc/rfc9943.html
- S68 [B] RFC 9942, COSE Receipts (June 2026) — https://www.rfc-editor.org/rfc/rfc9942.html
- S69 [A] `draft-noa-scitt-ai-agent-receipt-01` — https://datatracker.ietf.org/doc/draft-noa-scitt-ai-agent-receipt/
- S70 [A] SCITT Profile for AI-Agent Action Receipts, full text — https://www.ietf.org/archive/id/draft-noa-scitt-ai-agent-receipt-01.html
- S71 [A] `draft-le-agent-passport-03` — https://datatracker.ietf.org/doc/draft-le-agent-passport/
- S72 [A] Agent Passports and Delegation Receipts, full text — https://www.ietf.org/archive/id/draft-le-agent-passport-03.html
- S73 [A] `draft-nelson-agent-delegation-receipts-15` — https://datatracker.ietf.org/doc/draft-nelson-agent-delegation-receipts/
- S74 [B] `draft-ietf-oauth-identity-assertion-authz-grant` (ID-JAG) — https://datatracker.ietf.org/doc/draft-ietf-oauth-identity-assertion-authz-grant/
- S75 [B] OpenID: proposal to create Agent Auth (AAuth) WG; 1.0 Q2 2027 target — https://lists.openid.net/pipermail/openid-specs-council/2026-October/000499.html
- S76 [B] `draft-ni-wimse-ai-agent-identity` — https://datatracker.ietf.org/doc/draft-ni-wimse-ai-agent-identity/
- S77 [B] `draft-sato-agent-accountability-refarch` — https://datatracker.ietf.org/doc/draft-sato-agent-accountability-refarch/
- S78 [B] SECDISPATCH: Authorization Evidence for High-Risk Actions (2026-06-12) — https://datatracker.ietf.org/meeting/126/materials/slides-126-dispatch-authorization-evidence-for-high-risk-actions-00
- S79 [A] The New MCP Roadmap (2026-08-22) — https://blog.modelcontextprotocol.io/posts/mcp-roadmap/
- S80 [B] C2PA Technical Specification 2.4 (2026-04-01) — https://spec.c2pa.org/specifications/specifications/2.4/specs/C2PA_Specification.html
- S81 [B] SLSA v1.2 announcement (2025-11-24) — https://slsa.dev/blog
- S82 [B] in-toto — https://in-toto.io/
- S83 [B] Sigstore overview — https://docs.sigstore.dev/about/overview/
- S84 [B] RFC 9449, DPoP — https://www.rfc-editor.org/rfc/rfc9449.html
- S85 [B] RFC 9711, EAT — https://www.rfc-editor.org/rfc/rfc9711.html
- S86 [B] RFC 9334, RATS architecture — https://www.rfc-editor.org/rfc/rfc9334.html
- S87 [B] `draft-hardt-oauth-aauth-protocol-08` — https://datatracker.ietf.org/doc/draft-hardt-oauth-aauth-protocol/
- S88 [B] `draft-pidlisnyi-aps` (Agent Passport System; name collision) — https://datatracker.ietf.org/doc/draft-pidlisnyi-aps/

---

## 13. Confidence and corrections

- **High confidence:** WAG text/adoption and beta status; Agent Passport text and non-goals; Claude Code hook semantics and OTel events; Agent 365/Entra/MXC/Windows 365 status; Okta release-note dates; AgentCore component list and Policy GA; Cloudflare AI Gateway identity controls; Datadog AI Guard defaults; WitnessAI audit-record claim; SCITT RFC dates; NOA/Agent Passport/delegation-receipt drafts; AAIF project list; CoSAI v2 update.
- **Medium confidence:** Zscaler Dec 9 feature details (page body not retrievable); CrowdStrike Fall '26 exact status/date; Google Agent Gateway/Registry GA status; OpenAI dots details and Workspace Agents audit feature granularity; Palo Alto/Check Point details from official pages plus excerpts; CoSAI assurance-level control counts (from a third-party implementation, not counted as primary).
- **Low / unverified:** any "no vendor offers X" universal; "Okta Agent Passport" (not found); "Microsoft Windows Agent Gateway/WAG" product naming; QAT browser Lens live state (brief says WIP); 2027 dates other than the AAuth target and MCP roadmap.
- **Corrections:** if a vendor or standards editor has a primary URL that contradicts an item, correct this memo and the public summary together; do not silently keep the old line in launch copy. This memo makes no claim of product testing, endorsement, partnership or competition results.
