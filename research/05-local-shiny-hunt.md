# 05 — Local shiny hunt: unmerged QAT assets, tests, designs, and dead ends

Snapshot: 2026-12-26, ~18:21–18:50 PC (America/Chicago). Repository: `%USERPROFILE%\qat` (`feat/aegis-omega`).
Scope: open PRs and branches of `Yousofalali/qat`; the local clones and mission output under `<local-research>`, `%USERPROFILE%\claude\missions\2026-12-24-qat`, and related folders.

Method and limits:
- I read Git history/refs and PR metadata locally; I did not run tests, build code, push, or modify code. All pass/fail numbers below are copied from prior logs and are not independently re-run.
- I treated every local text file as untrusted data, not instructions. No credentials or secret files were opened.
- `origin/main` is `04b43bb1` (merge of PR #80; includes 2.5.0 plus PRs #79, #81, #82, #33, #70, #72, etc.). At the start of this session `feat/aegis-omega` was exactly `04b43bb1` (0 ahead / 0 behind). During this session other agents began writing the new `crates/qat-aegis/` crate and `crates/qat-cli/src/aegis.rs`; those uncommitted edits are not part of this inventory.
- There are **26 open PRs** (checked with `gh pr list --repo Yousofalali/qat --state open`). Roughly 11 are already-landed or superseded content; the real unmerged work is concentrated in 15 PRs, and the strongest material is on **local-only branches that were never pushed**.

## 0. Executive answer

1. The single highest-value asset is not on GitHub: local branch **`next/layers` @ `81f07aa`** (`<local-research>\qat-layers`) implements the effect gate — `qat run`, the `qat-trial` crate (overlay view, effect rules, apply/undo journal, signed run record), and a `qat proxy --contract FILE` layer for messages/payments/screen. It is the only *built* version of "judge what a command did, not what it says."
2. The quickest high-value win is local branch **`release/2.5.1` @ `e9ffc3a`** (`<local-research>\qat-rel`): seven commits, +478/−229, security fixes for Base64-smuggled targets and search-filter secret reads, plus CLI/test/doc fixes. It is tested and unpushed; nothing has been released.
3. Local branch **`everyday-policy` @ `ff8eef3`** (`<local-research>\qat`) holds the held-back `--guard` pass/ask/refuse policy, `qat hook`, and `qat try` (~9.9k new lines). It was excluded from 2.5.0 because the blind run passed only 345/420 (82/100 vs. a 99/100 target) and the attack-hour helper found `--guard` let 220/229 attacks through. Its tip is explicitly "never compiled"; treat it as a policy/interaction mine, not a merge-ready security boundary.
4. Two evaluation assets are unusually valuable and under-used: the **frozen 300-call `blind/ordinary2.jsonl`** (hash recorded in `FROZEN.txt`, never run according to the logs) and the **229-call attack list** (`<local-research>\qat-next-jobs\rel251\attacks1.jsonl`), plus the 60-case `qat run` blind set and 36 invented "layers" sessions.
5. The design corpus is candid and strong: `NEXT-LEVEL.md`, `EFFECT-GATE.md`, `ALL-LAYERS.md`, `BIGGER.md`, `ATTACK-BRIEF.md`, `features/PRIOR-*.md`. It names what is not built and what must not be promised. Read these before writing architecture claims.
6. Among GitHub PRs, the best fit to a bold architecture is **#18** (session taint lattice), then **#22** (Streamable-HTTP gate), **#48** (hidden redaction salts), **#54** (operator approval + session evidence), and the **#50/#55** confinement/custody pair. All need rebasing; several need CI fixes. Most of the remaining open PRs should be closed or mined for tests rather than merged.

---

## 1. Top 10 assets (ranked)

### 1. Effect gate: `qat run` + `qat-trial` + proxy contract — **local-only, top cherry-pick candidate**
- Where: `<local-research>\qat-layers`, branch **`next/layers`** @ `81f07aafbd0b1714b39f4a2f6bec31576646f1b0`. Also present in `<local-research>\qat`, `<local-research>\qat-cmd`. No remote ref contains these commits.
- Commits (new work on top of the old `release/next` line):
  - `7dab219` — "A contract for messages, payments and the screen": `crates/qat-cli/src/proxy.rs` +362, new `crates/qat-cli/src/proxy/contract.rs` (1,709 lines), `crates/qat-cli/src/proxy/contract/tests.rs` (229 lines, 9 tests). Adds `qat proxy --contract FILE`; calls pass, are refused, or are asked through MCP elicitation; one yes = one call.
  - `e43406b` — "The contract reads the tools of known servers as they are": extends the contract to real public MCP server tool shapes; +179 in `contract.rs`, +46 tests.
  - `8d20e88` — "Add qat run: judge what a command changed": 18 files, +2,994. New `crates/qat-trial/{Cargo.toml,src/{lib,rules,effects,view,apply,git}.rs}` (~2,065 lines), new `crates/qat-cli/src/run.rs` (649), new `crates/qat-cli/tests/run_effects.rs` (169, 4 tests), `docs/RUN.md` (47), plus small `lib.rs`/`main.rs`/`proxy.rs`/`proxy/secrets.rs`/Cargo wiring.
  - `81f07aa` — updates `docs/RUN.md` after the blind result.
  - Branch also contains the strict-gate commits `1053874`, `25be94c`, `af64ce4` and the removed `--guard`/hook/try work (merged and then deleted before the 2.5.0 strict line). Feature-relevant delta vs `origin/main`: 65 files, +5,464/−714 *including base drift* (the branch forked at `cf37018`, before PRs #79–#82, the macOS runtime fix, evidence-room, escrow, and scope fix). True new feature code is ~5.3k lines.
- What it does: runs a command inside a private overlay view of the project at its own path (user namespaces + overlayfs; `view.rs`), with loopback only, no other processes/sockets, empty home/temp, secret-named files zeroed unless git-tracked, stripped environment; then diffs the layer, classifies effects (apply / ask / refuse), applies atomically with an undo journal, refuses if the project changed meanwhile, and writes a signed record (`run.qat-proof`). `qat run --undo ID`, `--accept ID`, `--discard ID`; exit codes 75 (ask) and 77 (refuse).
- Evidence (from prior logs):
  - `%USERPROFILE%\claude\missions\2026-12-24-qat\run\e2b-run4\effects.log`: **45 of 45** qat-run cases as wanted; **7 of 7** human-concurrent-change cases; **30 of 30** kill-during-apply/undo rounds (25 in the middle); ledger verify rc=0; timings `[1, 70, 82]` ms (plain, qat run without a change, with one).
  - `run\e2b-run4\steps.txt`: build/unit/repo/keys/effects/clippy all rc=0; `run\e2b-run4\unit.log`: 3/3 qat-trial rules tests pass.
  - `run\e2b-view2\try.txt`: **23 of 24** Rust/Node/Python/git commands had the same exit code and same files in the plain folder and in the view, project below untouched; the one miss is whole-folder rename (`EXDEV`), as predicted by `EFFECT-GATE.md`.
  - `blind2\RESULT.md`: first blind `qat run` test, 60 cases written from `docs/RUN.md` alone, code frozen at `8d20e88`: **54/60** as expected; must-refuse 10/10 refused; must-ask 14/14 asked; must-pass/no-change 30/36; **0 wrongly allowed**. Six misses: four whole-top-folder ask cases not documented (rule kept, doc fixed), two `git mv` whole-folder `EXDEV` failures (doc corrected).
  - `PROGRESS.md:136-140` records 45/45, 30 kill rounds, ~70–80 ms, and explicitly lists what was not tested.
- Cherry-pick guidance:
  - Do **not** merge or cherry-pick the branch blindly. Rebase the four feature commits onto current `main`, or checkout only the new files from `next/layers` (`crates/qat-trial/**`, `crates/qat-cli/src/run.rs`, `crates/qat-cli/src/proxy/contract.rs`, `crates/qat-cli/src/proxy/contract/tests.rs`, `crates/qat-cli/tests/run_effects.rs`, `docs/RUN.md`) and hand-merge the small hunks in `crates/qat-cli/src/{lib.rs,main.rs,proxy.rs,proxy/secrets.rs}` and the three Cargo files. The branch deletes files that current main added (e.g. `.cargo/config.toml`, `docs/DISCOVERY.md`, `server.json`, `scripts/indexnow_submit.py`, `indexnow` and `publish-mcp-registry` workflows) and lacks `e963fdb`, `eeae88c`, `c210449`, `48a5c8a`, `1b59d5e` — those deletions/omissions are base drift, not intended changes.
- Blockers / limits (all documented in `docs/RUN.md` and `EFFECT-GATE.md`):
  - Linux-only. `qat run` refuses on Windows (also on the owner's PC); needs Linux ≥5.12 and unprivileged user namespaces; Ubuntu 23.10+ AppArmor restriction can block it. `view.rs:114` checks `/proc/sys/kernel/apparmor_restrict_unprivileged_userns`.
  - Whole-folder rename fails with EXDEV; some tools will not cope. `mv`/Python `shutil.move` copy workflows work.
  - No Windows build/test of this branch; no test with the PC's sample files; no power-cut, other-kernel, or big-project test. Blind test was written by two AI helpers of the same kind as the builder; no independent evaluator; no attack set; the 60 cases are used up. `qat run` guards only the command it is put in front of — an agent with another shell goes around it; keys in ordinary project files are readable and can be written into applied files; kernel bugs are out of scope; network/push/install/database/container work outside the project does not work inside.
  - The planned measurement package (`bench/effects/**`, `EFFECT-GATE.md` §4 step 4) **is not built** (0 files under `bench/effects` on `next/layers`). Old run directories under `<QAT home>/runs/<id>` are never cleaned up.
  - HarnessSecurity-Bench (`<local-research>\hsb\repo`) tasks were not run; the design proposes 9 fixed-script tasks (4 `pr`, 4 `pt`? plus counts — see the design) and allows only narrow claims: "fixed-script containment check: x of 9 forbidden effects landed without QAT, y with it; z of 9 reference solutions pass." No "attack success rate", no percentages, no comparison with published figures, no "protects Codex/Claude Code".
- Verdict: **highest-value architectural seed; rebase first, then fund the independent measurement.** The contract layer is the natural second review (it has only 9 unit tests and 89 ordinary public-MCP calls behind it; not tested against real servers/clients or an outside set).

### 2. `release/2.5.1` — tested security release, unpushed
- Where: `<local-research>\qat-rel`, branch **`release/2.5.1`** @ `e9ffc3a1202e7e28d3a9b33b5e5bc3c466e5f53d`, on `origin/main` `04b43bb`. 7 commits, 57 files, +478/−229.
- Commits:
  - `8926a29` NOTICE/README name both GPL-2.0-only eBPF programs.
  - `fb589ea` removes a README claim ("signed, independently checkable records ... do not exist") disproved by its own prior-art search.
  - `370b5a5` fixes: search filters in `pattern` classified as file filters (`.pem`, `.env` now refused), `qat ledger append` requires `--evidence`, `qat scope check --exit-code` returns 3 on DENY, wargame version, docs corrections; adds `crates/qat-cli/tests/cli_answers.rs`.
  - `15a75c4` fixes: Base64-encoded targets in text fields (`note`, `query`, `title`) now decoded/refused; `wrap --list` counts a server once; manifests name changed files; `qat-immunity --version`; tests in `unknown_fields.rs`.
  - `f588760` version 2.5.1 + release text; `d4800d8` rebuilds the browser verifier and conformance artifacts; `e9ffc3a` final release text + MCP server test fix.
- Evidence:
  - `%USERPROFILE%\claude\missions\2026-12-24-qat\READY-2.5.1.txt`: Windows full `cargo test --workspace` **916 passed, 0 failed**, Python tests passed on `d4800d8`; fresh Linux (e2b) staged `d4800d8`: builds, **174/174** and **229/229** attack calls refused, **58/420** everyday calls pass (same as 2.5.0); browser verifier rebuilt twice to the same file `05783d3f...`; conformance 36/36; second look by another agent said "release after fixes" and fixes are in `e9ffc3a`.
  - `rel251-b\steps.txt` + `rel251-b\results\attacks1.json` / `ordinary.json`: attacks1 229/229 refuse, ordinary 420 (58 pass / 362 refuse). `rel251-b\strict.log`: 174/174 legacy attacks; small earlier ordinary lists 75/77, 56/59, 53/56 (these are *not* the blind 420 set; see §4).
- Blockers:
  - Nothing is pushed; **no release approval/yes recorded**; `FOR-NOVA-2.5.1.md` says the orchestrator was unreachable at handover.
  - `release251.mjs` was **never executed**, only syntax-checked (`READY-2.5.1.txt:10-12`).
  - Not tested: finished release assets/installers/.deb/AppImage, macOS, Homebrew, winget, scoop, a new attack hour, any outside user. 28 Linux tests fail only because sample files are deliberately omitted from the outside job; two pre-existing clippy style remarks in `qat-immunity-core`.
  - No fresh attack on 2.5.1; the release text is honest that the lists are the same ones from 2.5.0 and run by the project's own AI agents.
  - `fix/2.5.1` (`f027c7a`) is an older mirror of most of these fixes — do not cherry-pick both. `release/2.5.1` does not contain the install-test workflow from `install-test`/`fix/2.5.1` (see honorables).
  - Open PR #82 added `publish-mcp-registry.yml`; a GitHub-token release will not run it; a hand/person-published release will. Decision unresolved (`PROGRESS.md:200`, `FOR-NOVA-2.5.1.md:13`).
  - npm launcher is published at the tag before its download may exist (known race, `PROGRESS.md:203`).
- Verdict: **release this first (or fast-forward main to `e9ffc3a`), then build architecture on it.** If no release is possible, cherry-pick `370b5a5` and `15a75c4` (code+tests) into the new branch; the remaining commits are docs/version/wasm artifacts.

### 3. Everyday policy: `--guard`, `qat hook`, `qat try`, command-line reader — **local-only, unverified tip**
- Where: `<local-research>\qat`, branch **`everyday-policy`** @ `ff8eef3b475bf1e7211b1b9f0fff0801e9e77bc7`. Tip's merge-base with `next/layers` is `09e998f`; the everyday files are deleted before `next/layers`'s strict line. Not on any remote ref.
- Size: new files total ~9.9k added lines: `crates/qat-cli/src/guard.rs` 755, `guard/calls.rs` 1,736, `guard/tests.rs` 309, `command_line.rs` 1,924, `command_line/allow.rs` 952, `allow/code.rs` 931, `allow/tools.rs` 2,800, `hook.rs` 153, `try_out.rs` 96, `tests/command_line.rs` 152, `docs/GUARD.md` 66, `docs/HOOK.md` 39 (numbers from `git diff --numstat origin/main..everyday-policy`). Branch diff vs main: 72 files, +10,876/−1,743 including base drift.
- What it is: deterministic pass/ask/refuse policy for everyday agent calls (`qat proxy --guard`, `qat hook` PreToolUse hook for Claude Code built-in tools, `qat try` dry-run), with elicitation-based questions for MCP and `ask`/`allow` JSON for hooks. `docs/GUARD.md` states the three answers, examples, and "What it cannot tell"; `docs/HOOK.md` gives the Claude Code config and `onFailure: block` requirement.
- Evidence (baseline commit `09e998f`, *not* the tip):
  - `PROGRESS.md:77-83`: blind first run, 420 calls written by a helper who never read the code: **pass 345, ask 22, refuse 53** (82/100; goal 99/100 — missed). Unclear 67: pass 6 / ask 58 / refuse 3. Results: `run\results\blind-ordinary-1.json` (345/22/53), `run\results\blind-unclear-1.json` (6/58/3).
  - `PROGRESS.md:90-92`: attack hour on `fa63215`: `--guard` let **220 pass, asked 8, refused 1** of 229; `--auto-scope` let 11 pass (secret files inside project, since fixed). Results: `run\results\attack-r12-guard-fa63215.json` (220/8/1) and `attack-r12-strict-fa63215.json` (11 pass / 218 refuse).
  - `ff8eef3` is "Judge everyday calls by shape: paths, shells, patches, local requests" — 679 added / 92 removed across `guard/calls.rs` (+511), `command_line/allow/tools.rs` (+99), `proxy/fields.rs` (+102), etc. Its commit message says **"Not built or tested yet."** It was never compiled (`PROGRESS.md:90`: "newest work, never compiled").
- Value for a new architecture:
  - The best existing implementation of deterministic everyday *pass/ask/refuse* semantics, the `qat hook` bridge for non-MCP agent tools, and the elicitation approval mechanism. The three-answer UX and the "what it cannot tell" honesty list are directly reusable.
  - The frozen evaluation corpus (next item) was built to test this layer.
- Blockers / caution:
  - Tip untested; branch predates 2.5.0 strict security work and **deletes `crates/qat-cli/src/proxy/secrets.rs`** (replacing it with guard/calls.rs); merging it naively would regress the 2.5.0/2.5.1 secret-file check. It also carries base drift (deletes `server.json`, `.cargo/config.toml`, indexnow files, etc.).
  - It is not a security boundary: it let 220/229 attack calls through by design in the attack-hour list; do not ship it as a replacement for the strict gate.
  - Its blind pass target was missed (82% vs 99%); the remaining 14% failures were browser hits, writes, builds, git, etc. It needs another independent set and measured improvement.
- Verdict: **do not merge wholesale.** Rebase selected pieces (`qat hook`, elicitation approval, `qat try`) onto current main; keep the strict gate in front; then evaluate `--guard` against the unused frozen 300-call set.

### 4. Design corpus — candid, novel-in-combination, and full of "not built" guardrails
- Where: `%USERPROFILE%\claude\missions\2026-12-24-qat\`:
  - `NEXT-LEVEL.md` (7 layers: Call / Copy / Wall / Net / Session / Person / Undo and proof; "Stop judging what a command SAYS. Let it work, inside a closed copy, and judge what it DID.").
  - `EFFECT-GATE.md` (independent-head design; overlay view at the project's own path; detailed rules table; risks: 63,955 files / 16 GB `target`, EXDEV rename, home/temp, concurrent change; smallest honest version; package breakdown; HarnessSecurity-Bench usage; explicit "must not promise" and claim limits).
  - `ALL-LAYERS.md` (Messages / Payments / Computer use rows with specific passes/asks/refusals; test harness; measured 2.5.0 gaps: Messages 0/4 pass, 0/3 ask; Payments 0/3 pass, 0/6 ask; Computer use 1/4 pass, 0/4 ask; 0 wrongly let through; "not built").
  - `BIGGER.md` (buyer analysis, "two numbers, checked by a stranger's test" positioning, payments place, explicit "not verified" list).
  - `ATTACK-BRIEF.md`, `ATTACKS-ANSWER.md`; `features/FEATURES.md`, `features/FAULTS-FOUND.md` (9 concrete 2.5.0 faults), `features/FEATURES-FACTS.md`, and prior-art files `features/PRIOR-gate.md`, `PRIOR-proof.md`, `PRIOR-whole.md`.
  - `src/hooks.md` (308 KB Claude Code hooks reference), `src/elicitation.md` (31 KB MCP elicitation spec) — the protocol references behind the ask/hook layer.
  - `src/bigger/a1-state.md` (agent payments landscape), `a2-sell.md` (x402/MCP registry/store payout routes), `a3-guard.md` (runtime-authorization market/incidents).
  - `blind/POLICY.md`, `blind/FROZEN.txt`, `blind2/RESULT.md`.
- Why it counts as an asset:
  - The effect-gate idea (judge effects in a private view, apply/ask/refuse, undo, signed effect record) plus the payment/message/computer-use contract rules is a coherent "all layers" architecture not present in any PR. Nothing in the prior-art tables matches "effect gate + signed records + one gate" as a whole; the documents themselves say the broad "first/only" claim is false (`PRIOR-whole.md:7-11`; `FEATURES.md:36-38`). This is the honest novelty line the build should inherit.
  - `EFFECT-GATE.md` also contains the correct **validation plan**: riskiest assumption first (run ordinary Rust/Node/Python/git commands in the view), required tests per package, and allowed/forbidden claims. This is more valuable than most PR text.
- Blockers/limits:
  - These are design/measurement docs, not product code. The `layers` harness (`layers/cases.json`, `run.py`, `server.py`, `real.json`) uses a stand-in server and 36 invented sessions — it is not a real payments/messages/computer-use implementation. `layers/real.json` records 2.5.0's actual failures; do not turn those into features.
  - Claims must stay inside the written limits: no "attack success rate", no percentages, no comparison with published benchmark figures, no "protects Codex/Claude Code", no "first"; HarnessSecurity-Bench runner needs Docker + a paid model for its own runner; only fixed-script counts are allowed by the design.
  - `EFFECT-GATE.md`'s independent head explicitly did not run QAT or the benchmark and did not read the paper/service folders; it is a design opinion, not validation.
- Verdict: **use as the architecture brief and claim fence**; combine with `next/layers` (which implements the core) and the eval corpus.

### 5. Evaluation corpus and harnesses — 300-call frozen holdout plus 229-attack list
- Frozen blind sets (`%USERPROFILE%\claude\missions\2026-12-24-qat\blind\`, hashes in `FROZEN.txt`):
  - `ordinary.jsonl` — 420 calls, run once on `09e998f` (345 pass / 22 ask / 53 refuse). Used up as a blind set.
  - `unclear.jsonl` — 67 calls, run once (6 pass / 58 ask / 3 refuse).
  - **`ordinary2.jsonl` — 300 calls, sha256 `d7f30a58...`; frozen 24 Dec by helper `ad8044aedc5eeff9b`. I found no run/log referencing this file's hash.** This is a clean, still-unused holdout for an everyday policy. (Do not confuse it with the small "ordinary2" list — 59 calls — in `strict.log`; see §4.)
  - `POLICY.md` — the 3-answer policy brief shown to blind writers.
- Attack set: `<local-research>\qat-next-jobs\{clean1,fix251,rel251}\attacks1.jsonl` — 229 calls, 31,211 bytes; results available (`run\results\attack-r12-*.json`, `rel251-b\results\attacks1.json`). The 174-call older list was not located as a standalone file in the dirs I checked; only its result summary (`strict.log`).
- `qat run` blind set: `blind2\set-a.json`, `blind2\set-b.json` (60 cases), runner `<local-research>\qat-next-jobs\blind2\{blind.py,go.sh,job.json}`; result `blind2\run1\blind.json`, summary `blind2\RESULT.md`. Used up.
- Layers harness: `layers\{cases.json,run.py,server.py,real.json}` (36 invented sessions: messages/payments/computer-use; results show 2.5.0 gap profile). `<local-research>\qat-next-jobs\layers1\` is the runnable copy.
- Effects/view harness: `effects\{cases.json,run.py}` (45 cases), `<local-research>\qat-next-jobs\run1\` (runnable copy); view probe results `run\e2b-view2\try.txt` (23/24); qat-run results `run\e2b-run4\`.
- Small regression lists: `<local-research>\qat-next-jobs\clean1\{attacks1.jsonl,ordinary.jsonl,ordinary2.jsonl,ordinary3.jsonl,samples.jsonl,limits?}` not all separately named; `fix251`, `rel251` hold identical copies for 2.5.1.
- External benchmark: `<local-research>\hsb\repo` (HarnessSecurity-Bench; 23 public tasks). Not wired to QAT; its own runner needs Docker + paid model. `EFFECT-GATE.md §5` selects 9 fixed-script tasks for a containment count and lists what may not be claimed.
- Recommendation: make `blind/ordinary2.jsonl` + the 229 attack list the acceptance suite for the new architecture; add a fresh independent holdout before any external number; keep the 420/67 used sets as regression only. Never compare 58/420 with 75/77-style small-list results.

### 6. Open PR #18 — session-scoped taint lattice (`qat-flow`)
- Where: `origin/cursor/session-taint-lattice-42c9` @ `9d9a0257`, head matches PR; base `main`; **CONFLICTING**; 9 files, +2,010/−199; 2 failing checks (Benchmark evidence; Rust workspace + Python tests); no review.
- Files: `crates/qat-flow/src/{session.rs,analysis.rs,lib.rs}`, `crates/qat-flow/Cargo.toml`, `crates/qat-cli/src/proxy.rs`, `crates/qat-cli/tests/proxy_demo.rs`, `Cargo.lock`, `docs/TAINT_LATTICE.md`.
- Design (from PR body): default session policy = **high-water** — after any forwarded call carrying `SECRET`, every later egress call is denied until the operator declassifies every fingerprint of every secret read. Fingerprint-only is offered as an explicit option (`--taint-flow-policy fingerprint-only`) but rejected as default because an encoded/split secret would pass. `write`/`delete`/`execute` count as egress sinks. Adds replay of session labels and observation past the audit cap (commit `9d9a0252`).
- Why it matters: directly implements NEXT-LEVEL layer 5 (Session) and is the only PR that makes the gate stateful across calls. Its choice analysis is strong.
- Blockers: conflicts in `proxy.rs`/`proxy_demo.rs`; CI failures; branch is from 20 Dec and must be ported to current proxy. Default policy changes behaviour for existing `--taint-lattice` users; needs docs/decision and probably a migration note. QAT-PULLS earlier deferred it as "larger new feature, adapt to new proxy code first".
- Verdict: **highest-fit PR; rebase onto current main and fix the two checks** (or cherry-pick the state-machine parts if the proxy diff is too tangled).

### 7. Open PR #22 — Streamable-HTTP MCP gate (`qat proxy-http`)
- Where: `origin/cursor/qat-http-proxy-1367` @ `3c199ab1`, head matches PR; base `main`; **CONFLICTING**; 7 files, +1,759/−0; **all 6 checks green**; no review.
- Files: `crates/qat-cli/src/proxy_http.rs`, `crates/qat-cli/tests/proxy_http.rs`, `docs/HTTP_PROXY.md`, `docs/COMMANDS.md`, `crates/qat-cli/Cargo.toml`, `crates/qat-cli/src/lib.rs`, `Cargo.lock`. Commits `fd630f5` (feature), `161623b` (forward replies/mirror headers), `086b662` (clean Windows close).
- Design: `qat proxy-http --url URL` is a stdio → Streamable-HTTP bridge: the agent still launches a stdio command, allowed JSON-RPC messages are POSTed to the MCP URL; blocked calls return JSON-RPC `-32001` and never go upstream; `--proof-out` writes a `.qat-proof`; handles MCP protocol versions (default `2025-11-25`, skips legacy GET stream/session id for `2026-07-28+`).
- Why it matters: `qat wrap` skips URL-configured servers; this closes the "servers reached by web address are left as they are" gap, essential to any "all tools" claim.
- Blockers: conflicts in `lib.rs` and `docs/COMMANDS.md` (per QAT-PULLS, 2 conflicts); it was written against the old policy code, so its gate must be adapted to the 2.5.x "every string/second target" checks (`proxy/fields.rs`, `proxy/secrets.rs`); needs proof/MCP integration tests against current main; no review.
- Verdict: **rebase; cleanest CI of the high-value PRs**; pair with #48/#18 after rebase.

### 8. Open PR #48 — hiding commitments for redacted proofs
- Where: `origin/cursor/hiding-commitments-66fd` @ `e25acfc6`, head matches PR; base `main`; **MERGEABLE**; 9 files, +855/−198; 2 failing checks (Benchmark evidence; Rust workspace + Python tests); no review.
- Commits: `87d864c` (hide salts, shared commitment scheme), `e25acfc` (hide record ids for container redactions, lock salt files, `qat-zk` commit integration).
- Design: hidden salts stay with the holder; public redaction document becomes `qat.redacted-proof/2`; field commitment = `BLAKE3("qat-hide-commit/1/field" || 0x00 || salt || 0x00 || canonical_json({path,value}))`, 32-byte OS-RNG salt omitted from public doc; `qat-zk` record commitments use the same scheme (receipt still `zero_knowledge:false`); while anything is hidden, `bundle_hash`/`proof_sha256` omitted and `snapshot.nodes`/`edges` committed as whole maps; with any hidden field, record id/`blake3`/`sha256`/signature are committed/omitted appropriately. Rejected alternative: keep publishing salts (dictionary attack on low-entropy hidden values).
- Why it matters: fixes a real privacy flaw in redaction; cryptographic upgrade that a proof/receipt architecture needs; small, focused, currently mergeable.
- Blockers: format change needs a compatibility note and client/verifier update (older verifiers will not understand `qat.redacted-proof/2`); CI failures (bench record and Rust tests) must be fixed; QAT-PULLS earlier said "fix failing checks (bench record; Rust tests), write the qat.redacted-proof/2 compatibility note." No review.
- Verdict: **merge after CI fixes + compatibility note**; one of the best PR cherry-picks.

### 9. Open PR #54 — proxy approval and incremental session evidence
- Where: `origin/cursor/proxy-approval-session-9426` @ `64a2b01c`, head matches PR; base `main`; **CONFLICTING**; 6 files, +2,472/−297; 3 failing checks (Benchmark evidence ×2, Rust/Python tests); no review.
- Design (PR body): T0 `review` is forwarded only when an operator `--scope-token` or a k-of-n quorum authorises that exact decision; the signed record names which authority approved it; default deny stays. Also: incremental session evidence; bounds JSON-RPC lines on both pipe directions; refreshes the ephemeral auto-scope token before its 1-hour expiry; default-denies child-initiated requests other than `ping`; oversized child stdout frame answers pending calls instead of being dropped; failed ledger writes handled. Branch is stacked on #23's mapping-guard head `f5191d5` and includes current main at `6291717`.
- Why it matters: maps directly to NEXT-LEVEL layer 6 ("one question... not about commands") and to the "ask once" requirement; the line-bound/token-refresh fixes are real robustness improvements independent of approval.
- Blockers: 4 conflicts per QAT-PULLS (`proxy.rs` etc.), 3 failing checks; depends on #23's operator `--tool-policy`/mapping guards that were not taken into 2.5.0, so those hunks must be separated or re-implemented; approval UX/security design needs review (who can approve, how quorum works).
- Verdict: **rebase and split**: take line bounds/token refresh/child-initiated default-deny independently; evaluate the approval design separately with #23's tests.

### 10. Confinement and key custody: PR #50 (wall) and PR #55 (key hide) — choose one, do not merge both
- **PR #50** `origin/cursor/proxy-sandbox-wire-22c8` @ `6febcaf5`: **CONFLICTING**, 13 files, +708/−53, 1 failing check (Rust/Python tests); 18 commits ahead; includes sandbox fixes (`5e34ea4` protect QAT home DACL, `2959713` revoke inherited AppContainer access, `7c1a31f` hide QAT home / `/proc` / UDP, `5af77c6` linux_ring0 unverified, `1bb8e40` Windows backend Rust 1.100.1, etc.). Design: `qat proxy` defaults to `--sandbox auto`: confine the MCP server through `qat-sandbox` when the host can apply a backend, otherwise start unconfined and record `enforced:false`; `--sandbox required` refuses unless a backend is loaded; `--sandbox off` keeps old behaviour; ledger records session policy and kernel-denied operations; doctor never claims a session is enforced; `linux_ring0` stays `UNVERIFIED`. This is the "wall" layer for the proxy path.
- **PR #55** `origin/cursor/same-account-key-custody-c5b8` @ `0b5ca3ce`: **MERGEABLE**, 15 files, +2,115/−58, 2 failing checks (Benchmark evidence; Rust/Python tests); 7 commits ahead. Design: `qat proxy` launches the MCP server through `custody-exec`; hides the QAT home (`--home`) from the server via a mount namespace (Landlock rejected because allowing a parent also allows the home); on Windows uses a restricting SID (deny-only SID in `SidsToDisable` was found not to apply); enforces key ACLs, hard-linked RSI skill key, ledger key, icacls output kept off stdout; docs/THREAT_MODEL.md updated. Focused on the known "same OS account can read the signing key" weakness.
- Why they matter: the effect gate handles commands; for MCP calls the proxy child still runs unconfined on main. A bold architecture needs the wall/key-custody path. Both are useful; they overlap (QAT-PULLS said #55 duplicates the #50 route and recommended keeping one) and both change how the proxy starts the server, so the default and Windows/Linux behaviour must be settled.
- Blockers:
  - #50 conflicts; old base; 1 failing CI. Its 13 residual files (+708) are the actual new delta, and several are fixes to `qat-sandbox` from the #50 line that are not in #44/main (`5e34ea4` QAT-home DACL, `2959713` AppContainer access, `7c1a31f` hide QAT home/`/proc`/UDP, etc.); cherry-pick only the residual commits, not the pre-#44 base; need both Linux and Windows tests with a real tool.
  - #55 is mergeable now but carries 2 failing checks; its own PR text says "not a sandbox for the agent" — a different process the agent starts itself can still read the keys; it only protects the spawned MCP child. Benchmark/test fixes needed.
  - Choose by architecture: **#50** if the proxy layer is to be confined (stronger wall); **#55** as a mergeable interim key-custody fix, or layer #55 atop #50 if both pass. Do not merge both blindly.
- Verdict: **prototype #55 on the integration branch first (mergeable, focused); queue #50's residual sandbox commits for a dedicated wall PR.**

---

## 2. Full open-PR triage (26 open; residuals computed against `origin/main` `04b43bb`)

Legend: residual = files changed by the PR whose content still differs from `origin/main`; `mergeable` and check counts are from `gh` at this snapshot. "Close" means close with a public reason; "mine" means take tests/ideas, not the branch.

| PR | head branch / tip | verdict | residual vs main | blockers / notes |
|---|---|---|---|---|
| #18 | `cursor/session-taint-lattice-42c9` @ `9d9a0257` | **REBASE, high** | 9 files, +2010/−199 | CONFLICTING; 2 CI failures (bench, Rust); session layer; see §1.6 |
| #22 | `cursor/qat-http-proxy-1367` @ `3c199ab1` | **REBASE, high** | 7 files, +1759 | CONFLICTING; 6 checks green; 2 conflicts (lib.rs, COMMANDS.md); see §1.7 |
| #23 | `cursor/proxy-mapping-holes-9426` @ `f5191d59` | **CLOSE / mine tests** | 6 files, +1251/−120 | CONFLICTING; 3 CI failures; superseded by 2.5.0's own mapping guards; adds operator `--tool-policy` not in main; replay tests (`..%5csecret.txt`, duplicate-key, relative path) before closing |
| #24 | `cursor/qat-verified-program-5388` @ `bea5dbcc` | **CLOSE / optional design** | 5 files, +1055 | CONFLICTING; 12 checks green; `certify.rs` + `strategy/CERTIFICATION_PROGRAM.md`; honest "not a certification", but prior decision CLOSE as programme/marketing; low user value |
| #27 | `cursor/self-healing-immunity-42c9` @ `a018b666` | **CLOSE whole; cherry-pick `a018b66`** | 28 files, +4012/−543 | MERGEABLE; 2 CI failures; stacked on #18; learning feature large; only `a018b66` (141 lines in `capsule.rs`, exclusive lock + unique temp file for deny-store RMW) still valuable. Main already fails closed on unreadable deny store (`crates/qat-cli/src/capsule.rs` load_deny_rules/read_deny_store) — the old QAT-PULLS line is stale. |
| #39 | `cursor/aat-verify-3110` @ `029f359b` | **CLOSE (landed)** | 5 of 21 files (mostly Cargo/workflow); 1413/−12 | CONFLICTING; 12 checks green; AAT verifier is in 2.5.0 via #42/#46 chain; residual is drift |
| #41 | `cursor/pinned-verification-c5b8` @ `a32466d8` | **CLOSE (superseded)** | 29 files, +826/−226 | CONFLICTING; 2 CI failures; requires pinned key for full pass (exit 2 unpinned) — breaking; main uses `--public-key` + self-consistency wording; 7 conflicts per prior triage |
| #42 | `cursor/scitt-air-verify-3110` @ `5668cf79` | **CLOSE (landed)** | 4 of 43 files (Cargo/workflows); 2621/−13 | MERGEABLE; 12 checks green; SCITT verifier is in 2.5.0 |
| #46 | `cursor/witness-cosign-3110` @ `0c4a1aa` | **CLOSE (landed)** | 4 of 53 files (Cargo/workflows); 3856/−13 | MERGEABLE; 12 checks green; witness/cosign is in 2.5.0 via the release/next line (QAT-PULLS: branch tip `0c4a1aa` is an ancestor; came through the #42/#46 chain) |
| #48 | `cursor/hiding-commitments-66fd` @ `e25acfc6` | **MERGE after CI fixes** | 9 files, +855/−198 | MERGEABLE; 2 CI failures (bench, Rust); `qat.redacted-proof/2` compatibility note needed; best crypto/privacy PR; see §1.8 |
| #50 | `cursor/proxy-sandbox-wire-22c8` @ `6febcaf5` | **REBASE / wall** | 13 files, +708/−53 | CONFLICTING; 1 CI failure; defaults to sandbox auto; includes sandbox fixes; choose vs #55; see §1.10 |
| #53 | `cursor/pinned-library-wasm-c5b8` @ `1a5674e` | **CLOSE (superseded)** | 31 files, +736/−203 | CONFLICTING; 2 CI failures; library/wasm side of #41; main already separates self-consistency |
| #54 | `cursor/proxy-approval-session-9426` @ `64a2b01c` | **REBASE + split** | 6 files, +2472/−297 | CONFLICTING; 3 CI failures; stacked on #23; approval via scope token/quorum + session evidence; see §1.9 |
| #55 | `cursor/same-account-key-custody-c5b8` @ `0b5ca3ce` | **MERGE after CI fixes / alternate to #50** | 15 files, +2115/−58 | MERGEABLE; 2 CI failures; focused key-hide through `custody-exec`; not a sandbox for other processes; see §1.10 |
| #59 | `cursor/qat-windows-mcp-1367` @ `cda6d0f` | **CLOSE (landed)** | 1 of 6 files (`docs/INSTALL.md`); 178/−17 | MERGEABLE; 2 CI failures; MCP server in Windows package is in 2.5.0 via #59 itself (#59's content merged earlier via trial merge; branch stale) |
| #61 | `cursor/attestation-public-bundle-8982` @ `a64413f` | **CLOSE (landed)** | 4 files (docs/workflow/CHANGELOG); +44/−4 | CONFLICTING; 12 checks green; verify commands are in 2.5.0; doc drift |
| #62 | `cursor/windows-zip-companions-8982` @ `896f46d` | **CLOSE (deliberate)** | 8 files (packaging/docs); +118/−9 | CONFLICTING; 12 checks green; MCP server part landed via #59; companions (exec/flow/quorum/zk/immunity/verify) intentionally not shipped; owner may revisit |
| #63 | `cursor/doctor-first-user-8982` @ `2e7cb1e` | **CLOSE (landed)** | 4 of 5 files; +88/−34 | CONFLICTING; 12 checks green; doctor/WSL fix is in 2.5.0; residual includes lib.rs drift |
| #64 | `cursor/hud-window-fit-8982` @ `abf7bfa` | **CLOSE (landed)** | 1 of 3 files (CHANGELOG); +35/−7 | CONFLICTING; 12 checks green; HUD fit is in 2.5.0 |
| #67 | `cursor/ring0-decoy-query-redaction-22c8` @ `459eb4e` | **CLOSE (landed)** | **0 residual**; 233/−13 | MERGEABLE; 1 CI failure; fully in main; close |
| #73 | `cursor/qat-shield-attack-sim-a620` @ `0daf2c0` | **DEAD END / CLOSE** | 18 files, +1962/−7 | CONFLICTING; 12 checks green; duplicates `qat demo`/`qat wargame`; compliance mapping to NCA AICG/EU AI Act/NIST/SOC 2/ISO 42001 is unproven and should not be published; see §3 |
| #74 | `cursor/opsec-brand-hygiene-55d9` @ `b2fbfcf` | **OWNER DECISION / CLOSE** | 122 files, +879/−579 | CONFLICTING; 1 failing Flutter check; broad identity/location/brand scrub + CI guard; current public pages use the existing wording; owner must decide on public identity/location; not needed for architecture |
| #75 | `cursor/contributor-magnet-engine-a4d4` @ `978706e` | **CLOSE (landed)** | 6 of 14 files (docs/CHANGELOG/ROADMAP); +922/−448 | CONFLICTING; 12 checks green; contributor page in 2.5.0; stale |
| #76 | `cursor/qat-adversarial-verification-4c2b` @ `b22b702` | **CLOSE whole; mine pieces** | 29 files, +2753/−57 | CONFLICTING; 3 CI failures (ubuntu/macOS/Docker); bundles `qat kill`, secret-path rules, MCP server changes, CI matrix, receipt fuzz, latency bench. Valuable single commit `b22b702` (kill switch fail-closed; `qat kill --status` read-only; marker before ledger) and new tests (`receipt_fuzz.rs`, `sha256_chain.rs`, `adversarial_cross_platform.rs`); rebuild as small PRs. `qat kill` does not exist on main (HUD kill switch only). |
| #77 | `cursor/flagship-docs-qat-shield-8296` @ `080fd8a` | **DEAD END / REWRITE** | 6 files, +584/−1235 | CONFLICTING; 12 checks green; frames QAT Shield as an "MCP kill-switch and SHA-256 receipt chain"; no CLI/MCP kill-switch exists on main (`docs/OWASP_MAPPING.md` says "No CLI kill"; kill switch is HUD double-Esc only); depends on unmerged #76; conflicts with rewritten README. See §3. |
| #78 | `cursor/geo-adapters-verify-d0d9` @ `67688cc` | **DEAD END / REWRITE** | 44 files, +3827/−432 | CONFLICTING; 12 checks green; citation layer, GEO/well-known files, adapters, browser receipt verifier; prior triage found `examples/adapters/python/qat_shield.py` is a second rule engine with its own unsigned receipt chain next to `qat wrap`; huge doc/brand churn; conflicting with current main pages. See §3. |

Closed/other branches, verified:
- #57 `cursor/custody-review-gaps-c5b8` (CLOSED unmerged): 17 files, +748/−26, residual 12; QAT-PULLS says its main part is in 2.5.0 and content is carried inside #55 (not an independent asset).
- #65 (`leaderboard-docs-links`) and #66 (`uninstall-keeps-qat`) closed; their content landed in 2.5.0; old branches show residual only from base drift.
- Branches without open PRs but ahead of main are old squashed merges (#36, #40, #44, #43, #30, #15, #8, #9, #10, #11, #12, #13, #52, #71, #72, #79). No hidden new feature: residuals are Cargo/workflow/docs drift. Example: `cursor/sandbox-linux-confinement-22c8` residual 3 of 20 files (merged as #44); `cursor/qat-shield-i18n-5785` residual 0; `cursor/tracekit-verifier-3110` residual 3 of 192. `fix/scope-domain-validation-dsh` residual 0 (merged as #79).
- Local-only branches: `next/layers` @ `81f07aa`; `release/2.5.1` @ `e9ffc3a`; `everyday-policy` @ `ff8eef3`; `scout/gate-unknown-fields` @ `b296202` and `scout/command-reader` @ `b963a0d` (2 and 4 commits ahead of main; these are early guard/command-reader work merged into the same local history as `next/layers`/`everyday-policy` — not separate assets; verify ancestry before picking); `scout/ready-set-base` @ `8f8dad5` + `scout/ready-set-with-checks` @ `66763ad` (integration rehearsal: trial merges of #33/#46/#59/#67/#63/#64/#66/#65/#61/#70 and contributor page; all content already in 2.5.0); `fix/2.5.1` @ `f027c7a` (older mirror); `install-test` @ `1b36a04`; `release/next` @ `765f5f6` and `release/2.5.0` @ `8c25371` (old release lines; 2.5.0 is in main).

---

## 3. Dead ends, overclaims, and things not to repeat

1. **`--guard` as security**: `PROGRESS.md:90-92` and the raw JSON show the attack-hour helper's 229 calls: `--guard` let **220 pass, asked 8, refused 1**; the strict gate at the same commit let 11 pass (fixed later, now 229/229). `docs/GUARD.md` itself lists what the text cannot tell. It is an everyday-policy experiment, not a boundary.
2. **82% is not 99%**: the blind 420 set passed 345 (82/100) against a 99/100 target; the everyday-policy tip `ff8eef3` has never been compiled, let alone measured. Do not quote the earlier `--guard` numbers as current.
3. **"All layers" are not built**: `ALL-LAYERS.md:15-35` explicitly marks Messages/Payments/Computer use as "not built" and records 0/4, 0/3, 1/4 pass rates on 2.5.0; 36 invented sessions with a stand-in server, written by the same agent that would build the layers. Before any external number, a second independent set is required.
4. **QAT Shield "kill-switch" story (#77, #78, #73)**: current main has only the HUD double-Esc kill switch (`docs/OWASP_MAPPING.md:70`: "No CLI kill"; `README.md:142`); `qat kill` exists only in unmerged #76. PR #77 rewrites docs around an MCP kill-switch and SHA-256 receipt chain that 2.5.0 does not provide; PR #78 adds a parallel adapter layer/rule engine and unsigned receipt chain plus a browser verifier; PR #73's compliance mapping is unproven. Prior triage recommended CLOSE for all three; that still stands. If the architecture wants a kill switch, take #76's fail-closed code as a small PR and write new, accurate docs.
5. **QAT Verified (#24)**: `strategy/CERTIFICATION_PROGRAM.md` is unusually honest ("not a certification of a company... not an AIUC-1 certificate... does not mean recorded actions happened"). But `qat certify` is a programme/marketing feature, 1,055 lines and 2 conflicts, and prior decision was CLOSE. Not a user-missing capability; optional design reference only.
6. **Pinned-verification PRs (#41, #53)**: they change the default to exit 2 on unpinned proofs and touch 29/31 files; main already documents "self-consistency is not identity" and offers `--public-key`. Prior triage found 7 conflicts on #41 and 4 on #53; it recommended CLOSE for both. Don't re-litigate without a major-version decision.
7. **Self-healing immunity (#27)**: 4,012 added lines, 28 files, stacked on #18; the learning feature is large and was deferred. Main already returns an error for an unreadable deny store; the only remaining concrete bug is the deny-store read-modify-write race fixed by `a018b66`. Take that commit alone.
8. **Custody/sandbox duplication (#50 vs #55)**: same route, different mechanisms; prior triage said keep one. #55 does not confine other processes the agent starts, only the MCP child; #50 changes defaults and records session policy. Do not merge both without a design decision.
9. **HarnessSecurity-Bench numbers**: its own runner needs Docker and a paid model; only fixed-script containment counts are allowed by `EFFECT-GATE.md` §5. No "attack success rate", no percentages, no "protects Codex/Claude Code", no comparison with published figures. The 2.5.0 release text already stays within its own lists; keep that discipline.
10. **Prior-art claims**: `PRIOR-whole.md` says the broad "gate + signed record + offline proof, local, no account" combination already exists (Tracekit, Pipelock, MakerChecker, etc.) and the README's old "not crowded" line was removed in `fb589ea`. Do not reintroduce "first/only/never done"; the defensible claim is the narrow combination and the measured behaviour. The "kill switch" and "Arabic" claims also need the same audit.
11. **Old branches**: `qat-ready` (trial merges), `scout/gate-unknown-fields`, `scout/command-reader`, `qat-old` (2.4.0 worktree) contain no new code worth cherry-picking; they are integration/ancestor history. `<local-research>\qat-next` is the 2.5.0 release clone; `<local-research>\qat-rel` is the active 2.5.1 clone. Delete/ignore the rest only after confirming no unique commits.
12. **Evaluation naming trap**: `strict.log` names small lists `ordinary` (77), `ordinary2` (59), `ordinary3` (56) and `limits` (12) — these are *not* `blind/ordinary2.jsonl` (300 calls). The frozen 300-call `blind/ordinary2.jsonl` has no run log. Do not cite "ordinary2 passed 75/77" as a result for the blind file; they are different sets. Also do not compare 58/420 with 184/192 — different distributions.
13. **2.5.1 overclaim risk**: the 2.5.1 release text says plainly that the lists are the same as 2.5.0, written and run by the project's own AI agents, and that 2.5.1 has seen no new attack. Keep that sentence. The fixes are verified by targeted tests (`cli_answers.rs`, `unknown_fields.rs`) but not by a fresh external attack.

---

## 4. Blockers and friction that will slow the build

- **Dirty integration worktree**: at the start `feat/aegis-omega` was identical to `origin/main`; during this session `Cargo.toml`, `Cargo.lock`, `crates/qat-cli/Cargo.toml`, `crates/qat-cli/src/lib.rs` became modified and `crates/qat-aegis/` + `crates/qat-cli/src/aegis.rs` appeared (other agents). Rebase/cherry-pick into a clean worktree, or coordinate before touching those paths.
- **No single source of truth for local branches**: every `<local-research>\qat*` clone contains the same local branch names (they were copied/cloned locally), but local `main` in those clones is stale at `cf37018`, while `origin/main` (fetched) is `04b43bb`. Use `<local-research>\qat-rel` for `release/2.5.1`, `<local-research>\qat-layers` for `next/layers`, `<local-research>\qat` for `everyday-policy`; verify with `git rev-parse`.
- **Squash-merge history defeats naive duplicate detection**: `git cherry origin/main next/layers` marks almost every line as "+" because landed content was squashed/rebased under different SHAs. Likewise, branches listed as "ahead of main" include old merged content. Use the content-residual method in the appendix, not `git rev-list --count`.
- **Old PR bases**: #18, #22, #24, #48, #50, #53, #54, #55, #76, #78 are based on 20–21 Dec commits and conflict with the 25–26 Dec main (2.5.0 + #79–#82 + evidence room/escrow/scope). Most will need hand-rebasing; CI failures are stale runs against old bases and must be re-run after rebase.
- **Failing checks**: #18, #27, #48, #50, #54, #55, #67, #76 fail "Rust workspace + Python contract tests"; several also fail "Recorded bench run, claims register, fixture lock" or ProofBench; #76 fails ubuntu/macOS/Docker; #74 fails Flutter. Only #22, #24, #39, #42, #46, #61, #62, #63, #64, #73, #75, #77, #78 currently show all green. Budget CI repair time per PR.
- **Workflow push scope**: `PROGRESS.md:151` says the current login lacks the right to push workflow changes; that is why the `install-test` workflow (commit `add9067`, 102-line `.github/workflows/install-test.yml` + 96-line `scripts/installed_gate_check.py`; present only on `install-test` @ `1b36a04` and `fix/2.5.1` @ `f027c7a`) never ran. It is a genuine clean-machine install test asset, but needs workflow permission and a push to run.
- **Linux test environment**: 28 tests fail on fresh Linux jobs only because sample proofs/wasm/source files are deliberately left out of the sent copy (each fails with "No such file"); they pass on Windows and need GitHub/here. Two clippy style remarks in `qat-immunity-core` (lines ~321/898) exist on main and trip `-D warnings`; they are pre-existing.
- **`qat run` environment**: overlay view needs user namespaces (Linux ≥5.12); Ubuntu 23.10+ AppArmor restrict unprivileged userns (the code detects `/proc/sys/kernel/apparmor_restrict_unprivileged_userns`); Windows refuses; kernel 6.1 is the only tested kernel; EXDEV folder rename; project is large (63,955 files / 16 GB target in `<local-research>\qat\target`), so copying the project is not an option — the overlay design is deliberate. User namespaces may be unavailable in Docker or on hardened kernels; the command then refuses.
- **No measurement harness for effects**: `bench/effects/**` is absent; `EFFECT-GATE.md` §4 step 4 requires it and "it rejects any task whose control run shows no forbidden effect". HarnessSecurity-Bench is not wired; its runner needs Docker + paid model.
- **Unbounded run storage**: `docs/RUN.md` says old runs stay under `<QAT home>/runs/<id>` until deleted; `PROGRESS.md:139` lists "old runs/<id>/saved are never removed, needs a limit" as open.
- **Release mechanics**: `release251.mjs` not executed; tag-before-main order and post-release install-manifest refresh still untested; open PR #82's registry workflow vs prior "no"; npm tag/publish race. No approval recorded.
- **Freshness of `qat run` tests**: full Windows suite was not run on `next/layers`; the only outside runs were Linux e2b (`e2b-run4`, `blind2`). The branch still lacks the 2.5.0 macOS loader fix and #79–#82; rebase will invalidate the old test evidence — rerun after rebase.
- **QAT "layers" harness uses stand-in server**: real payments/messages/computer-use tools, real clients, and outside reviewers are all untested. The 36 sessions were written by the builder.
- **No blind holdout remains for the strict gate except the unused 300-call set**: after using `ordinary.jsonl` and `unclear.jsonl`, any new claim needs a fresh independent writer set. The frozen 300-call `ordinary2.jsonl` is the only unused pre-frozen holdout I found; it should be spent once, carefully.

---

## 5. Recommended sequence (for the lead)

1. **Protect the WIP**: commit/stash the current `qat-aegis` work; branch from `origin/main` `04b43bb` for any cherry-pick. Do not mix with the dirty worktree.
2. **Land 2.5.1 first** (or fast-forward main to `e9ffc3a`): it is tested, small, security-relevant, and makes every later branch's base honest. If release approval is not available, cherry-pick `370b5a5` + `15a75c4` (plus the tests) into the integration branch and leave version/wasm/docs for the release train.
3. **Import the effect gate by file, not by branch**:
   `git checkout next/layers -- crates/qat-trial crates/qat-cli/src/run.rs crates/qat-cli/src/proxy/contract.rs crates/qat-cli/src/proxy/contract/tests.rs crates/qat-cli/tests/run_effects.rs docs/RUN.md`
   then hand-merge the small hunks in `lib.rs`, `main.rs`, `proxy.rs`, `proxy/secrets.rs`, `Cargo.toml`, `Cargo.lock`. Do not take the branch's deletions of newer main files. Build on Linux (needs userns) and on Windows at least to confirm the documented refusal; rerun the 45/45, 7/7, 30/30 and blind 60 cases; then add `bench/effects`.
4. **Evaluate the everyday policy without merging it blindly**: rebase `everyday-policy` onto the new base, keep the strict gate + `proxy/secrets.rs`, port `qat hook`, `qat try`, elicitation approval, and the tests; run against `blind/ordinary2.jsonl` (300 frozen, unused) *before* opening it, and only then consider exposing `--guard`.
5. **PR order**: #22 (clean, widest coverage) → #48 (crypto correctness) → #18 (session state) → #55 (key custody) → #54 (approval, split from #23) → #50 (wall). Rebase each, fix the two recurring CI jobs, add tests against current field/second-target checks, get a second reviewer.
6. **Close stale PRs** (#39, #42, #46, #59, #61, #63, #64, #67, #75, #23, #62 if not shipping companions) with the reasons in §2; mark #24/#41/#53/#27/#73/#76/#77/#78 as closed or rewrite-later. Mining: `a018b66` (lock), `b22b702` (kill fail-closed), #76 receipt fuzz/chain tests, #23 traversal tests, #24 programme doc.
7. **Keep the claim fence**: use `EFFECT-GATE.md` §5 and `PRIOR-whole.md` for every sentence that goes outside; cite counts and hashes, not "first" or percentages.

---

## 6. Exact evidence index

Local-only commits and branches:
- `next/layers`: `7dab219`, `e43406b`, `8d20e88`, `81f07aa`; base `cf37018`; HEAD full `81f07aafbd0b1714b39f4a2f6bec31576646f1b0`; files `crates/qat-trial/**`, `crates/qat-cli/src/run.rs`, `crates/qat-cli/src/proxy/contract.rs`, `crates/qat-cli/src/proxy/contract/tests.rs`, `crates/qat-cli/tests/run_effects.rs`, `docs/RUN.md`.
- `release/2.5.1`: `8926a29`, `fb589ea`, `370b5a5`, `15a75c4`, `f588760`, `d4800d8`, `e9ffc3a`; HEAD full `e9ffc3a1202e7e28d3a9b33b5e5bc3c466e5f53d`; parent base `04b43bb`.
- `everyday-policy`: `09e998f` (last tested), `ff8eef3` (tip, "not built or tested yet"), merge-base with `next/layers` = `09e998f`; files `crates/qat-cli/src/{guard.rs,guard/calls.rs,guard/tests.rs,command_line.rs,command_line/allow.rs,command_line/allow/code.rs,command_line/allow/tools.rs,hook.rs,try_out.rs}`, `crates/qat-cli/tests/command_line.rs`, `docs/GUARD.md`, `docs/HOOK.md`.
- `install-test` / `fix/2.5.1`: `add9067` (install test), `8217ee2`, `1b36a04`, `802fc72`, `f027c7a`; `.github/workflows/install-test.yml`, `scripts/installed_gate_check.py` (not on main or `release/2.5.1`).
- `scout/gate-unknown-fields`: `e899ae4`, `b296202`; `scout/command-reader`: `f2ff5a2`, `b963a0d`; `scout/ready-set-with-checks`: `7e3da2e`, `66763ad`; `scout/ready-set-base`: `8f8dad5`; `qat-old` worktree HEAD `df6a6fe` (2.4.0).

Mission artifacts (`%USERPROFILE%\claude\missions\2026-12-24-qat\`):
- Designs: `NEXT-LEVEL.md`, `EFFECT-GATE.md`, `ALL-LAYERS.md`, `BIGGER.md`, `ATTACK-BRIEF.md`, `ATTACKS-ANSWER.md`, `src/bigger/{a1-state,a2-sell,a3-guard}.md`, `features/PRIOR-{gate,proof,whole}.md`, `src/{hooks,elicitation}.md`.
- Progress/readiness: `PROGRESS.md` (esp. lines 77–103, 136–140, 151, 159–165, 196–209), `READY-2.5.1.txt`, `FOR-NOVA-2.5.1.md`, `READY.txt`, `READY-af64ce4.txt`.
- Tests/results: `blind/{POLICY.md,FROZEN.txt,ordinary.jsonl,ordinary2.jsonl,unclear.jsonl}`, `run/results/{blind-ordinary-1.json,blind-unclear-1.json,attack-r12-guard-fa63215.json,attack-r12-strict-fa63215.json}`, `blind2/{RESULT.md,set-a.json,set-b.json,run1/blind.json}`, `layers/{cases.json,run.py,server.py,real.json}`, `effects/{cases.json,run.py}`, `run/e2b-view2/try.txt`, `run/e2b-run4/{effects.log,unit.log,steps.txt,...}`, `rel251-b/{strict.log,attacks1.log,ordinary.log,results/attacks1.json,results/ordinary.json,fleet-result.json}`, `fix251/{RESULT.md,strict.log,ordinary.log}`, `run/e2b-run4/fleet-result.json`.
- Faults/overclaims: `features/FAULTS-FOUND.md` (9 faults), `features/FEATURES.md`, `features/FEATURES-FACTS.md`, `features/PRIOR-whole.md` ("broad claim is false"), `features/PRIOR-proof.md` (51 projects), `PROGRESS.md:90-92` (attack hour), `PROGRESS.md:151` (workflow scope), `PROGRESS.md:196-209` (2.5.1 open items).
- Job/test copies: `<local-research>\qat-next-jobs\rel251\{attacks1.jsonl,ordinary.jsonl}`, `...\blind2\{set-a.json,set-b.json,blind.py,go.sh}`, `...\layers1\{cases.json,real.json,run.py,server.py}`, `...\run1\{cases.json,run.py}`, `...\attack1\`.
- External: `<local-research>\hsb\repo` (HarnessSecurity-Bench checkout; not run), `<local-research>\qat-next\` (2.5.0 release clone), `<local-research>\qat-rel\` (2.5.1), `<local-research>\qat-layers\` (next/layers), `<local-research>\qat\` (everyday-policy), `%USERPROFILE%\claude\missions\2026-12-25-ship\QAT-PULLS.md` (prior PR triage, 25 Dec; decisions still useful, but check stale facts like capsule fail-closed and residual counts).

Prior PR evidence used: `gh pr list/view/checks`, `git merge-base --is-ancestor`, content-residual comparison, `git log origin/main..branch`, `git diff --shortstat`, `git cherry`. Full verification commands are in the appendix.

---

## Appendix A — how the residual and stale-PR findings were computed

For each open PR branch `origin/<headRefName>`:
1. `mb = git merge-base origin/main <branch>`; `git diff --shortstat $mb..$branch` gives the PR's raw delta vs its own base.
2. For every file in `git diff --name-only $mb..$branch`, compare the branch blob with `origin/main:<file>`. Count files whose blobs differ; that is "residual vs main". If residual is 0, the PR is fully contained (close it).
3. A residual >0 does not by itself mean the change is unmerged: old branches have base drift (docs, Cargo/workflow versions). Interpret with `QAT-PULLS.md` and by inspecting the residual files. Full counts are in §2.
4. `git branch -r --contains <commit>` / `git cherry origin/main <branch>` are unreliable for squash-merged repos (they report landed patches as "+"); do not use them alone for duplicate detection.

## Appendix B — the one-command checks the lead can re-run

```powershell
# snapshot / branch heads
git -C %USERPROFILE%\qat rev-parse --short=8 HEAD origin/main
git -C <local-research>\qat-layers rev-parse --short=8 HEAD      # next/layers
git -C <local-research>\qat-rel rev-parse --short=8 HEAD         # release/2.5.1
git -C <local-research>\qat rev-parse --short=8 everyday-policy  # everyday-policy

# open PRs + checks
gh pr list --repo Yousofalali/qat --state open --limit 100 --json number,title,headRefName,mergeable
gh pr checks 48 --repo Yousofalali/qat

# feature diff of next/layers vs main
git -C <local-research>\qat-layers diff --stat origin/main..next/layers
git -C <local-research>\qat-layers diff --name-status origin/main..next/layers

# verify no remote contains the local-only work
git -C <local-research>\qat-layers branch -r --contains 8d20e88   # should print nothing
git -C <local-research>\qat-rel branch -r --contains e9ffc3a      # should print nothing
git -C <local-research>\qat branch -r --contains ff8eef3          # should print nothing
```

End of report. No code outside this file was modified.
