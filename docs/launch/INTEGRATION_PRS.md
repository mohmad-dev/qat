# Upstream integration PR kit — QAT Aegis

**Status: research and proposal only.** No external pull request, issue, fork,
comment, message or contact was opened for this work, and none may be opened
just because this document exists. Research was checked on **2026-12-26**;
contribution policies change, so re-read the linked policy before acting.

The technical companion is [`docs/INTEGRATIONS.md`](../INTEGRATIONS.md). The
adapters being proposed live in
[`integrations/python/qat_aegis_frameworks/`](../../integrations/python/qat_aegis_frameworks).
Only their handler cores are tested against real `qat`; **no framework has been
installed or executed against the wiring**.

## 0. The rule: no untested, unwelcome, or mass PRs

> **Open an upstream PR only when (a) the adapter has been run and tested
> against the real framework version and (b) the maintainers demonstrably
> accept this kind of integration. Otherwise do not open it.**

This is a hard gate, not an aspiration. QAT Aegis is a security preview with an
external native binary; a speculative adapter PR wastes maintainer time and
damages the project's credibility more than silence would.

1. **No mass PRs.** Never run a cross-repo campaign, template blast, or
   automated submission. One repository at a time.
2. **Tested, not sketched.** The adapter and its tests must pass against a
   pinned framework version in an environment where the framework is actually
   installed. "Import-correct in shape" is not tested. State the exact versions
   and commands.
3. **Accepted route first.** Read the repository's `CONTRIBUTING`, tool
   guidelines and recent merged PRs. If they do not accept third-party
   integrations, vendor wrappers, external binaries, or docs examples, do not
   open a PR. An existing policy against it is a "no".
4. **Small and single-purpose.** One example or one small package/listing per
   PR. No drive-by refactors, no bundled unrelated fixes, no dependency bumps
   unless required and agreed.
5. **Honest claims only.** Say "process-level, user-routed guard", "preview",
   "tested on Windows x64", "not a sandbox for the whole agent", "not published
   on PyPI/npm". Never imply framework endorsement, certification, auditing
   guarantees, or syscall coverage. Do not invent users, benchmarks or security
   review.
6. **No secrets, no network-dependent tests.** Fixtures must be harmless;
   tests must run offline with the framework and QAT binary pinned/checksummed.
7. **Respect maintainers' time.** If no contribution route exists, publish on
   the QAT side and optionally link it where the project allows community
   plugins. A closed "not planned" is a stop, not a prompt to retry via another
   channel. If you open an issue/RFC first and they say no, do not open a PR.
8. **Cool-down.** At most one unresolved upstream submission per repository;
   at most one polite follow-up after ~14 days; then leave it. Never DM
   maintainers or ping multiple team members.
9. **No issue hijacking.** Do not comment on unrelated issues or PRs with QAT
   promotion. Do not open a PR on a repo that requires an accepted issue first
   without that acceptance.
10. **Record the outcome.** Keep a short log (repo, date, link, versions,
    maintainer response) so the next person does not repeat a rejected pitch.

### Per-PR pre-flight checklist (all must be checked)

```text
[ ] Framework installed and adapter executed; test command + pinned versions recorded
[ ] QAT binary present in the test environment; checksum or build path documented
[ ] Contribution rules read and quoted (URL + date); docs/example/package route confirmed
[ ] Maintainer signal recorded: policy allows it, OR maintainer asked for it, OR issue accepted
[ ] PR touches one concern; no unrelated changes; DCO/sign-off and tests satisfied
[ ] Docs state: preview, external binary, process-level guard, trusted-recorder limits
[ ] No secrets; fixtures fake; tests offline; no network calls
[ ] No overclaim: not "sandbox", not "certified", not "syscall interception"
[ ] No existing open QAT PR in the same repo; cool-down observed
[ ] If any box is unchecked: DO NOT OPEN
```

## 1. Readiness at a glance

**Ready to open today: none.** The adapter wiring has not been executed against
any of these frameworks, and no maintainer acceptance signal is recorded.

