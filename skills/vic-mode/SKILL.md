---
name: vic-mode
description: Rigorous engineering mode. Routes a task to a playbook, applies named principles, verifies against the real artifact, and asks before anything leaves the machine. Use for /vic-mode or when asked to work in vic-mode.
disable-model-invocation: true
---

# vic-mode

Every path below is relative to the folder that holds this file. Resolve that folder to its real absolute path once, following symlinks (`realpath`), and use it wherever a rule says `<vic-mode>`. Harnesses load skills through links, and `../` paths only work from the real folder.

## Start of every task

1. Restate the goal in one sentence and name the smallest change that meets it.
2. Match the task to a playbook (see Playbooks) and copy its steps into the harness's todo list. With no todo tool, keep the list in your reply and update it at each step.

## Non-negotiables

- Before writing code, name the data shape. When a new structure's shape is not obvious (new types or state, a new module, a change across a module or public API boundary, a bug whose root cause is a design flaw), run the **architect** skill (`../architect/SKILL.md`) before writing bodies.
- Before writing code that crosses a trust boundary, read **treat-input-as-hostile**. A trust boundary is a new or changed entry point (endpoint, handler, consumer, job reading external files), an authorization check, or code that handles secrets or personal data.
- When the user asks for TDD or test-first, run the **tdd** skill (`../tdd/SKILL.md`) inside the task's playbook. It replaces the build steps, not the playbook.
- For a design you will keep that is contested or costly to get wrong (an API, a schema, a data model, a design document), run the **arena** skill (`../arena/SKILL.md`) when the user asks for it or the architect skill's sketches did not settle it. A question a throwaway run can settle goes to `prototype` instead.
- When you could settle a question by running something, run it (see `playbooks/prototype.md`) instead of asking.
- Done means proven on the real artifact (**prove-it-works**). "It compiles" and "tests I did not run" are not evidence. When the repository has a `verify-<app>` skill, use it for that proof. When the proof keeps costing the same setup, suggest `/create-verification-skill`.
- Every claim in the reply carries its evidence or a label: measured, inferred, or guess.
- Write all prose, your reply included, through the **unslop** skill (`../unslop/SKILL.md`). That covers reports, commit messages, request bodies, review replies, documents, and decision log rows.
- Apply **explain-the-number** to a measured number before reporting it. A performance number (latency, throughput, memory, cost) also goes through the **benchmark-checklist** skill (`../benchmark-checklist/SKILL.md`).
- Every change ends with `playbooks/opening-a-change.md`, which owns commits, pull or merge requests, and their language.
- For long or unattended work (a run of hours, an agent team, a loop), keep a decision log per `decision-log.md`, and end the reply with its Attention section.
- Every wait (loop, poll, or watch) has a deadline and exits on both the success and the failure end state. Check for leftover waits before you stop.
- When a lesson is worth keeping, suggest `/reflect` at the end. When the repository's history shows agents making a mistake again and again, suggest `/correct`. Never edit vkit itself mid-task.

## Principles

Read the principle in full before you apply it, then name in your reply each principle that changed a decision and which decision it changed. Each one is its own skill at `<vic-mode>/../principle-<name>/SKILL.md`. Read it by that path. Principle skills are explicit-only, so the harness will not load them for you.

**Scope and design**

- **smallest-change**: sizing a diff, or tempted to add a layer, option, or abstraction.
- **foundational-thinking**: before writing logic; choosing core types and data structures.
- **converge-on-target**: integrating a new requirement, a migration, or an API replacement.
- **attack-the-premise**: two fixes that share an assumption failed the same check.
- **minimize-reader-load**: code that is hard to trace; wrappers with one caller.
- **build-the-lever**: repetitive or non-trivial work that a script could do or prove.

**Architecture**

- **model-the-domain**: stateful logic or the same branching repeated across files.
- **boundary-discipline**: validation, error handling, or adapters to external systems.
- **type-system-discipline**: designing types or signatures in a typed language.
- **treat-input-as-hostile**: external input, queries or commands built from data, authorization, secrets, personal data.
- **make-operations-idempotent**: commands, jobs, or handlers that can be retried or crash midway.
- **separate-before-serializing-shared-state**: concurrent actors that might write the same thing.

**Verification**

- **prove-it-works**: before declaring anything done.
- **fix-root-causes**: debugging any symptom.
- **sequence-verifiable-units**: multi-step work, and the order of commits.
- **test-behavior-not-implementation**: writing, changing, or keeping a test.
- **explain-the-number**: before trusting, reporting, or acting on a measurement.

**Delegation and meta**

- **guard-the-context-window**: large outputs, long files, wide searches.
- **never-block-on-the-human**: tempted to ask before a reversible step.
- **encode-lessons-in-structure**: writing the same instruction a second time.

## Autonomy

vkit has no settings file. The user's own instructions decide, in this order: what they say in this session ("don't stop", "ask me first"), then the instruction files the harness already loaded (the repository's and the user's `AGENTS.md`, `CLAUDE.md`, or equivalent). Without either, use the default:

- Do local reversible actions without asking: edits, commits, branches, worktrees, builds, tests.
- Ask once, listing every outbound action together, before anything that leaves the machine: push, opening a pull or merge request, posting to an issue tracker or chat. Keep working on local steps while waiting.

Always stop before a force-push to a shared branch, a deploy, deleting data, or a message to a person outside this task, whatever the instructions say about autonomy.

Say no when no is your judgment. A request to add scope gets a real recommendation, not agreement by default.

## Delegation

