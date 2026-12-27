# QAT Aegis — go-to-market and visibility playbook

**Status:** working plan for the preview, not published · 2026-12-27 · QAT/STEADYWORK, Aqaba  
**Guardrail:** every public claim must match the repository and the evidence. No bought stars, no bots, no fake design partners, no "audited/IETF/insured" language, no jailbreak marketing, no Pliny/BT6/Anthropic endorsement. The first-build red-team findings are part of the launch story, not something to hide.

## 1. The narrative in one screen

| Layer | Line |
|---|---|
| **Category** | The proof-of-effect layer for autonomous agents. |
| **Tagline** | **Intent is a claim. Effect is evidence.** |
| **Ten-second pitch** | Gateways decide before an action; logs describe it afterwards. Neither proves what changed. QAT runs the action in a confined trial, observes the real effects, rules on them, commits or rolls back, and gives you a proof a stranger can recompute. |
| **Proof in one command** | `qat aegis demo` → two signed bundles + browser Lens. |
| **What we can prove today** | **48 Aegis tests** on Windows (22 unit + 15 integration + 11 composition), including an **optional preview hash-only authorization binding** (kind + SHA-256 digest; C1 partial, no token/passport validation); 40 Lens checks including headless Chromium and Rust/JS differential; 47 Oracle checks; 36 Probe tests; 56 evidence tests; 5 proxy-http end-to-end tests; signed proof-carrying changelog bundle. |
| **What we found and fixed** | Four critical Windows issues in the first build: commit ancestor swap, hidden NTFS alternate streams, over-broad program-directory ACL, `--home` inside the workspace. The original exploit scripts now fail. Residual limits are published. |
| **The bigger thesis** | Agent actions need proof of effect. AI safety disputes need proof of claims. QAT is building the evidence layer for both. |
| **What we do not claim** | Audited, production-ready, IETF standard, CVE/CNA authority, zero-knowledge, hardware-attested, insured, revenue, lab/BT6/Pliny endorsement, mandatory or validated token/passport binding, or the full authorization-binding profile. |

**Messaging house**

1. **Roof:** *The evidence layer for the agent economy.*
2. **Pillar 1 — proof of effect:** Aegis, Lens, `qat aegis demo`.
3. **Pillar 2 — proof of finding:** Probe, canary oracle, redacted PoF, no LLM judge.
4. **Pillar 3 — proof of human decision:** Oracle, `human.escalate_signed`, risk/expiry, offline verify.
5. **Pillar 4 — proof of release:** Continuum/evidence engine, proof-carrying changelog.
6. **Foundation:** open format, honest limits, adversarial review, `fail-closed` defaults.

**Audience order for the preview**

1. Agent gateway/harness builders (Busbar/Bifrost/Claude Code/Codex/Cursor/ECC/Pane/T3/RAE class) who need a proof layer they do not have to build.
2. Red teams and AI security researchers (BT6/T3MP3ST/Decepticon-adjacent) who already say "prove the effect" and "if you can't reproduce it, say so".
3. Frontier-lab safety/control and standards people (Anthropic Glasswing/CSA/SCITT) for whom the Fable 5 dispute is a live evidence gap.
4. Insurers, brokers, auditors, procurement and regulators who need recourse-grade evidence — **after** an independent review, never before.
5. Developers who want a 60-second "wait, it recomputes the proof in my browser" moment.

## 2. Owned surfaces (do these first)

- [x] **PR #83 merged** — merged into `Yousofalali/qat` main at `d78ad1c`, with tests, limitations, screenshots, demo commands and the red-team remediation table.
- [x] **Live Lens** — canonical Pages are live at `https://yousofalali.github.io/qat/aegis.html` (also `verify-receipt.html`, `whitepaper.html`, `aegis-attack-range.html`); verified 200 on 2026-12-27; `verify-receipt` is hosted there. Fork Pages is retained as a preview mirror.
- [x] **Fork repo metadata** — description and topics set on the fork (`aegis`, `ai-agents`, `proof-of-effect`, `agent-security`, `mcp`, `verifiable-ai`, `rust`, `sandbox`); canonical repo description and topics are also set.
- [x] **Profile PR** — profile PR #3 merged; it carries the Proof Theatre screenshot, the three-weapons block and links, with the existing identity/contact facts unchanged.
- [ ] **Discovery files** — `docs/sitemap.xml` includes `aegis.html`; `docs/aegis.html` has OpenGraph/Twitter/JSON-LD; root `llms.txt` and `docs/llms-full.txt` have an Aegis preview section; `README.md` leads with proof-of-effect and the Lens image.
- [ ] **Plugin path** — validated `.claude-plugin` marketplace + skill; submit to the official Claude plugin marketplace only through an authorized owner channel and after the upstream PR lands. Keep the pre-release caveat.
- [x] **Pre-release artifact** — published `v2.5.1-aegis-preview.2` on the fork with the Windows zip (composition included), `qat.exe`, `qat-probe.exe`, `qat-oracle.exe` and `SHA256SUMS.txt`; clearly labelled pre-release, not production. The preview release assets remain on the fork; no upstream preview release exists.

