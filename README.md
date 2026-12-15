# vkit

English | [繁體中文](./README.zh-TW.md)

A small kit of agent skills for rigorous engineering work: route each task to a playbook, apply named principles, prove the result on the real artifact, and let a panel of reviewers, across vendors where you allow it, try to break risky changes.

vkit is harness-neutral. The same skills run in Claude Code, Codex, and Antigravity.

## Inspiration

vkit borrows its architecture from [pstack](https://github.com/cursor/plugins/tree/main/pstack) by poteto (MIT): one mode skill as the entry point, playbooks as copyable step lists, principles as short named rules, and a shared rule file for every subagent. The content is rewritten from scratch, with three differences:

- **Harness-neutral.** pstack targets Cursor first. vkit is plain `SKILL.md` folders linked into each harness.
- **No settings file.** vkit infers what it can from the repository: which forge, which CLI is logged in, what language recent commits use. It takes preferences from the instruction files your harness already loads, such as `AGENTS.md` or `CLAUDE.md`.
- **Agent teams, opt-in.** pstack mixes vendors inside one IDE. vkit coordinates separate agent CLIs as a team in [herdr](https://herdr.dev) panes, using only the CLIs you allow on that machine. That can be several vendors, such as Claude Code, Codex, and Antigravity, where that is fine, or a single one where code must stay with one vendor.

## Install

Opening pull or merge requests needs `gh` or `glab`. Install vkit as a plugin, or link the skills from a clone. Pick one per harness, not both, or every skill shows up twice.

### As a plugin

This repository is a plugin and its own marketplace for each harness. It lives at [github.com/VicChen0321/vkit](https://github.com/VicChen0321/vkit); for a fork, replace `VicChen0321` with your account.

**Claude Code**

```text
/plugin marketplace add VicChen0321/vkit
/plugin install vkit@vkit
```

Plugin skills are namespaced: `/vkit:vic-mode`, `/vkit:principle-prove-it-works`.

**Codex**

```sh
codex plugin marketplace add VicChen0321/vkit
codex plugin add vkit@vkit
```

**Antigravity**

```sh
agy plugin install https://github.com/VicChen0321/vkit
```

After installing, run `/setup-vkit` (`/vkit:setup-vkit` in Claude Code) once. It checks the tools vkit uses and skips linking when vkit is installed as a plugin.

### From a clone (for development)

Requires `bash`, `git`, `rg`, and `fd`. Clone the repository, then ask your agent to set it up:

```sh
git clone <this repo> ~/src/vkit
```

```text
Read ~/src/vkit/skills/setup-vkit/SKILL.md and follow it.
```

[`setup-vkit`](./skills/setup-vkit/SKILL.md) checks your tools, links the skills, and verifies the result. Edits in the clone take effect in the next session with no reinstall. Run `/setup-vkit` again after pulling new skills.

To link the skills without the guided setup:

```sh
~/src/vkit/scripts/install.sh install
```

The script links each skill into `~/.agents/skills/` (read directly by Codex) and mirrors it into `~/.claude/skills/` and `~/.gemini/config/skills/` when those folders exist. It never replaces an existing file or a link that points elsewhere, and it is safe to rerun. Override the folders with `VKIT_SKILLS_DIR` and `VKIT_MIRROR_DIRS`. `scripts/install.sh uninstall` removes only the links it created.

## Use

Start a task with `/vic-mode` (Claude Code, Antigravity) or `$vic-mode` (Codex):

```text
/vic-mode the export job sometimes writes duplicate rows after a retry. reproduce it, fix it, prove it.
```

vic-mode restates the goal and the smallest change that meets it, picks a playbook, copies its steps into the todo list, and follows them.

| Skill | Use it for |
|---|---|
| [`vic-mode`](./skills/vic-mode/SKILL.md) | The entry point for any non-trivial task. |
| [`interrogate`](./skills/interrogate/SKILL.md) | A review panel that keeps only findings proven by a run. vic-mode also starts it for risky changes. |
| [`arena`](./skills/arena/SKILL.md) | A bakeoff: several candidates attempt the same design, a rubric fixed in advance picks a base, and the best parts of the others are grafted in. |
| [`agent-team`](./skills/agent-team/SKILL.md) | Peer agent sessions in herdr panes, each in its own worktree, coordinated by the agent you talk to. Opt-in, limited to the CLIs you allow. |
| [`architect`](./skills/architect/SKILL.md) | Design before code: trace what the change touches, sketch two shapes, freeze the chosen one as a contract, and own it while the code is built. |
| [`tdd`](./skills/tdd/SKILL.md) | Test-driven development inside any task: a failing test from the caller's side, the least code that passes, a cleanup under green. |
| [`benchmark-checklist`](./skills/benchmark-checklist/SKILL.md) | Vet a performance number before trusting it: the limiter, tuning, physical limits, errors, repeatability, end-to-end relevance, and whether the work happened. |
| [`create-verification-skill`](./skills/create-verification-skill/SKILL.md) | Generate a project-local skill that launches and drives the real app like a user and captures evidence, then prove it by running it once. |
| [`reflect`](./skills/reflect/SKILL.md) | After a task, propose lessons to encode, and apply only the ones you approve. |
| [`correct`](./skills/correct/SKILL.md) | Make the mistakes agents keep repeating in a repository impossible: architecture, types, a check, a test, and written rules last. |
| [`unslop`](./skills/unslop/SKILL.md) | Cut machine-written tells from any prose, in English and Chinese. vic-mode applies it to replies, commits, request bodies, and documents. |
| [`typescript-best-practices`](./skills/typescript-best-practices/SKILL.md) | TypeScript rules that make the compiler reject bugs, with examples. The agent loads it on its own for .ts and .tsx files. |
| [`setup-vkit`](./skills/setup-vkit/SKILL.md) | Install vkit, or link newly pulled skills. |

### Playbooks

| Playbook | For |
|---|---|
| [investigation](./skills/vic-mode/playbooks/investigation.md) | A read-only question: how or why something works, or which option to pick. |
| [bug-fix](./skills/vic-mode/playbooks/bug-fix.md) | Reproduce, find the root cause, fix, prove. |
| [feature](./skills/vic-mode/playbooks/feature.md) | New behavior, built from a named data shape. |
| [refactoring](./skills/vic-mode/playbooks/refactoring.md) | Structure changes that keep behavior identical. |
| [prototype](./skills/vic-mode/playbooks/prototype.md) | A throwaway experiment that settles a design question. |
| [perf-issue](./skills/vic-mode/playbooks/perf-issue.md) | Too slow or too costly: a measured target, a baseline, one change per measurement. |
| [hillclimb](./skills/vic-mode/playbooks/hillclimb.md) | Improve one metric over many attempts: a frozen measurement, keep or revert each change, a decision log. |
| [runtime-forensics](./skills/vic-mode/playbooks/runtime-forensics.md) | A live process misbehaves, or an existing dump or trace needs reading: capture or load it, reduce it, diagnose. No fix. |
| [figure-it-out](./skills/vic-mode/playbooks/figure-it-out.md) | Large or unattended work no other playbook fits: design the phases first, run each as an experiment, keep a decision log. |
| [multi-phase-plan](./skills/vic-mode/playbooks/multi-phase-plan.md) | A plan only: several requests in landing order, each with its dependencies and concrete checks. |
| [opening-a-change](./skills/vic-mode/playbooks/opening-a-change.md) | Commits and the pull or merge request. Every playbook ends here. |
| [babysit](./skills/vic-mode/playbooks/babysit.md) | Take an open pull or merge request to merge-ready on GitHub or GitLab. Never merges. |
| [pause-safely](./skills/vic-mode/playbooks/pause-safely.md) | Stop on request: a `wip` commit and a resume note another session can pick up. |
| [session-pickup](./skills/vic-mode/playbooks/session-pickup.md) | Continue work another session started, without redoing it. |
| [worktree-cleanup](./skills/vic-mode/playbooks/worktree-cleanup.md) | Remove finished worktrees without losing uncommitted or unpushed work. |

### Principles

Twenty short rules, each its own explicit-only skill named `principle-<name>` under [`skills/`](./skills/). vic-mode reads the ones a task triggers and names, in its reply, each principle that changed a decision. Call one directly with `/principle-prove-it-works` (Claude Code, Antigravity) or `$principle-prove-it-works` (Codex), or steer with the name during a vic-mode run: "apply prove-it-works: run the real import and show me the rows".

- **Scope and design:** smallest-change, foundational-thinking, converge-on-target, attack-the-premise, minimize-reader-load, build-the-lever
- **Architecture:** model-the-domain, boundary-discipline, type-system-discipline, treat-input-as-hostile, make-operations-idempotent, separate-before-serializing-shared-state
- **Verification:** prove-it-works, fix-root-causes, sequence-verifiable-units, test-behavior-not-implementation, explain-the-number
- **Delegation and meta:** guard-the-context-window, never-block-on-the-human, encode-lessons-in-structure

Explicit-only means the model never loads a skill on its own. Claude Code and Antigravity read `disable-model-invocation: true` from the frontmatter. Codex ignores that field and reads `policy.allow_implicit_invocation: false` from `agents/openai.yaml` instead, so every explicit-only skill ships both.

## How vic-mode adapts to a repository

vkit has no settings file. It works things out in this order:

| Decision | How |
|---|---|
| Autonomy | What you say in the session, then your instruction files (`AGENTS.md`, `CLAUDE.md`, or equivalent). Default: local reversible work proceeds. vic-mode asks once before anything that leaves the machine, such as a push, a pull or merge request, or a comment. Force-push, deploys, and deleting data always stop. |
| Forge | `github.com` uses `gh`. Any other host uses whichever of `glab` or `gh` is logged in to it. |
| Commit language | Your instructions, then the language of the repository's recent commits, then your reply language. |
| Delegation | Subagents for short, contained pieces. An agent team, when allowed (see below), for long parallel work you may want to watch or steer. |
| Models | Subagents doing code or judgment use the session's model, at `high` effort for implementation and `xhigh` for review and hard debugging; mechanical work may use a cheaper tier. Never a costlier one unless you ask. In a team, the choice is which agent takes which role. |
| Review panel | When you ask, and automatically for concurrency, data migrations, auth or money, cross-module APIs, and trust boundaries. A change at a trust boundary, meaning a new entry point, authorization, or secrets or personal data, also gets a security reviewer that attacks the change as an outsider. Reviewers spread across the vendors you allow, or across models when you allow one vendor. |
| Integrations | vic-mode uses log search, metrics, a knowledge base, an issue tracker, or chat when a skill, MCP server, or CLI for them is available in the session. |

To make one repository different, write the rule in that repository's `AGENTS.md` (for example "push and open pull requests without asking", or "write commit messages in English").

### Allowing an agent team

An installed CLI is not permission, because the same machine may hold code that must not reach another vendor. List the CLIs a team may use in each machine's user-level instructions, for example in `~/.agents/AGENTS.md`:

```text
# A machine where several vendors are fine
vkit agent team: claude, codex, agy

# A machine where code stays with one vendor
vkit agent team: claude
```

Add roles in plain words if you want them, such as "codex: tests". Without that line, or without herdr, vic-mode uses subagents only.

### Lean usage

On a plan with a tight usage limit, add this line to the same instruction file, or say "lean mode" in a session:

```text
vkit usage: lean
```

vic-mode still delegates, so the main context stays small. It picks the model per task: `haiku` for searches and checks, `sonnet` for implementation, `opus` at `high` for review and stubborn bugs. A review panel shrinks to one reviewer.

## Make it yours

- Fork it and rename `vic-mode` to your own mode.
- Keep personal preferences (reply language, tools) in your own agent instructions, not here. vkit holds engineering discipline, and writing discipline through the `unslop` skill.
- Run `/reflect` after a task that taught you something. It routes each lesson to vkit, your own instructions, or the project, and prefers a check over more prose. Run it in the session where the task happened. With a plugin install, reflect writes vkit edits to your clone. Name the clone with a line such as `vkit clone: ~/src/vkit` in your instructions, or reflect asks for it. Push the edits and update the plugin to pick them up.

## Contributing

- Write skills in English, harness-neutral, and reference other files by relative path.
- Commit messages in English: `type(scope): subject`.
- Run `scripts/check.sh` before each commit. It validates frontmatter, the Codex policy files, the principle and playbook indexes, and relative links.
- To keep private strings out of a public fork, list them one per line in `.git/info/vkit-denylist` inside your clone. That file is never committed. The check fails when any of its strings appears in a file that could be published.

## License

[MIT](./LICENSE)