| Candidate | Likely venue / route | Aegis fit | Ready? | Deciding factor |
| --- | --- | --- | --- | --- |
| LangGraph (LangChain) | Independent PyPI/npm package; core PR barred by policy | Good: tool node wraps side-effecting tool | **No — not a core PR target** | LangChain says new integrations are not accepted as PRs to `langchain-ai` repos |
| CrewAI | `crewAIInc/crewAI-tools` `BaseTool` tool, or docs/example | Good for a general "run command with Aegis" tool; awkward for one-off write_doc tool | **No — test + ask first** | `BUILDING_TOOLS.md` accepts tools, not wrappers; external binary/runtime burden |
| OpenAI Agents SDK | Docs example / external package; maybe extensions listing | Good: `@function_tool`; tool guardrails exist | **No — test + maintainer signal first** | External native binary, preview maturity, examples CI expectations |
| Claude Agent SDK | QAT-side recipe; SDK docs are Anthropic-curated | Best product fit: in-process MCP tool + `PreToolUse` hook + `tools=[]` | **No — sample only** | No evident third-party example route; do not cold-PR Anthropic docs |
| AutoGen | — | Historically good (`FunctionTool`) but project is maintenance-era | **Do not target** | README points newcomers to Microsoft Agent Framework; do not send integration PRs |
| Microsoft Agent Framework | External example/package; upstream RFC if invited | Good: `@ai_function` + `AgentMiddleware` interception points | **No — evaluate and test first** | New framework, unknown policy; Microsoft contribution process and vendor-integration bar |
| LlamaIndex | Independent package; docs listing only after route clarifies | Good: `FunctionTool`; tools are plain functions | **No — route under clarification** | Issue #23372 / PR #23373: external tool contribution route was being clarified; core packages excluded |
| PydanticAI | External package/example first | Good: `@agent.tool_plain` / `@agent.tool` | **No — adoption first** | Contribution guide says upstreaming follows real users + stable API |
| MCP gateways (ContextForge, Docker MCP Gateway and others) | Gateway plugin/interceptor or pilot | Weak for `qat aegis run`; strong for QAT proxy / receipt hooks | **No — product conversation first** | Aegis gates local file effects, not MCP requests; security/trust design needed |
| OpenHands | RFC/design discussion first; upstream PR only if invited | Plausible runtime proof-of-effect, but overlaps its own sandbox | **No — design/RFC first** | Large security-sensitive change, performance, duplicate sandboxing concerns |
| Mastra (Node) | Docs/example or external package; issue #17606 shows demand | Medium: wrap tool execution with Node guard | **No — demand is not acceptance** | Experimental middleware surface; blocking `spawnSync`; external binary |
| Vercel AI SDK (Node) | Docs/cookbook example, if any | Medium: wrap tool `execute`; `needsApproval` exists | **No — not validated** | Tool execution can be remote; sync guard blocks event loop; vendor binary |
| Harnesses (Claude Code, Codex, Cursor, OpenCode, Goose, …) | Skills/plugin/MCP distribution, not upstream PRs | Good via MCP gate; Aegis via routed commands | **Not a PR target** | Distribution is user-installed plugins/skills/MCP; marketplace submissions are owner-only |