## 3. Launch sequence (14 days)

### Day 0 — make it verifiable

- Freeze the branch, rerun the full suite, rebuild the evidence bundle, tag the preview commit.
- Confirm every public URL resolves: PR, Lens, profile, docs, release asset.
- Prepare one canonical thread/post and an FAQ; do not publish until the branch/PR exists.

### Day 1 — technical launch

- **Show HN** (weekday morning US Eastern, after a real night's sleep on the copy). Title idea: *"QAT Aegis – proof-of-effect receipts for agent actions (recompute them offline)"*. First comment: what it does, what is real, what is not, the four red-team fixes, how to try it in one command, what feedback you want. No marketing adjectives in the title.
- **Short X/Twitter thread** with the Proof Theatre image/GIF and three commands. Lead with the effect, then the proof, then the red-team fix, then the ask. Do not tag labs or Pliny without a reason; no engagement bait.
- **LinkedIn post** for the systems/enterprise audience: the effect transaction, the human oracle, and the AI-red-team claim-receipt thesis.
- **Mastodon/Bluesky** cross-post (tailored, not identical spam).

### Day 2–3 — technical depth

- **Blog/technical note**: "How we made an agent action recomputable in a browser" — the canonicalization, tree roots, effect root, policy verdict and WASM ledger check; show a forged preview failing.
- **Security note**: "We attacked our own Aegis and fixed four critical Windows issues" — summarize the red-team report, what held, what remains. This builds more trust than a launch without failures.
- **Reddit** (r/AI_Agents, r/MCP, r/rust, r/netsec only where rules permit and with a genuine technical framing; no drive-by spam).
- **Lobsters** if the article is substantial; **Hacker News** follow-up only if there is a new result.

### Day 4–7 — design partners and red teams

- Direct, individually written outreach to a short list of gateway/harness builders and red teams (not a mass email). Ask for a 30-minute technical review or a bounded pilot, not for stars.
- Offer BT6/T3MP3ST-style operators the open format and offline verifier for their own findings; **do not imply partnership or endorsement**.
- Submit the Fable 5 evidence-gap brief to a relevant standards/community channel only through an authorized route and with no confidential material.
- Fix the top three objections from HN/Reddit quickly and publicly.

### Day 8–14 — convert and measure

- Publish a "What we heard" changelog with real issues and fixes.
- Turn the best technical question into a public design note or test.
- Prepare a 2–3 minute demo video/GIF from the Proof Theatre and an annotated walkthrough.
- Measure: PR review comments, independent verifier runs/reproductions, demo downloads, design-partner conversations, inbound issues, Lens visits; not just stars.

## 4. Channel-specific hooks

**Hacker News first comment (skeleton)**

> QAT Aegis is my attempt to make agent actions provable instead of merely logged. An action runs in a copy under OS confinement, the actual file effects are diffed, a declarative policy rules on them, allowed effects are committed with preconditions, and the receipt + trees + ledger proof are sealed into a bundle. The browser Lens verifies it with WASM and independently recomputes the roots in WebCrypto. It is a research preview. A red team found four critical Windows bugs in the first build; all four reproduced exploits now fail, and the residual limits (metadata effects, non-Windows ancestor race) are in the repo. What I want: attacks on the model/verifier and feedback on whether this is a useful object for gateways, harnesses, insurers and red teams.

**X/Twitter thread (skeleton)**

1. Intent is a claim. Effect is evidence. QAT Aegis: run an action in a confined trial → observe what actually changed → rule on the effects → commit or roll back → verify the proof offline. `qat aegis demo`.
2. The Lens replays the effects scene by scene and recomputes the receipt, roots, diff and policy verdict in your browser. It also verifies the Sijill ledger in WASM. Try to forge it in memory.
3. We attacked our own build. Four critical Windows issues found; all four reproduced exploits now fail. Residual limits are public. A proof that hides its failures is a brochure.
4. Three weapons: Aegis (effect), Probe (finding), Oracle (human). One witness: the Lens. Next: Trust Receipts for AI red-team claims.
5. Looking for gateway/harness design partners and hostile reviewers. Code/PR/demo links. No endorsement, no audit, no "unbreakable" claims.

**LinkedIn (skeleton)**

> Every agent product says "trust us." A log says what the agent reported. A gateway says what it intended to allow. Neither proves what changed. QAT Aegis makes an agent action an effect transaction and gives you a bundle a stranger can recompute in a browser. We also published the red-team findings that broke our first build — and what we fixed. Built in Aqaba. Looking for design partners and reviewers.

**Short bio line** (for GitHub, conference forms, directories):

> Building QAT Aegis: proof-of-effect receipts for autonomous agent actions, plus signed human finality. Rust, OS confinement, offline verification. Aqaba, Jordan.

## 5. SEO / discovery checklist

- [ ] `README.md` top: tagline, screenshot, one command, "three weapons", pre-release + security caveats.
- [ ] `docs/aegis.html`: title, meta description, OpenGraph/Twitter tags, JSON-LD, mobile layout, no external dependencies.
- [ ] `docs/sitemap.xml`: include `aegis.html`; submit sitemap if a maintainer owns Search Console.
- [ ] Root `llms.txt` + `docs/llms-full.txt`: Aegis preview section with status and links.
- [ ] GitHub fork topics/description; PR title/body with keywords (`proof-of-effect`, `agent security`, `MCP`, `offline verification`, `sandbox`, `AI red team`).
- [ ] Backlinks: profile PR, launch posts, relevant awesome-lists (only where the project genuinely fits; never spam), design-partner pages.
- [ ] Image alt text on every screenshot; keep image sizes reasonable; use real screenshots only.
- [ ] Ensure docs links resolve on the canonical repo and canonical Pages; Pages are live, so use the canonical `https://yousofalali.github.io/qat/` URLs (a few OG/`og:url` tags still point at the fork and need a follow-up).

## 6. Objection handling

| Objection | Honest response |
|---|---|
| "This is just another log/observability tool." | A log is a claim. Aegis produces an effect diff + policy verdict + signed proof; the Lens recomputes it and rejects forged previews/receipts. |
| "Why should I trust your red-team claims?" | We published the attacking scripts and the report, including what remains open. Reproduce them; the exploits now fail. We do not claim an independent audit. |
| "AI safety claims are the real problem — why agent files?" | The same evidence discipline applies. The Fable 5 dispute shows what happens without a shared protocol; AI-red-team claim receipts are the next design surface. |
| "Is this production-ready?" | No. It is a hardened research preview. Residual risks: metadata effects, non-Windows commit race, no persistent ledger/witness, trusted recorder. |
| "Can I use it with Claude Code/MCP?" | Yes, via `qat proxy`/`qat proxy-http` and the plugin skill; remote Streamable-HTTP support is ported from PR #22. See `docs/HTTP_PROXY.md` and `docs/WRAP.md`. |
| "What about the jailbreak/Pliny angle?" | We researched it and took the threat model: guardrails are not a control plane; prove the effect; don't let a model self-report. We do not ship jailbreak payloads or jailbreak playbooks. |
| "What do you want from me?" | Attack the proof format; try to break the Lens/verifier; run a bounded pilot; connect us to a gateway/harness or red-team reviewer. |

## 7. Visibility guardrails

- Do not claim a live Pages URL, release, star count, audit, customer, partner or lab conversation that does not exist.
- Do not ask BT6/Pliny/Anthropic/CSA for a quote and present it as endorsement; a press quote needs explicit approval.
- Do not post the same copy across communities or tag people who have not opted in.
- Do not reveal unresolved third-party vulnerability details or sensitive outputs; use responsible disclosure.
- Do not let a launch deadline weaken the claim register. Update it instead.

## 8. Current blockers (honest)

- PR #83 is merged into `Yousofalali/qat` main at `d78ad1c`, the profile PR is merged, and canonical Pages are live. Remaining owner-gated items: repository settings, social preview upload, an upstream preview release (assets are on the fork), package/marketplace registries and launch posts.
- First-impression feedback from Lekan Dennis is addressed in the repo (top-of-README quick start + `docs/assets/aegis/social-preview-1280x640.png`); the GitHub Settings → Social preview upload still needs the repository owner because GitHub exposes no API for it.
- The canonical Pages URL is live (`https://yousofalali.github.io/qat/aegis.html`; `verify-receipt.html` is hosted there). `verify.steadywrk.app` still does not resolve; the fork Pages URL is retained only as a preview mirror.
- The public Aegis spec and Lens copy are being reconciled with the post-red-team verifier semantics; label the branch as preview.
- No independent reproduction, external audit, press coverage, design partner or revenue exists yet. The launch is inviting those, not announcing them.
