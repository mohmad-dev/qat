# Repo hunt and competitive teardown

**Date:** 2026-12-27 (Aqaba) / 2026-12-26 US Central · **Scope:** the six named repositories, the supplied Trendshift list, and `codecrafters-io/build-your-own-x`.

This is an evidence-first teardown. Stars and descriptions were read from GitHub on the date above; architectural claims were checked against READMEs and, where useful, linked docs. Nothing here is copied code. Licences were checked before recommending any reuse.

## 1. What these projects actually are

| Project | Licence / pull | What it is | Why QAT cannot simply "out-feature" it |
|---|---|---|---|
| [LiteLoaderCC](https://github.com/LiteLoaderCC/LiteloaderCC) | AGPL-3.0 + No-Claude addendum; 117★, 19 forks | Plugin framework that injects into Claude Desktop; built-in plugin panel and Anti Check privacy inspector | It already owns the "local plugin panel for Claude" UX. Its licence and injection approach make code reuse both legally and operationally wrong for QAT. |
| [Busbar](https://github.com/GetBusbar/busbar) | Apache-2.0; 357★, 28 forks | Self-hosted Rust execution boundary for six model wire protocols, MCP tools and A2A agents; plugin ABI, hooks, virtual keys, budgets, failover, audit | It is months ahead on gateway surface, performance (73 µs p50, 67,837 req/s), 2,000+ tests, SLSA L2, signed plugin loading and deployment packaging. Competing head-on would be a distraction. |
| [bloodshot](https://github.com/anomalyco/bloodshot) | MIT; 2,944★, 120 forks | Code-first film studio in Blood: pure frame function, deterministic path tracing, audio master, CPU verification, distributed frames, frame-hash proofs | It is not a security product. It is a masterclass in deterministic proof and a possible production tool for a launch film. |
| [Decepticon](https://github.com/BitterSecurity/Decepticon) | Apache-2.0; 24,489★, 4,200 forks | Autonomous red-team agent with 16 specialists, OPPLAN, machine-enforced RoE, sandbox network, knowledge graph, MCP server and XBOW benchmark claims (102/104) | It dominates offensive breadth and community. QAT should not build another kill-chain agent; it should make findings and actions verifiable. |
| [reverse-api-engineer](https://github.com/kalil0321/reverse-api-engineer) | MIT; 12,905★, 1,187 forks | Browser capture → typed API client/CLI/MCP server in 10 languages; isolated local mode; report schema; agent-mode | It is the best distribution into "turn any site into an API". Its generated clients and MCP servers are precisely the untrusted code QAT should gate and prove. |
| [auralis](https://github.com/auralis-project/auralis) | MIT (data licences separate); 142★ | Hybrid wave/ray-tracing acoustics engine | No direct fit for agent trust. Forcing it into QAT would be buzzword inflation. Only plausible use is spatial sound for a launch film/installation. |
| [build-your-own-x](https://github.com/codecrafters-io/build-your-own-x) | Educational list; 50 KB README | Curated "build your own X" tutorials | Not a competitor: a contributor acquisition channel. Its format rewards a concrete tutorial with runnable code. |
| [ECC](https://github.com/affaan-m/ECC) | MIT; 329,766★ | Agent-harness "operating system": 72 agents, 329 skills, hooks, memory, AgentShield scanning, multi-harness installers | Enormous distribution and skill ecosystem. QAT cannot beat its catalogue; it can be the runtime proof/guard companion inside it. |
| [Agent-Reach](https://github.com/Panniantong/Agent-Reach) | MIT; 125,157★ | One-command internet reach for agents across 14 channels (GitHub, YouTube, Reddit, X, Bilibili, Xiaohongshu, …) | It owns the "agent eyes" layer. Every fetched page is an untrusted instruction carrier; QAT can be the proof/guard layer for web-triggered actions. |
| [T3 Code](https://github.com/pingdotgg/t3code) | MIT (code; trademark policy); 113,350★ | Open-source control plane for coding agents across desktop/web/phone, with worktrees and approvals | Huge harness distribution. QAT should be a skill/MCP tool/evidence sink rather than a UI competitor. |
| [Pane](https://github.com/greenfield-inc/Pane) | AGPL-3.0; 773★ | Agent manager with worktrees, approvals/notify, secrets, browser/devices, MCP tools | Owns agent-manager UX. Interop through MCP/CLI; no code reuse because of AGPL. |
| [Bifrost](https://github.com/maximhq/bifrost) | Go; 10,693★ | AI gateway: LLM/MCP/agent gateway, routing, budgets, caching | Another gateway integration target, not a QAT clone target. |
| [agent-sprite-forge](https://github.com/0x0funky/agent-sprite-forge) | Python; 8,043★ | Agent skills for 2D game art/assets | Useful for launch art/mascot, not trust infrastructure. |
| [Horizon](https://github.com/Thysrael/Horizon) | Python; 19,615★ | Personal AI news radar | Useful for press/mention monitoring, not core. |

Trendshift's own page does not publish a stable public ranking API in the fetched HTML; it advertises Busbar and Bifrost as featured placements. The six named repositories plus the additional list above are the material set.

## 2. The real gap in each adjacent category

### 2.1 Gateways (Busbar, Bifrost, LiteLLM and friends)

Busbar's THREAT_MODEL is unusually good: SSRF denylist with IPv4/IPv6 obfuscation handling, fail-closed auth, constant-time comparisons, no redirects, bounded buffers, no automatic decompression, signed plugin manifests and anti-downgrade. Its evidence is **pre-dispatch** and **request-scoped**: what was sent, to which approved destination, under which key and budget.

What no gateway README claims is the QAT thesis:

1. the action actually ran in a **bounded trial**;
2. the **post-execution filesystem effects** were observed;
3. an allowlist was tested against the observed effects, not the command text;
4. the result was committed only with optimistic preconditions and rollback;
5. a third party can recompute the diff, roots, policy verdict and commit consistency offline;
6. a human decision, if needed, is itself signed and bound to the action.

**Position:** Busbar/Bifrost are the pre-action execution boundary. QAT Aegis is the post-action proof-of-effect layer. They compose. QAT should ship a Busbar evidence sidecar/hook and a Bifrost integration note before it ever considers building a gateway.

### 2.2 Agent harnesses (ECC, Pane, T3 Code)

ECC ships skills, hooks, memory, planning, review and AgentShield scanning across Claude Code, Codex, OpenCode, Cursor, Copilot and more. Pane and T3 own the multi-agent desktop/phone UX; Pane exposes `notify` approvals, secrets, browser and device tools.

These projects are the **distribution layer** for agents. QAT's opportunity:

- a first-class **QAT skill** installable with `npx skills add Yousofalali/qat` and the Claude plugin marketplace;
- an MCP server that lets any harness call `human.escalate_signed` and verify a proof;
- a QAT approval/evidence backend for agent-manager products;
- a `/qat` style command surface that works without the user reading a 40 KB README.

This is also where QAT's current distribution is weakest: the repo has 1 star, 0 forks, 0 watchers and no released v2.5.1, while these projects have six-figure audiences. The bottleneck is not another crate; it is being installable in one line inside the tools people already use.

### 2.3 Agent eyes (Agent-Reach, reverse-api-engineer)

Agent-Reach and RAE both turn external content into agent-actionable tools. Their own security notes are careful (read-only, local session reuse, isolation mode, secret reduction), but once a fetched page or generated client is in front of an agent, the next tool call can write, pay, message or delete. This is the **prompt-injection-to-effect** gap. QAT Aegis and QAT Probe can own it:

- guard and record tool calls made after untrusted web ingestion;
- prove the actual file/network effects of a generated client or MCP server;
- wrap generated MCP servers with `qat proxy` and/or a QAT Aegis boundary;
- use the same canary/proof-of-finding engine to test generated tools before a user runs them.

### 2.4 Red teams (Decepticon)

Decepticon uses operator-approved targets and RoE, a sandbox network, durable evidence and an "Offensive Vaccine" attack→defend→verify concept. What it does not market as a portable artifact is a **minimized, redacted, offline-verifiable proof-of-finding** that a target vendor can verify without trusting the red team's machine.

**Position:** QAT Probe is the proof-of-finding layer for authorized red teams; it is complementary to Decepticon, not a replacement. Its first-class output should be a signed finding receipt, not a leaderboard claim. The "Offensive Vaccine" loop maps directly to QAT's immune loop: finding → signed regression vector → immunity capsule → re-test.

### 2.5 Code-first media (bloodshot)

Bloodshot's architecture is worth stealing at the level of *discipline*: a film is a pure function of a timestamp; every frame renders independently; proofs are hashes of decoded pictures; `--against` requires identical hashes. That is the media analogue of what QAT Aegis does for state: a transaction is a pure function of a start state and a contained action; effects are diffed; receipts are recomputed; replay must match.

**Use:** produce a QAT Aegis launch film/storyboard through Bloodshot where possible; borrow the "identical hashes or it did not happen" grammar in the launch copy. Do not put Bloodshot in the trust path.

### 2.6 LiteLoaderCC

LiteLoaderCC demonstrates demand for local observability and plugin control inside Claude Desktop. Its installer is unsigned, modifies local application files, and its licence explicitly forbids Claude-related use. QAT must **not** vendor its code, inject into Claude Desktop, or modify app integrity. The legitimate fusions are:

- official Claude plugin/marketplace and MCP surfaces;
- a QAT Lens/Companion that inspects QAT-mediated traffic and proofs (not the app's private internals);
- a local dashboard that shows which MCP servers are wrapped, which calls were denied, and which proofs verify.

## 3. What to cherry-pick, by source

| Source | Cherry-pick | Where it lands |
|---|---|---|
| Busbar | Signed plugin manifest model, hybrid ABI, verify-bytes-then-load, anti-downgrade floors, fail-closed boot, separate admin listener, SSRF/redirect discipline, bounded buffers, open benchmark harness, "three things we say against ourselves" honesty | QAT plugin/extension security; gateway sidecar; threat model; release docs |
| bloodshot | Pure function of time → deterministic replay; hash-the-decoded-output proof; `--against` equality; distributed independent work; verification at the cheapest layer | Aegis "proof-of-effect" framing; launch film; deterministic media receipts |
| Decepticon | Machine-enforced RoE; operator-approved target; two-network isolation; attack graph; attack→defend→verify loop; public benchmark with traces | QAT Probe authorization gate; immune loop; benchmark plan |
| reverse-api-engineer | Isolated secret reduction; read-only generated MCP server default; outcome/completeness/warnings report schema; generated CLI/MCP as a distribution pattern | QAT Probe report schema; QAT Guard for generated MCP servers; skill integration |
| ECC | Multi-harness skill/plugin installers; skill marketplace; hooks/memory; AgentShield config scan | QAT skill package; plugin marketplace submission; "AgentShield + QAT" runtime proof story |
| Agent-Reach | One-command install; read-only stance; channel status and credential hygiene; MCP/remote MCP | QAT guard for web ingestion; remote MCP proxy (open PR #22) |
| Pane / T3 Code | Approvals/notify UX; worktrees as trial isolation; phone approvals; MCP/CLI tool exposure | QAT Oracle approval UI integration; Aegis worktree/trial workflow |
| LiteLoaderCC | Privacy inspector/plugin-panel demand | QAT Lens dashboard (official surfaces only) |
| build-your-own-x | Tutorial format and contributor funnel | `docs/BUILD_YOUR_OWN_QAT.md` + a placement PR |
| agent-sprite-forge / Horizon | Launch art; press/mention radar | Launch kit; distribution monitoring |

## 4. What not to do

- Do not copy AGPL/No-Claude code from LiteLoaderCC or AGPL code from Pane.
- Do not build a new model/MCP gateway to fight Busbar/Bifrost. The gateway market is crowded and capital-intensive.
- Do not build a general-purpose offensive agent to fight Decepticon. The trust differentiator is proof, not firepower.
- Do not claim "zero vulnerabilities", "unbreakable", "SLSA L3", "IETF standard", or "audited" without the corresponding external evidence.
- Do not force auralis, Horizon, or agent-sprite-forge into the core trust path. Use them only where they genuinely help distribution or launch.
- Do not treat a raised star count as validation. Stars are distribution; proofs and independent reproduction are trust.

## 5. The five highest-leverage moves from this hunt

1. **Ship QAT as an agent skill/plugin** installable in one command across Claude Code, Codex, Cursor, OpenCode and Copilot. Package `qat aegis`, `qat oracle`, `qat probe` and `qat proof verify` as the skill's commands. Add a `skills/qat-aegis/SKILL.md` and marketplace metadata.
2. **Ship a Busbar/Bifrost evidence sidecar** using the Busbar webrequest-hook wire (a `notify` tap that writes signed QAT evidence, plus a `gate` mode that consults a QAT policy). One credible gateway integration beats ten superficial badges.
3. **Make Agent-Reach/RAE-generated tools safe by default**: wrap generated MCP servers with QAT, document a one-line recipe, and make QAT Probe the pre-run test for generated servers.
4. **Convert QAT into a human-finality layer for agent managers**: expose `human.escalate_signed` and verification as MCP tools so Pane/T3/ECC/Claude can request a signed human decision. The oracle must be more than a local signed file: queue, SLA, operator identity, escalation, and (later) quorum/stake.
5. **Launch through the ecosystem, not at it**: ECC/Agent-Reach/Pane/T3 users are the audience for "make your agent's actions provable." Write the "Build your own QAT" tutorial for build-your-own-x and publish a launch film/proof theatre. The repo settings/launch checklist below removes the self-inflicted distribution blockers.

## 6. GitHub surfaces: what is already on and what is missing

Read-only audit of `Yousofalali/qat` on 2026-12-27:

- **On:** public repo, Apache-2.0, Pages built from `/docs` at `https://yousofalali.github.io/qat/`, 12 active workflows (CI, Bench evidence, Evidence, Evidence verifier, Release, IndexNow, opsec brand guard, public-tree guard, npm wrappers, MCP Registry, Windows goldens, Pages), 13 topics, issues enabled, wiki/projects enabled, community health 100%, 32 open issues, latest release v2.5.0 (25 Dec 2026).
- **Off/missing:** discussions (off), branch protection (404), no fork under the logged-in contributor account at audit time, only 1 star / 0 forks / 0 subscribers, no visible v2.5.1 release while a tested 2.5.1 exists locally, 26 stale/conflicting open PRs, no `FUNDING.yml` surfaced in the `gh` snapshot, no QAT skill directory or marketplace file beyond the basic `.claude-plugin/plugin.json`, no MCP remote-HTTP proxy on main (PR #22 open), no GitHub App/webhook integration, no public roadmap for the Aegis/Oracle/Probe ecosystem.
- **Required admin actions** (cannot be done with the read token): enable Discussions; enable private vulnerability reporting, Dependabot alerts, secret scanning + push protection, CodeQL/default code scanning; add a ruleset/branch protection for `main` (require CI/evidence checks, signed commits or at least no force-push, linear history, dismiss stale reviews); expand topics (`agent-receipts`, `mcp-security`, `sandbox`, `scitt`, `provenance`, `effect-gate`, `human-in-the-loop`); enable Sponsors/`FUNDING.yml`; cut the 2.5.1 patch release after verification; close or rebase stale PRs; add the QAT skill to the Claude plugin marketplace and `npx skills add` path.

A dry-run script for an owner with admin scope belongs in `scripts/github/unlock-repo.ps1`; it must refuse to run without `--apply` and must not print tokens. The current `gh` login is **read-only** on `Yousofalali/qat` (`viewerPermission: READ`), so any claim that the settings were changed by this session would be false.

## 7. Suggested benchmark and launch framing

Do not compare QAT with Decepticon on exploitation count or with Busbar on RPS. Compare on the axis nobody else is measuring:

- **effects proved**: number of real filesystem effects observed, diffed, policy-ruled, committed/rolled back, and independently recomputed offline;
- **escape rate**: unauthorized effects that survived a verifying receipt (must be zero in the finite tested set; state the set);
- **replay determinism**: same start state + same command + same environment → same effect root; mismatches explained;
- **false-block cost**: an honest agent's useful work still allowed under a stated policy (the previous QAT weakness: 58/420 ordinary calls passed);
- **time-to-proof** and **time-to-verify** (native + browser WASM);
- **human finality**: median time to a signed operator decision, with expiry, tamper and wrong-key rejection;
- **integration count**: gateways, harnesses, agent managers and generated-tool pipelines that can emit or consume QAT evidence without a custom fork.

The launch claim should be narrow and testable: **"QAT Aegis is the first open proof-of-effect kernel: executable actions run in a bound trial, their real effects are signed into an offline-verifiable receipt, and a stranger can recompute the verdict."** Everything else — gateways, harnesses, agents, film, press — is distribution or amplification, not the claim.

## 8. Source links

- https://github.com/LiteLoaderCC/LiteloaderCC · https://github.com/LiteLoaderCC/LiteloaderCC/blob/main/README.en.md
- https://github.com/GetBusbar/busbar · README, `THREAT_MODEL.md`, `docs/hooks.md`, `docs/plugins.md`, `docs/roadmap.md`
- https://github.com/anomalyco/bloodshot · README, `ARCHITECTURE.md`
- https://github.com/BitterSecurity/Decepticon · README, `docs/architecture.md`
- https://github.com/kalil0321/reverse-api-engineer · README
- https://github.com/auralis-project/auralis · README
- https://github.com/codecrafters-io/build-your-own-x
- https://github.com/affaan-m/ECC · README
- https://github.com/Panniantong/Agent-Reach · README
- https://github.com/pingdotgg/t3code · README
- https://github.com/greenfield-inc/Pane · README
- https://github.com/maximhq/bifrost · repository metadata
- https://trendshift.io/ and https://trendshift.io/github-trending-repositories (fetched 2026-12-27)
- `gh api repos/Yousofalali/qat`, `.../community/profile`, `.../pages`, `.../actions/workflows`, `.../branches/main/protection` (fetched 2026-12-27)

