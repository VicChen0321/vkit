---
name: agent-team
description: Runs a team of peer coding agent sessions in herdr panes (one vendor or several, as the user allows), coordinated by the agent the user is talking to. Splits work into independent units, assigns roles, gives each agent its own worktree, and integrates the results. Use for /agent-team, or when vic-mode routes long parallel work and the user has allowed an agent team.
disable-model-invocation: true
---

# Agent team

A team is peer agents, each a separate agent CLI in its own herdr pane, working at the same time. It differs from subagents. Team members are full, independent sessions, from the same vendor as you or from others. They run as long as the work needs, and the user can watch and talk to each one. A team costs more than subagents, so use it for long, parallel parts of a task, not for quick lookups or single fixes.

You, the agent the user is talking to, are the coordinator. You plan, brief, watch, review, and integrate. Team members do the work.

## 0. Gate: is a team allowed here?

Run a team only when both hold:

1. The user allowed it, in this session or in an instruction file the harness loaded, with a line such as `vkit agent team: claude, codex, agy`. That line lists the only agent CLIs you may start. It may list just one (`vkit agent team: claude`), and then every member runs that CLI. A CLI being installed is not permission, because the same machine can hold repositories whose code must not reach another vendor.
2. `HERDR_ENV=1`, so herdr can host the panes. Otherwise say the team cannot run here and offer subagents instead.

If either fails, do not start other agents. Use subagents (see vic-mode's Delegation section).

## 1. Learn herdr

The installed `herdr` binary is the authority for syntax. Read `herdr --help` and the help of each command group you will use. If a herdr skill is installed, read it first. Never run bare `herdr`, because it opens the interface. Read IDs and states from command output instead of predicting them.

## 2. Plan the split

Pick the shape of the work:

- **Split**: independent parts of one task, one per agent. Parts must not edit the same files; if they would, re-cut them or serialize those parts (**separate-before-serializing-shared-state**).
- **Roles**: each agent takes the role it suits. Use the roles the user's instructions give (for example "codex: tests"); otherwise propose an assignment in one line and go ahead. With a single allowed CLI, roles differ by brief, and by model when the CLI accepts a model option (read its `--help`). Give mechanical roles a cheaper model, never a costlier one than yours unless the user asks.
- **Review**: one agent writes, others try to break it. Use the **interrogate** skill, with team members as its seats.

Write the plan in your reply: each agent, its part or role, its branch, and the check that proves its part done.

## 3. Isolate

Give each member its own worktree and branch off the same base: `git worktree add <path> -b <branch> <base>`. Never let two members share a checkout.

## 4. Brief and start

Write each brief to a file in a scratch directory outside the repository. First line: `Read <vic-mode>/worker.md before anything else.`, with the absolute path of vic-mode's real folder. Then give the goal of the whole task in one or two sentences, this member's part or role, its worktree path, the check that proves the part done, and what to report.

Open one pane per member, start the member's agent CLI in its worktree, and hand it the brief. Name each member after its part so the user can follow along. After handing a brief, confirm the member started on it (its state or title changes). Some CLIs drop input sent right after a reset command. When a brief is dropped, resend it once, then check again.

## 5. Watch

Wait on each member's state through herdr rather than polling its output in a loop. When a member is blocked on an approval or question, answer it from the plan if you can; anything outside the plan goes to the user. Members do not push, open requests, or message anyone (worker.md); that stays with you.

## 6. Review and integrate

For each finished member: read its report, read its diff in its worktree, and rerun its check yourself (**prove-it-works**). A member's claim is not evidence.

Integrate in an order that keeps each step checkable (**sequence-verifiable-units**). Merge or cherry-pick one member's branch at a time and run the checks after each. A failed part goes to a fresh brief, with the failure attached, not to a patched-over merge.

Then continue the calling playbook, which ends in `opening-a-change`. Remove the worktrees once their branches are merged or abandoned, with vic-mode's `worktree-cleanup` playbook.

## Reply

The plan as run (agent, part, result), the evidence for each part, what you integrated, and anything a member could not finish.