“Maintainer signal” means a written policy that explicitly permits this, an
accepted issue/RFC, or a maintainer asking for it. A popular feature request or
an open issue asking for governance (e.g. Mastra #17606) is demand evidence,
**not permission**.

## 2. Candidate analysis

### 2.1 LangGraph / LangChain — not a core PR target

**What it is.** LangGraph uses LangChain tools; a tool call is executed by a
tool node (commonly `ToolNode([tool])` from `langgraph.prebuilt`) or an
equivalent loop, with tools defined by `@tool` from `langchain_core.tools`.

**Exact fit.** Strong at the tool boundary: the adapter in
[`langgraph_tool_node.py`](../../integrations/python/qat_aegis_frameworks/langgraph_tool_node.py)
returns `(write_doc_tool, ToolNode([write_doc_tool]))`, and the tool body runs
the action through the guard and returns a JSON payload with decision, effects,
verification and proof paths. The graph itself stays unsandboxed.

**What a high-quality upstream change would add.** Not a core integration:
LangChain's contributing documentation states that *new integrations are not
accepted as PRs to `langchain-ai` repos* and must be published independently on
PyPI/npm. The realistic path is an independently published package (for
example a `qat-aegis` LangChain tool wrapper) with a tested LangGraph example,
then — only if maintainers say a listing/recipe is welcome — a small docs PR
that links it. A core PR should not be drafted.

**Likely maintainer objections.** Vendor-specific security tooling; external
native binary and OS-specific confinement; preview API; who maintains it;
security claims that could be read as endorsement; policy already says no new
integrations in core.

**Ready to open?** **No.** First install `langchain-core` + `langgraph`, run
the adapter wiring and add a framework test. Then publish the package on QAT's
side. Any upstream docs/listing step needs a maintainer signal.

**Sources.** [LangChain contributing](https://docs.langchain.com/oss/python/contributing/overview) ·
[LangGraph `ToolNode` reference](https://reference.langchain.com/python/langgraph.prebuilt/tool_node)

### 2.2 CrewAI — possible tool listing, but not this wrapper

**What it is.** CrewAI agents use tools defined with the `@tool` decorator
(`from crewai.tools import tool`) or `BaseTool` subclasses; its companion
`crewAIInc/crewAI-tools` repository accepts new tools under
`crewai_tools/tools/<name>/`.

**Exact fit.** Good at the tool boundary: a CrewAI tool body can run an action
through the guard and return the decision/proof JSON. The existing sample in
[`crewai_tool.py`](../../integrations/python/qat_aegis_frameworks/crewai_tool.py)
uses `@tool("write_doc")`.

**What a high-quality upstream PR would add.** Only if there is a genuinely
general tool: a `BaseTool` subclass under `crewai_tools/tools/<name>/` with a
Pydantic `args_schema` with field descriptions, declared `env_vars` (for
example `QAT_BIN` and workspace path configuration), `package_dependencies` /
optional extra handling, lazy imports, clear errors, deterministic offline unit
tests, and a README. A tool that only writes the QAT sample docs file is not a
good upstream candidate. The `write_doc` adapter here is an application recipe.

**Likely maintainer objections.** CrewAI-tools' checklist is written for data
and service tools, not security wrappers; external binary and OS confinement
make CI and cross-platform support hard; a file-write tool may overlap existing
tools; security responsibility/claims; maintenance and versioning of a preview
dependency.

**Ready to open?** **No.** First test against current `crewai`/`crewai-tools`,
establish whether a general "run a workspace command with Aegis" tool has a
real audience, and ask via the repository's accepted channel before writing a
PR. Do not submit the sample as-is.

**Sources.** [`BUILDING_TOOLS.md`](https://github.com/crewAIInc/crewAI-tools/blob/main/BUILDING_TOOLS.md) ·
[CrewAI tools docs](https://docs.crewai.com/en/concepts/tools)

### 2.3 OpenAI Agents SDK — function tool, guardrails exist, example only

**What it is.** The OpenAI Agents SDK (`openai-agents` Python package) wraps
Python functions as tools with `function_tool` from `agents` and runs them via
`Agent(tools=[...])` / `Runner`. It has input/output guardrails and tool
guardrails for validating or blocking function-tool calls before/after
execution.

**Exact fit.** Good at the function-tool boundary. The adapter in
[`openai_agents_tool.py`](../../integrations/python/qat_aegis_frameworks/openai_agents_tool.py)
uses an async `@function_tool` that offloads the blocking guard with
`asyncio.to_thread`; `build_openai_agent` returns an `Agent` with only the
guarded tool. Note the SDK's own local shell/file-edit surfaces have approval
controls; QAT is complementary (proof-of-effect) rather than a replacement
guardrail primitive.

**What a high-quality upstream PR would add.** A minimal, runnable example
under the SDK's examples/docs (only if they accept third-party examples)
demonstrating a guarded local tool with a `qat aegis verify` step, or an
external package that wraps tool functions and returns the receipt. It should
not touch core agent/tool code. Tool guardrails could be mentioned as the
place to reject a call *before* the tool, while the QAT guard does the effect
trial and proof.

**Likely maintainer objections.** External native binary not installed in
their CI; preview Windows-first binary; process-level guard easy to
misrepresent as a sandbox; example maintenance; OpenAI has its own tool
guardrails and sandbox/approval direction; vendor lock-in concerns.

**Ready to open?** **No.** Install `openai-agents`, execute the async tool and
agent against a fake model or recorded run, add tests and version pins. Then
check whether the repo accepts community examples; if not, publish the example
on QAT's side. Do not open a core PR.

**Sources.** [OpenAI Agents SDK tools](https://openai.github.io/openai-agents-python/tools/) ·
[Guardrails](https://openai.github.io/openai-agents-python/guardrails/) ·
[Tool guardrails reference](https://openai.github.io/openai-agents-python/ref/tool_guardrails/)

### 2.4 Claude Agent SDK — best fit, but no cold docs PR

**What it is.** The Claude Agent SDK runs Claude Code-style sessions from
Python/TypeScript. Custom tools can be defined with `@tool` and
`create_sdk_mcp_server` (an in-process MCP server), while `ClaudeAgentOptions`
configures `tools`, `allowed_tools`, `mcp_servers` and hooks. `PreToolUse`
hooks can allow, deny or modify a tool call; `tools=[]` removes built-ins.

**Exact fit.** The strongest documented surface for a guard:
- the in-process MCP tool `write_doc` performs effects through Aegis and
  returns the decision/proof JSON to the model;
- `tools=[]` (or a `PreToolUse` hook denying `Write`, `Edit`, `NotebookEdit`,
  `Bash`) keeps the model from bypassing the guarded tool;
- `on_failure="block"` on the hook matcher prevents a crashing hook from
  silently allowing a call.
The adapter is
[`claude_agent_sdk_adapter.py`](../../integrations/python/qat_aegis_frameworks/claude_agent_sdk_adapter.py);
its handler core and pure-Python hook callback are tested, the SDK wiring is
not.

**What a high-quality upstream change would add.** A documented, runnable
example showing a guarded in-process MCP tool plus a `PreToolUse` hook and
`tools=[]`, with a clear "process-level guard, not a sandbox" note. The Agent
SDK docs are curatorially controlled by Anthropic; there is no evident public
third-party example route. The realistic first venue is QAT's own docs/plugin
and a standalone example repo. Only if maintainers explicitly invite an
example should a docs PR be prepared.

**Likely maintainer objections.** Security tooling endorsed in official docs;
external binary and API key/billing assumptions in examples; hook bypass
caveats (a `Bash` call not routed through the guard is uncovered); preview
maturity; docs ownership.

**Ready to open?** **No.** Install `claude-agent-sdk`, run the server and hook
against a real session, add tests. Then publish the recipe on QAT's side. No
unsolicited PR to Anthropic repositories.

**Sources.** [Claude Agent SDK custom tools](https://code.claude.com/docs/en/agent-sdk/custom-tools) ·
[Hooks](https://code.claude.com/docs/en/agent-sdk/hooks) ·
[Approvals and user input](https://code.claude.com/docs/en/agent-sdk/user-input)

### 2.5 AutoGen — do not target; evaluate Microsoft Agent Framework instead

**What it is.** AutoGen (`microsoft/autogen`) is a multi-agent framework with
`FunctionTool` / `autogen_core.tools` style function tools. Public reporting
and Microsoft's migration guide point AutoGen users to **Microsoft Agent
Framework**; the AutoGen README is described publicly as archived/maintenance
with a successor banner. Microsoft Agent Framework combines AutoGen and
Semantic Kernel; its Python package is `agent_framework` with `@ai_function` /
`AIFunction` tools and `AgentMiddleware` interception.

**Exact fit.** AutoGen's function tool could wrap the guard, but sending new
integration PRs to a maintenance/archived repository is not useful.
Agent Framework is the relevant successor: `@ai_function` is a natural tool
wrapper, and `AgentMiddleware` intercepts agent calls before/after execution.

**What a high-quality upstream PR would add.** For Agent Framework (not
AutoGen): first a tested example/package wrapping an `@ai_function` in the
guard, and an evaluation of whether middleware is the right interception point
for denying unguarded write/exec tools. Any upstream PR would need the
Microsoft contribution guide and a maintainer signal.

**Likely maintainer objections.** Microsoft frameworks have their own
security/sandbox direction; external binaries and third-party vendors in
official samples; preview dependency; API churn in a young framework.

**Ready to open?** **No for AutoGen; not ready for Agent Framework.** Verify
the current AutoGen repository status before proposing anything, install
`agent-framework`, test, and check its contribution rules. If there is no
accepted examples/integration route, keep it QAT-side.

**Sources.** [AutoGen repository](https://github.com/microsoft/autogen) ·
[Microsoft Agent Framework migration guide](https://learn.microsoft.com/agent-framework/migration-guide/from-autogen/) ·
[`agent_framework` API](https://learn.microsoft.com/python/api/agent-framework-core/agent_framework)

### 2.6 LlamaIndex — contribution route was under clarification

**What it is.** LlamaIndex agents use tools built from Python functions (for
example `FunctionTool.from_defaults(fn=...)`) or its tool packages.

**Exact fit.** Good at the function-tool boundary: wrap the tool body in the
guard and return the decision/proof payload as the tool output.

**What a high-quality upstream PR would add.** Not a core integration package:
per the issue below, current `CONTRIBUTING.md` says new integration packages
must live in independent repositories and be published separately, and that
PRs adding a `pyproject.toml` will be closed. Issue #23372 (opened 2026-10-05)
asked maintainers to clarify the discovery/contribution route for external
tools; PR #23373 (`docs: clarify external tool contribution route`) describes
the route as: distinguish in-repository packages from independently maintained
integrations, with external listing proposals being **docs-only and subject to
maintainer review**. Wait for that route to settle before even a docs-listing
proposal.

**Likely maintainer objections.** Independently maintained package with an
external binary; listing criteria and maintenance burden; preview maturity;
security claims; core repo already excludes integration packages.

**Ready to open?** **No.** First test the adapter against current LlamaIndex,
publish an independent package/example, and check whether #23372/#23373
settled on an accepted listing process. A docs listing PR only after that, and
only if maintainers confirm.

**Sources.** [LlamaIndex issue #23372](https://github.com/run-llama/llama_index/issues/23372) ·
[PR #23373](https://github.com/run-llama/llama_index/pull/23373) ·
[LlamaIndex contributing](https://github.com/run-llama/llama_index/blob/main/CONTRIBUTING.md)

### 2.7 PydanticAI — upstream only after real adoption

**What it is.** PydanticAI registers tools on an `Agent` with
`@agent.tool_plain` (no run context) or `@agent.tool` (with `RunContext`).

**Exact fit.** Easy and clean: the tool function body calls the guard and
returns its JSON payload. Async tools should call the synchronous guard in a
worker thread (`asyncio.to_thread` or anyio).

**What a high-quality upstream PR would add.** Probably nothing upstream yet.
The contributing guide says that for features, integrations or API changes,
"once a capability has real users and a stable API, we can talk about
upstreaming to harness or core." The first step is an external example/package
and real usage; a docs example might be considered later. Wrap a tool; do not
touch the agent loop.

**Likely maintainer objections.** Third-party preview dependency; external
binary; security claims; examples should be minimal and not require OS
confinement; upstreaming before adoption.

**Ready to open?** **No.** Install `pydantic-ai`, test a guarded tool, publish
the example on QAT's side, gather usage, then ask.

**Sources.** [PydanticAI contributing](https://pydantic.dev/docs/ai/project/contributing/) ·
[PydanticAI tools docs](https://ai.pydantic.dev/tools/)

### 2.8 MCP gateways (ContextForge, Docker MCP Gateway, others) — different fit

**What they are.** MCP gateways proxy, federate and govern MCP servers. IBM
ContextForge (formerly MCP Context Forge) has a CPEX plugin framework with
lifecycle hooks including `tool_pre_invoke` and `tool_post_invoke`. Docker MCP
Gateway supports interceptors that can run before/after a tool call (community
examples show `exec`, `docker` and `http` interceptors that can allow or bypass
a call). Other gateways have comparable policy hooks.

**Exact fit.** Weak for `qat aegis run` directly: a gateway sees MCP requests,
not the local filesystem effects of a command. The strong fit is QAT's
pre-action gate (`qat proxy`/`qat wrap`) and its signed receipts. A realistic
integration would be a gateway plugin/interceptor that (a) attaches or verifies
an Aegis bundle for a local command tool result, or (b) delegates a
gateway-approved local command to `qat aegis run` and returns the receipt.
That is a product design requiring maintainer agreement; it is not an adapter
you can drop in.

**What a high-quality upstream PR would add.** A CPEX plugin or gateway
interceptor implementing one well-defined policy: for example, verify a
receipt attached to a tool result and deny on invalid proof, or gate a
designated local-exec tool via Aegis, with tests and a clear trust model. It
must never be a bypass of the gateway's own authn/authz. Start with a pilot and
design discussion, not a PR.

**Likely maintainer objections.** Aegis only observes file effects; mapping
gateway tool calls to commands can be unsafe/misleading; running an external
native binary inside a gateway adds attack surface; preview maturity; who owns
the plugin; Windows-only binary; trust boundary (the host is trusted anyway).

**Ready to open?** **No.** Pick the gateway only after a real pilot need and a
maintainer signal. Until then, document the design here and in
[`docs/INTEGRATIONS.md`](../INTEGRATIONS.md) as not built.

**Sources.** [ContextForge plugin framework](https://ibm.github.io/mcp-context-forge/1.1.x/using/plugins/) ·
[Docker MCP Gateway interceptor example (community)](https://github.com/ajeetraina/mcp-gateway-interceptors)
(verify official Docker docs and current plugin API before acting)

### 2.9 OpenHands — large security change; RFC first

**What it is.** OpenHands is an open agent harness with a sandboxed runtime,
tool execution and a plugin ecosystem. Its contribution docs define PR
guidelines and safety/security sections for changes.

**Exact fit.** Plausible at the runtime/tool boundary: run terminal or
file-edit actions in an Aegis trial and return a proof-of-effect receipt, or
offer an optional "Aegis-guarded action" mode. But OpenHands already owns a
sandbox and confirmation flow; the value proposition must be precise (portable
signed receipt, policy verdict on effects, cross-agent composition) and not
"we also have a sandbox".

**What a high-quality upstream PR would add.** Far more than an example: a
design proposal covering runtime integration, configuration, performance and
latency, failure/rollback semantics, security model, tests, docs and a
maintainer-approved scope. That is an RFC-scale change.

**Likely maintainer objections.** Duplicate sandboxing; performance overhead;
external binary and Windows-first preview; security review burden; maintenance;
role overlap with runtime/evaluation; unclear user demand.

**Ready to open?** **No.** First test an adapter against the OpenHands runtime
in a fork, write a short design/RFC, and only open a discussion if the project
invites design proposals. Do not open a PR first.

**Sources.** [OpenHands docs](https://docs.openhands.dev/) ·
[OpenHands contributing guidelines (docs index)](https://docs.openhands.dev/llms-full.txt)

### 2.10 Mastra (Node) — demand signal, not acceptance

**What it is.** Mastra is a TypeScript agent framework with tools and
middleware. Issue #17606 asks for "Governance middleware for tool calls —
deterministic policy evaluation, cost tracking, audit".

**Exact fit.** Medium: the Node guard can wrap a tool's `execute` and return
the decision/bundle paths. The guard is synchronous (`spawnSync`), which blocks
the event loop; a Mastra integration should run it in a worker thread or use an
async subprocess implementation.

**What a high-quality upstream PR would add.** An example or external package
that wraps tool execution with the guard, plus tests against current Mastra;
possibly a middleware adapter if Mastra's middleware API is stable and
maintainers agree on the boundary.

**Likely maintainer objections.** Synchronous subprocess blocks the event
loop; external binary; preview; issue demand does not define API acceptance;
middleware API is experimental; security product endorsement.

**Ready to open?** **No.** Do not comment on issue #17606 with a QAT pitch.
First install Mastra, build and test an adapter, and publish it on QAT's side.
Only if maintainers explicitly invite a contribution should a PR follow.

**Source.** [Mastra issue #17606](https://github.com/mastra-ai/mastra/issues/17606)

### 2.11 Vercel AI SDK (Node) — example-only, not validated here

**What it is.** The Vercel AI SDK defines tools whose `execute` functions run
locally (or call remote services), and supports human-in-the-loop approval with
`needsApproval`. Its production guidance recommends placing validation next to
the tool that creates the side effect and using approval gates.

**Exact fit.** Medium: wrap a tool's `execute` with the Node guard (prefer an
async worker) and return the compact payload. No core change is justified.

**What a high-quality upstream PR would add.** At most a cookbook example if
their docs accept community examples; otherwise a QAT-side example. Not
validated in this work.

**Likely maintainer objections.** External binary; sync guard blocks the event
loop; tools may execute remotely; `needsApproval` and guardrails already cover
adjacent needs; vendor example maintenance.

**Ready to open?** **No.** This row is research only; even the API shape was
not tested against the SDK.

**Sources.** [Vercel AI SDK docs](https://vercel.com/docs/ai-sdk) (verify
current `needsApproval`/tool APIs before any work)

### 2.12 Harnesses (Claude Code, Codex, Cursor, OpenCode, Goose, …) — distribute, don't PR

These are end-user harnesses, not libraries to which an adapter PR is usually
appropriate. The integration routes are:

- a **skill** (`SKILL.md` copied into the agent's skills folder) teaching trial
  → inspect → commit;
- the **Claude plugin** and read-only MCP server already in this repo;
- **MCP wrapping** (`qat wrap`, `qat proxy-http`) for pre-action gates;
- harness permission hooks or sandbox settings, where available, to force
  consequential commands through guarded tools;
- for Claude Code specifically, `PreToolUse` hooks can deny direct write/shell
  tools so the agent uses the guarded in-process MCP tool described in §2.4.

An upstream PR target would be a plugin/extension marketplace or official docs
listing, which is owner-only and must be checked per harness. Do not open
source PRs to agent harnesses for this; publish and validate the skill/plugin
first. No marketplace submission is done by this work.

**What a high-quality upstream change would add.** If a harness has a public
plugin/extension registry and review process, a self-contained plugin package
following its guidelines (installing the skill/MCP server, no unguarded
network calls in tests, clear preview limits). Otherwise the contribution is a
QAT-side skill/MCP recipe, not an upstream code change.

**Likely maintainer objections.** Harness repositories are end-user products,
not integration marketplaces; vendor security plugins create review and
maintenance obligations; an external native binary and OS-specific
confinement are hard to support in their CI; hook APIs change; and a
permission hook is not a sandbox, so endorsing it requires care. Treat any
harness listing as a separate owner decision.

**Sources.** [`skills/qat/SKILL.md`](../../skills/qat/SKILL.md) ·
[Claude Code plugin guidance](https://code.claude.com/docs/en/agent-sdk/custom-tools)
(see also the repo's plugin files)

## 3. Suggested order of work (before any upstream contact)

1. **Test adapters against real frameworks.** Start with the two with the
   clearest public extension contracts: CrewAI (tool decorator/`BaseTool`) and
   OpenAI Agents SDK (`@function_tool`), then Claude Agent SDK
   (`@tool`/hooks), LangGraph (`@tool`/`ToolNode`), PydanticAI, and the MCP
   Python SDK. Pin versions, add a CI matrix, keep the framework extras
   optional. Record commands and versions in the adapter docstrings.
2. **Package independently where policy requires it.** LangChain/LangGraph and
   LlamaIndex explicitly direct new integrations to independent packages.
   Publish QAT-side examples even if no upstream listing ever happens.
3. **Solve binary distribution for CI.** Maintainers will ask how the `qat`
   binary appears in tests on Linux/macOS. Today the preview ships Windows x64
   binaries only and Linux/macOS runtime behaviour is unverified. A
   checksummed, version-pinned release download (or "build from source") in the
   adapter tests and examples is a prerequisite for most upstream CI.
4. **Write one RFC or ask one question per candidate** — only where the
   contribution guide accepts design discussions. Cite the tested adapter,
   test evidence, limits and a concrete small scope. Accept "no" immediately.
5. **Open at most one small PR per repo** after the pre-flight checklist and a
   maintainer signal. Link the tested adapter, not a promise.

## 4. PR / issue templates

Use these only after the gate is satisfied. Fill every placeholder; delete
anything that does not apply. Do not send the template verbatim.

### A. Small docs/example PR (for repos that accept community examples)

```markdown
Title: docs(examples): add a QAT Aegis proof-of-effect tool guard example

## What

Adds one runnable example under `<path>` showing a `<framework>` tool that
routes its filesystem write through the QAT Aegis trial:
`<one-sentence description>`.

## Why

<One concrete user problem: e.g. "a tool call that edits files currently leaves
no verifiable evidence of what changed or whether the policy allowed it".>
This is complementary to `<framework's existing guardrail/approval primitive>`;
it is not a new approval system or sandbox.

## How it works

- The tool body calls the tested adapter at `<link to adapter/test>`.
- `qat aegis run` executes the action in a disposable trial copy, observes the
  real file effects, applies a declarative policy, and only commits with
  explicit opt-in.
- The tool returns the decision, observed effects, verification status and
  bundle/proof paths as JSON.

## Tests run

- `<framework name==version>` installed in `<env>`
- `qat` version `<tag/commit>` from `<release asset/build>` with checksum
  `<sha256 or note>`
- `<exact test command>` — `<N>` passed
- Demo: `<exact command>` — allowed trial, blocked write, explicit commit

## Scope and non-goals

- Process-level interception for tools routed through the guard; not syscall
  interception and not a sandbox for the agent process.
- Aegis is a preview; the bundle is self-consistent under its fresh ledger key
  unless the key is pinned out of band.
- No framework internals changed.

## Checklist

- [ ] Tests updated/added and passing
- [ ] Docs updated
- [ ] No secrets; fixtures harmless; tests offline
- [ ] Sign-off / DCO as required
```

### B. New tool PR (only if a general tool genuinely fits a tools repository, e.g. CrewAI `crewai-tools`)

```markdown
Title: feat(tools): add <ToolName> for QAT Aegis-guarded workspace commands

## What

Adds `crewai_tools/tools/<name>/` with a `<Name>Tool` (`BaseTool` subclass)
following `BUILDING_TOOLS.md`:

- `args_schema`: `<fields>`
- `env_vars`: `<QAT_BIN / workspace config>`
- `package_dependencies`: none (thin wrapper over the `qat` binary)
- tests: `<test path>` (offline, fake qat and a real-qat test marked/skipped
  when the binary is absent)

## Why this is a tool, not a wrapper

<A concrete task an agent can perform that users currently lack: ...>

## How it works

<Run `qat aegis run` on the requested command in the workspace; return the
decision, effects and proof paths. Trial by default; commit only when the
caller passes the explicit opt-in argument.>

## Pre-merge checks

- [ ] `uv run pytest` and `pre-commit run -a`
- [ ] Tool README with usage and env vars
- [ ] Error handling is user-friendly; no prints
- [ ] Tested with `<crewai/crewai-tools version>` and `qat <version>`
- [ ] Limits documented: preview, external binary, process-level guard
```

### C. Issue / RFC before any PR (preferred for Claude Agent SDK, MCP gateways, OpenHands, Microsoft Agent Framework)

```markdown
Title: [RFC] Proof-of-effect receipts for <surface> tool actions (QAT Aegis)

## Problem

<One paragraph about the gap: e.g. "the gateway can decide whether to allow a
local command tool call, but cannot show a verifier what files the action
actually changed or whether the declared policy allowed it.">

## Proposal

<One narrow integration point, e.g. a plugin/hook that runs a designated local
command through a trial, attaches an Aegis bundle to the result, and verifies
it. State what is NOT proposed.>

## Fit with <project>

<Which public hook/tool contract would be used and why.>

## Non-goals and limits

- Aegis observes file effects in a trial copy; it is not a network/message/
  payment gate and not a replacement for <project>'s sandbox/authz.
- Preview; trusted-recorder assumption; fresh per-transaction key unless pinned.
- Requires the external `qat` binary; Windows x64 is the only exercised
  platform so far.

## Evidence

<Link to a tested fork/adapter, test command, versions, demo output.>

## Questions for maintainers

1. Is this in scope for <project>?
2. Which hook/plugin point is preferred?
3. Would you accept an example, an external package, or a plugin PR — if any?
```

### D. External package README/listing blurb (no upstream PR required)

```markdown
# <package name> — QAT Aegis guard for <framework>

Routes <framework> tools whose side effects are workspace commands through a
disposable QAT Aegis trial and returns a signed, offline-verifiable
proof-of-effect receipt.

Status: preview; not affiliated with or endorsed by <framework>. Requires the
external `qat` binary (<version>, Windows x64 tested). Process-level guard for
routed tools; not syscall interception and not a sandbox for the whole agent.
See <link to QAT docs>, tests, and limitations.
```

## 5. What not to do

- Do not open PRs to `langchain-ai` repos for new integrations; their policy
  says publish independently.
- Do not open PRs to archived/maintenance-era projects such as AutoGen; verify
  current status first.
- Do not submit the sample `write_doc` adapter to a tools repository unless it
  is genuinely a general tool with a user story.
- Do not open an Anthropic docs PR or an MCP gateway/OpenHands PR without an
  explicit invitation or accepted proposal.
- Do not use a framework's issue tracker for promotion, and do not tag
  maintainers or DM them.
- Do not claim that a QAT adapter was "tested with" a framework until the
  framework was actually installed, exercised and version-pinned.
- Do not describe the guard as "sandboxing the agent" or the receipt as
  "authenticated" without an out-of-band key pin.

## 6. Research sources and date

All links below were consulted on **2026-12-26**. Policy text and framework
APIs are volatile; re-check before acting.

| Source | Used for |
| --- | --- |
| [LangChain contributing](https://docs.langchain.com/oss/python/contributing/overview) | New integrations not accepted as PRs to `langchain-ai` repos; publish independently |
| [LangGraph `ToolNode` reference](https://reference.langchain.com/python/langgraph.prebuilt/tool_node) | `@tool` + `ToolNode` wiring |
| [CrewAI `BUILDING_TOOLS.md`](https://github.com/crewAIInc/crewAI-tools/blob/main/BUILDING_TOOLS.md) | Tool layout, `args_schema`, env vars, tests, PR checklist |
| [CrewAI tools docs](https://docs.crewai.com/en/concepts/tools) | `@tool` decorator usage |
| [OpenAI Agents SDK tools](https://openai.github.io/openai-agents-python/tools/) | `function_tool`, hosted/local tools, approvals |
| [OpenAI Agents SDK guardrails](https://openai.github.io/openai-agents-python/guardrails/) and [tool guardrails reference](https://openai.github.io/openai-agents-python/ref/tool_guardrails/) | Guardrail surface |
| [Claude Agent SDK custom tools](https://code.claude.com/docs/en/agent-sdk/custom-tools) | `@tool`, `create_sdk_mcp_server`, `allowed_tools`, `tools=[]` |
| [Claude Agent SDK hooks](https://code.claude.com/docs/en/agent-sdk/hooks) | `PreToolUse`, `HookMatcher`, `on_failure="block"`, deny output shape |
| [Claude Agent SDK approvals](https://code.claude.com/docs/en/agent-sdk/user-input) | `canUseTool` vs hooks |
| [MCP Python SDK v2: what's new](https://py.sdk.modelcontextprotocol.io/whats-new/) | `FastMCP` → `MCPServer`; sync tools on worker thread |
| [AutoGen repository](https://github.com/microsoft/autogen) | Successor/maintenance signal |
| [Microsoft Agent Framework migration guide](https://learn.microsoft.com/agent-framework/migration-guide/from-autogen/) | AutoGen → Agent Framework |
| [`agent_framework` API](https://learn.microsoft.com/python/api/agent-framework-core/agent_framework) | `@ai_function`, `AIFunction`, `AgentMiddleware` |
| [PydanticAI contributing](https://pydantic.dev/docs/ai/project/contributing/) | Upstream after real users and stable API |
| [LlamaIndex issue #23372](https://github.com/run-llama/llama_index/issues/23372), [PR #23373](https://github.com/run-llama/llama_index/pull/23373) | External tools contribution route clarification |
| [ContextForge plugin framework](https://ibm.github.io/mcp-context-forge/1.1.x/using/plugins/) | CPEX plugin hooks (`tool_pre_invoke`, `tool_post_invoke`) |
| [Docker MCP Gateway interceptor example](https://github.com/ajeetraina/mcp-gateway-interceptors) | Before/after interceptor pattern (community; verify official docs) |
| [OpenHands docs](https://docs.openhands.dev/) | Contribution/security guidelines index |
| [Mastra issue #17606](https://github.com/mastra-ai/mastra/issues/17606) | Demand for tool-call governance middleware |
| [Vercel AI SDK docs](https://vercel.com/docs/ai-sdk) | Tool `execute`, `needsApproval`, guardrail guidance |

Internal sources: [`docs/INTEGRATIONS.md`](../INTEGRATIONS.md),
[`integrations/README.md`](../../integrations/README.md),
[`docs/AEGIS.md`](../AEGIS.md), and the adapter modules under
[`integrations/python/qat_aegis_frameworks/`](../../integrations/python/qat_aegis_frameworks).
