# QAT visibility audit — every layer, what is on, what is missing

> **Historical audit (pre-v2.6.0).** The fork URLs and "preview" notes below describe the state before the merge. Aegis is in the v2.6.0 release and the docs are served from the canonical repository's Pages site; see [docs/releases/v2.6.0.md](releases/v2.6.0.md).

**Date:** 2026-12-27 · **Scope:** repo, web, search/AI discovery, distribution, authority, conversion.  
**Guardrail:** no personal attacks, no smear campaigns, no bought stars, no bots, no fake benchmarks/endorsements. The goal is to make the work legible and easy to verify, not to manufacture attention. Lekan Dennis’s feedback is treated as useful product feedback, not a target.

## 0. Second-round update (2026-12-27, later)

This round added the following real surfaces; each is linked from the [README](../README.md) proof room and [AGENTS.md](../AGENTS.md):

- **Attack range + split-screen video:** [aegis-attack-range.html](aegis-attack-range.html) and [labs/aegis-attack-range/](../labs/aegis-attack-range/) — 25 evidence-tamper cases, all rejected, valid control accepted, all 14 verifier checks exercised; MP4/poster/GIF generated from raw results; open challenge to add a case. Self-measurement, not an audit.
- **AEGIS-Bench v0:** [bench/aegis-bench-v0/](../bench/aegis-bench-v0/) — local self-measurement harness and raw results; no competitor comparison.
- **Live HUD:** [AEGIS_HUD.md](AEGIS_HUD.md) — `qat aegis-hud [--once|--json]` runs real checks; CLI library suite is 137 tests. Code and docs are committed; the `.2` preview binary predates this command.
- **Browser-native receipt verifier:** [verify-receipt.html](verify-receipt.html) — drop `.qat-proof` or `qat.redacted-proof/1`, real WASM + pure-JS BLAKE3 verification, live view-only opening toggles; 22 tests. **Hosted on canonical Pages at <https://yousofalali.github.io/qat/verify-receipt.html>**; `verify.steadywrk.app` still does not resolve.
- **Integrations:** [INTEGRATIONS.md](INTEGRATIONS.md) — tested Python and Node guards (12 + 4 + 8 tests) plus sample-only framework patterns; no PyPI/npm publication and no framework was installed.
- **Hermetic checks:** [HERMETIC.md](HERMETIC.md), [GITHUB_ACTION.md](GITHUB_ACTION.md) — offline release zip verification and composite Action in tree; Action not on Marketplace.
- **Frontier and launch:** [FRONTIER_STACK.md](FRONTIER_STACK.md), [Battlefield triage](BATTLEFIELD.md), [Sijill draft -01](specs/draft-almalkawi-qat-sijill-01.md), [WAG + Passport challenge](launch/WAG_PASSPORT_CHALLENGE.md), [Untouchable 2027](launch/UNTOUCHABLE_2027.md), [Heritage & heroism](launch/HERITAGE_HEROISM.md), [live Claude Code proof](CLAUDE_CODE_LIVE_PROOF.md), and the launch package in [docs/launch/](launch/README.md).
- **Packaging:** [PUBLISHING.md](PUBLISHING.md), [packaging/aegis/](../packaging/aegis/), and a publish workflow template. Nothing was published; the workflow must be installed under `.github/workflows/` by an owner with workflow scope.

**What this round establishes:** more reproducible proof, more distribution-ready artifacts, and simpler paths for a skeptical human or agent to check them. **What it does not establish:** an independent audit, an independent verifier, a competitor benchmark win, a customer, revenue, a standards status, a hosted custom domain, or any royal/government/institutional recognition. External posting and outreach still require the owner's accounts and explicit approval. Since this round, the owner-authorised session merged PR #83 at `d78ad1c`, merged profile PR #3 and published canonical Pages; social preview upload, package registries and social posts remain open.

## 0.1 Post-merge update (2026-12-27, after PR #83)

PR #83 is **merged into `Yousofalali/qat` main at `d78ad1c`**, and profile PR #3 is merged. Canonical Pages are live at <https://yousofalali.github.io/qat/>: `aegis.html`, `verify-receipt.html`, `whitepaper.html`, `aegis-attack-range.html` and `aegis-overview.html` all returned HTTP 200 on 2026-12-27. **`verify-receipt` is therefore hosted on canonical Pages**; `verify.steadywrk.app` still does not resolve.