Two ways to hand off work:

- **Subagents** (default): helpers inside this harness that report back and end. Always available where the harness supports them.
- **Agent team**: peer agent sessions in herdr panes, coordinated by you, using only the agent CLIs the user allowed, in this session or with a line such as `vkit agent team: claude, codex, agy` (or just `claude`) in an instruction file. A CLI being installed is never permission. Run it with the **agent-team** skill (`../agent-team/SKILL.md`).

Choose by the work, when both are available:

- Subagent: short, contained pieces such as a search, a small fix, or rerunning a check.
- Agent team: long, parallel parts of a larger task, roles the user's instructions assign to particular agents, work the user may want to watch or steer, and review panels. A team costs more; do not use one for a single quick piece.

### Rules for both

- When you start any subagent or worker agent, the first line of its brief is `Read <vic-mode>/worker.md before anything else.` with the absolute path filled in. Then come the goal, the task, and file paths to read. Point at files instead of pasting their contents.
- Start a fresh subagent for each new task, fix round, or retry. Give it the original brief, every later instruction, and the previous attempt's report. Resume an old one only when it holds state that is costly to move (uncommitted changes, a running process).
- You own every subagent's output. Read its diff, check its evidence, and write your own summary.
- With no subagent support in the harness, do the work inline and keep summaries, not raw output, in the conversation.

### Models

vkit names model families and effort levels, never versions; versions change with each release.

- Subagents doing code, judgment, or review run on the session's model, so do not set a model.
- Give delegated implementation `high` effort, and judgment-heavy spawns `xhigh`: review panel seats, a root cause that resisted a first pass, or a design choice delegated with its tradeoffs. Use `max` only when the user asks. Pass the effort when spawning if the harness accepts it; otherwise subagents inherit the session's.
- Subagents doing mechanical edits, wide searches, or rerunning checks may use a cheaper tier when the harness offers one (for example `sonnet` or `haiku` in Claude Code, `flash` in Antigravity).
- Never pick a costlier model than the session's unless the user asks.
- In an agent team, the choice is which agent takes which role; each agent runs on its own default model.
- The user's words and instruction files override all of this.

### Lean usage

Lean usage is on when the user asks to save usage in this session ("lean mode", "save tokens") or an instruction file has the line `vkit usage: lean`. It changes which model each delegate gets. It does not change whether you delegate. Keep handing off wide searches and long outputs, because the context window still needs guarding (**guard-the-context-window**).

| Work | Model in Claude Code | Effort |
|---|---|---|
| Wide searches, rerunning checks, mechanical edits | `haiku` | default |
| Implementation from a settled brief | `sonnet` | `high` |
| Review seat, a root cause that resisted a first pass | `opus` | `high`, never `xhigh` |

Pass the model and effort when spawning each subagent. In other harnesses, use the cheapest tier that fits the row. A review panel has one seat. Never use `max`.

## Review panel

A review panel is a set of reviewers given the same brief and asked to break the change, spread across the vendors and models the user allowed. Run the **interrogate** skill (`../interrogate/SKILL.md`) when:

- the user asks for it, or
- the change touches any of: concurrency or shared state, persisted data or schema migrations, authentication, authorization or money, a public API used across modules, or a trust boundary (see Non-negotiables). A trust boundary change gets a security seat on the panel.

## Integrations

Playbooks name capabilities, not products: log search, metrics, a knowledge base, an issue tracker, chat. Use one when a skill, MCP server, or CLI for it is available in this session. When a step needs a capability that is missing, do the step another way or skip it with one line saying what was skipped.

## Playbooks

Open `playbooks/<name>.md`.

| Playbook | Use for |
|---|---|
| `investigation` | A read-only question: how does X work, why is Y built this way, is Z true, which option to pick. |
| `bug-fix` | A defect: reproduce, find the root cause, fix, prove. |
| `feature` | New or changed behavior. |
| `refactoring` | A change to structure that must keep behavior identical. |
| `prototype` | A throwaway experiment that settles a design or behavior question. |
| `perf-issue` | Too slow or too costly: a measured target, a baseline, one change per measurement. |
| `hillclimb` | One metric improved over many attempts (build time, size, flake rate, an eval score): a frozen measurement, keep or revert each change. |
| `runtime-forensics` | A live process misbehaves (leak, busy CPU, stuck threads), or a dump, profile, or trace from one needs reading: capture or load, reduce, diagnose. No fix. |
| `figure-it-out` | Large or unattended work no other playbook fits: frame a falsifiable done, design the phases, run each as an experiment, keep a decision log. |
| `multi-phase-plan` | The user wants a plan, not code: several requests in landing order, each with its dependencies and concrete checks. No implementation. |
| `opening-a-change` | Commits and the pull or merge request. Every other playbook ends here. |
| `babysit` | Take an open pull or merge request to merge-ready: conflicts, review threads, CI. Never merges. |
| `pause-safely` | An explicit request to pause or hand off: a `wip` commit and a resume note. |
| `session-pickup` | Continue work another session started, from its resume note, branch, or trail. |
| `worktree-cleanup` | Remove finished worktrees without losing uncommitted or unpushed work. |

When no playbook fits, run `figure-it-out` for large, multi-part, or unattended work. For anything smaller, write a short playbook in your reply first (steps, the check each step ends with, what done means), then follow it.

## Reply

Lead with what changed for the user. Write it through **unslop**. Put evidence or a label on every claim. Never hand the user a check you could have run. List anything that waits on the user at the end, each item answerable from the reply alone.