- **Authorization binding (optional preview):** `qat-aegis` implements an optional hash-only `authorization` object (`qat-aegis.authorization-binding/1`: kind `wag-token`/`agent-passport`, SHA-256 digest, optional unverified `action_id`/`issuer`), covered by receipt id, transaction node and Sijill proof. Unbound receipts verify with 14 checks; bound receipts with 15; strict verify flags can require a match. Token/passport validation, DPoP, nonce/expiry, issuer pinning and the full `qat-authorization-binding/1` / receipt-v2 profile are **not** implemented, so challenge C1 is **partial**, not met. `qat-aegis` is now **48 tests** (22 unit + 15 integration + 11 composition).
- **Still not done:** social preview upload (owner UI; GitHub has no API), an upstream Aegis preview release (the preview release assets remain on the fork), package registries (PyPI/npm/Action Marketplace/plugin marketplace), IndexNow/Search Console submission, and external posts (HN/X/LinkedIn/Mastodon/Reddit — nothing was sent). No external audit, independent verifier, competitor benchmark, customer or revenue.
- **Metadata and evidence pass (resolved on the follow-up branch):** canonical pages now use `yousofalali.github.io` for OG/Twitter URLs, and the signed evidence bundle has been rebuilt at `6d08704` with 6/6 checks, 5/5 claims, 48 Aegis tests and a strict bound-sample check (manifest SHA-256 `9a2922f19ffa…`; `verify --check-source` exit 0). The explicit fork links that remain are for the fork's preview release artifacts.

## 1. What is live now

| Layer | Lever | Status | Evidence |
|---|---|---|---|
| GitHub repo | PR #83 merged into canonical main at `d78ad1c`; fork description + topics set; canonical description + topics set | On | PR #83; GitHub API (2026-12-27) |
| GitHub repo | Profile PR #3 with Proof Theatre GIF, three weapons, live links, whitepaper | Merged | PR #3 |
| GitHub repo | README top-of-page quick start (clone/fetch/run/first result); pre-release + security caveats | On | `README.md` |
| GitHub repo | Social preview image 1280×640 | **Created, not uploaded** | `docs/assets/aegis/social-preview-1280x640.png`; GitHub has no API for settings upload |
| GitHub repo | Preview release `.1` / `.2` with Windows zip, binaries, SHA256SUMS; no upstream Aegis preview release | On (fork) | Fork releases page |
| GitHub Pages | Live Proof Theatre, verify-receipt, Aegis overview, white paper, attack range, docs | On (canonical) | `https://yousofalali.github.io/qat/` |
| Web/search | OG/Twitter cards, JSON-LD on overview/whitepaper/Lens, sitemap, robots, root `llms.txt`, `docs/llms-full.txt`, `docs/llms.txt` | On/being committed | inspect files |
| Content | White paper (Markdown + rendered HTML), architecture, claim ledger, security report + remediation, research 01–12, press kit, GTM, STEADYWORK narrative, email-feedback note, reconciliation | On | docs/research |
| Integrations | Claude plugin + skill; MCP gate + `proxy-http`; wrap; Probe; Oracle; GitHub Action; Python SDK | In tree; marketplace/registry publication not done | `.claude-plugin`, `mcp/`, `.github/actions`, `sdks/python` |
| Evidence | AEGIS-Bench v0 self-measurement harness; proof-carrying evidence bundle; 48 Aegis (22 unit + 15 integration + 11 composition; optional preview hash-only binding) / 40 Lens / 47 Oracle / 36 Probe / 56 evidence tests; verify-receipt 22 tests, hosted | In tree; historical bench results at `4e57506`; evidence bundle rebuilt at `6d08704` (6 checks / 5 claims, manifest `9a2922f1…`) | `bench/aegis-bench-v0`, `docs/release-evidence`, `docs/AUTH_BINDING.md` |
| Authority | Internal red-team report + remediation; claimed standards route; no external audit yet; C1 partial (optional preview hash-only binding) | Partial | research/08 + 08-remediation; `docs/AUTH_BINDING.md` |
| Conversion | Claim ledger, press kit, design-partner offer, business model, press release draft | Drafts; no outreach sent | `docs/launch` |

## 2. The seven visibility layers (deep audit)

### Layer 1 — Repository discoverability (GitHub)

Levers:
- **Social preview**: the “bare repo” look Lekan flagged. No API; owner must upload `docs/assets/aegis/social-preview-1280x640.png` in Settings → Social preview. **Open — not uploaded.**
- **About description + topics**: set on fork and on the canonical repo (GitHub API, 2026-12-27); canonical topics are general QAT topics and do not yet include every Aegis-specific tag (`aegis`, `proof-of-effect`, `verifiable-ai`). **Partial.**
- **Pinned repositories / profile README**: profile PR #3 **merged**.
- **Releases**: preview `.2` exists on fork; no upstream Aegis preview release. **Not done.**
- **GitHub Pages**: canonical Pages live at `https://yousofalali.github.io/qat/` (Lens, verify-receipt, whitepaper, attack range, overview); fork Pages retained. **On.**
- **Issue/PR templates and labels**: existing repo has templates; use them for feedback.
- **Topics**: aegis, ai-agents, agent-security, proof-of-effect, mcp, verifiable-ai, rust, sandbox, evidence on fork; canonical has general QAT topics (see above).
- **Backlinks**: profile PR, press kit, launch posts, design-partner pages, awesome lists (only where genuine fit).

### Layer 2 — Search and AI-answer discovery

- **Sitemap**: `docs/sitemap.xml` lists canonical URLs, including `aegis.html`, `aegis-overview.html`, `aegis-attack-range.html`, `whitepaper.html` and `verify-receipt.html`. **Remaining:** some OG/Twitter image and `og:url` tags in `docs/aegis.html` and `docs/whitepaper.html` still point at the fork Pages URL (verified 2026-12-27).
- **Robots**: add `docs/robots.txt` with sitemap pointer (done in this round).
- **LLM indexes**: root `llms.txt`, `docs/llms.txt` and `docs/llms-full.txt` describe QAT, Aegis, the claim ledger, white paper, Lens and limits.
- **Structured data**: `SoftwareApplication` JSON-LD on overview/Lens; `TechArticle` on whitepaper.
- **IndexNow**: key exists in `docs/indexnow-key.txt`; submission must be done by a maintainer with search-console/IndexNow access. **Not done.**
- **Keywords** (honest): proof-of-effect, agent effect receipts, AI agent audit trail, MCP firewall, deterministic policy, offline verification, evidence bundle, agent security, x402/AP2 evidence, SCITT. Avoid keyword stuffing.

### Layer 3 — Owned content (the demo and the proof)

- **60-second moment:** live Proof Theatre on canonical Pages; sample verifies, 15 checks, tamper lab; `verify-receipt` hosted on canonical Pages. GIF tour embeds in README/profile.
- **Narrative:** white paper + overview + manifesto; one tagline; three weapons; one witness; composition; claim receipts.
- **Evidence density:** claim ledger, red-team report, remediation, test numbers, command lines, honest limits.
- **Objection handling:** GTM §6; press kit do-not-print list.
- **Gaps:** no short demo screencast (GIF only; the 25-case attack-range video exists), no public changelog for the preview beyond the evidence bundle, no FAQ specific to Aegis (existing FAQ is v2.5.0). Social preview upload and posts remain open.

### Layer 4 — Distribution and integrations

- **GitHub Action** (`qat-aegis-verify`): in tree; not on Marketplace; pinning/publication still pending.
- **Python SDK** (`sdks/python`): thin CLI client; tests; not on PyPI.
- **Claude plugin/skill**: validated; not submitted to official marketplace.
- **MCP registries**: existing QAT MCP server; submission/update owner-only.
- **Package managers**: winget/Homebrew/choco not done for Aegis preview.
- **SDK/independent verifier**: JS/WASM verifier exists in Lens; independent Python/Rust parity implementation is roadmap.
- **Social channels**: Hacker News, Reddit, X, LinkedIn, Mastodon/Bluesky, Product Hunt — drafts/hooks in GTM; **nothing posted** (no account access/approval for external posting).
- **Newsletters/podcasts**: target list only; no outreach.

### Layer 5 — Authority and trust

- **Internal red team**: done; report + remediation public.
- **External red team / audit**: not done. This is the highest-leverage credibility lever; invite BT6-style operators and independent reviewers.
- **Benchmark**: AEGIS-Bench v0 self-measurement; no competitor comparison; no independent run. Full pack-hunt/composition/competitor benchmark is roadmap.
- **Standard-shaped profile**: draft spec + errata; DISPATCH/SECDISPATCH or Independent stream route (not SCITT); no submission.
- **Independent implementations**: at least two for parity; only Rust and browser JS exist.
- **Press**: press kit, pitch angles, release draft; nothing sent.

### Layer 6 — Conversion

- Path: live Lens → README quick start → `qat aegis demo` → verify/compose → design-partner pilot.
- Missing: a one-click “try it” for Windows outside a release download, an email capture/newsletter (only if consented), analytics/UTM links, a demo video with captions, a short “for reviewers” one-pager.
- **Current assets:** press kit, design-partner offer, business model, Aqaba/STEADYWORK narrative, GTM hooks.

### Layer 7 — Operational and reputation risk

- **Do not** smear Lekan or competitors; no fabricated “joke” narratives, no bot traffic, no star purchases, no astroturfed posts. Those are reversible only at the cost of credibility.
- **Do** reply to specific technical feedback with shipped changes: quickstart + social preview from Lekan; standards routing from Jon Geater.
- **Do not** claim upstream actions that did not happen. PR #83 merged (`d78ad1c`), profile PR #3 merged and canonical Pages live are true; an upstream Aegis preview release, social preview upload, package registries and social posts are not done.
- **Email account mismatch:** the default open Gmail was `gpt.diamondsridge@gmail.com`; the requested `usufmalkawi@gmail.com` was switched to via Google’s account chooser. Only QAT-related threads were opened. No replies sent. Read marks may have been added. See `EMAIL_FEEDBACK.md`.
- **No security controls were touched** (including Defender state); the work is repo/docs/tests/releases.

## 3. Levers toggled in this round

- [x] README quick start above the fold.
- [x] 1280×640 social preview PNG generated from the real Lens.
- [x] OG/Twitter images switched to the social preview; JSON-LD added.
- [x] White paper written and published as HTML.
- [x] Email feedback read, summarized and acted on (quickstart, social preview, standards route).
- [x] AEGIS-Bench v0 harness + local results.
- [x] GitHub Action + Python SDK + hermetic release verification script.
- [x] Claim ledger, reconciliation, press kit, STEADYWORK narrative, visibility audit.
- [x] Merge PR #83 (at `d78ad1c`) and profile PR #3; canonical Pages live, including verify-receipt.
- [ ] Upload repo social preview (owner UI).
- [ ] Publish an upstream Aegis preview release (preview assets remain on the fork) and apply remaining canonical repo settings.
- [ ] External red-team review and independent verifier.
- [ ] Hacker News / Reddit / X / LinkedIn / Mastodon posts; newsletters/podcasts.
- [ ] Official plugin marketplace, MCP registries, PyPI/npm packaging.
- [ ] GitHub Action Marketplace publication + pinning.
- [ ] IndexNow/Search Console submission.

## 4. 14-day visibility sequence (owner-executable)

1. PR #83 is merged at `d78ad1c` and canonical Pages are live; upload the social preview (owner UI) and confirm canonical Pages serve `aegis.html`, `verify-receipt.html`, `whitepaper.html`, `aegis-attack-range.html` and `aegis-overview.html`.
2. Reply to Lekan with the two fixes and ask for the rest of his findings.
3. Reply to Jon Geater; do not repost to SCITT; if the author chooses, prepare a short SECDISPATCH post.
4. Show HN + X/LinkedIn/Mastodon thread using the whitepaper + Lens; lead with the effect, not adjectives.
5. Red-team outreach (BT6-style collectives, independent verifiers) with a bounded ask; publish findings.
6. Submit plugin/action/SDK to relevant registries where eligible; pin the action to a commit.
7. Publish a short “what we fixed from feedback” note; keep a public changelog.
8. Measure: unique Lens visits, demo commands, repo clones/releases, external reviews, independent reproductions, design-partner calls — not only stars.

## 5. Current blockers (real)

- **Owner UI** for repository social preview upload (no API), remaining canonical repo settings and an upstream Aegis preview release; PR merge, profile PR and canonical Pages are already done.
- **No GitHub Actions Marketplace / plugin marketplace / MCP registry / PyPI / npm publication** without owner accounts and release work.
- **No email sending** yet; replies drafted only.
- **No external audit, independent implementation, competitor benchmark, press coverage or customer**; all claims are bounded accordingly.
- **No evidence of emails calling the repo a “complete joke”**; the actual feedback is in `EMAIL_FEEDBACK.md`.

## 6. Metrics to watch

- Time-to-first-verification for a new visitor (target: under 60 seconds via live Lens).
- `qat aegis verify` success and failure clarity; number of distinct failed checks on tampered inputs.
- External reproductions and issues/PRs from non-authors.
- Independent verifier parity results.
- Design-partner conversations and pilots; negative results published.
- Repository clones, release downloads, and Lens traffic (only with consent-respecting analytics).
- **Not** star count alone, not follower count, not engagement bait.
