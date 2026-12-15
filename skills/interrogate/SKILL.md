---
name: interrogate
description: Review panel. Gives a change to several reviewers (agent team members when the user allowed a team, otherwise same-harness subagents), asks each to break it, and keeps only findings proven by a run. Use for /interrogate, "review this with other models", or when vic-mode's risk rule triggers it.
disable-model-invocation: true
---

# Interrogate

One model's blind spots are often shared by its own reviewers. A panel spread across vendors catches more, when the user allows other vendors to see the code. A finding counts only when a run proves it.

## 1. Prepare the brief

- Write the diff to a file: `git diff <base>...HEAD > <scratch>/review.diff`. Use a scratch directory outside the repository.
- Write the brief to `<scratch>/brief.md`: the goal of the change in one or two sentences, the path to the diff, the repository path, the base commit, and this instruction:

  > Try to break this change. For each problem you find, give the file and line, the input or sequence that triggers it, and a command or test that demonstrates it. Do not edit files in the repository; work in a copy or a worktree if you need to run something. If you find nothing you can demonstrate, say so. Report problems you suspect but could not demonstrate separately, marked unproven.

- When the change crosses a trust boundary (a new or changed entry point, an authorization check, or code handling secrets or personal data), one seat is the security seat. Its brief adds:

  > Attack this change as an outsider and as a logged-in user of another account. Try to read or change data you should not reach, run your own query, command, or markup through an input, escalate a role, or get a secret or personal data into a log, response, or error. Each finding needs the request or input that succeeds against the real code, such as a failing test or a request and its response. Check against the principle at `<vkit>/skills/principle-treat-input-as-hostile/SKILL.md`.

  Fill `<vkit>` with the absolute real path of the folder that holds `skills/`.
- If vic-mode is in use, the brief's first line is `Read <vic-mode>/worker.md before anything else.`

## 2. Seat the panel

Aim for three reviewers. Under vic-mode's lean usage, or when the user asks for fewer, seat one reviewer on the review row of vic-mode's lean usage table. When that single seat reviews a trust boundary change, it gets the security brief as well.

- **Agent team allowed** (the gate in `../agent-team/SKILL.md`, step 0): run reviewers as team members through the **agent-team** skill, with this brief and their own worktrees. Prefer allowed agents from a vendor other than yours. When only your own vendor is allowed, vary the model across seats if the CLI accepts a model option, never choosing a costlier one than yours unless the user asks. Fill remaining seats with subagents.
- **Otherwise**: seat same-harness subagents only. Never start another vendor's CLI because it happens to be installed: the code may not be allowed to leave this vendor. If the harness lets a subagent use a different model, vary it across seats.

Never pass credentials or secrets in a brief. Tell the user which seats ran, on which vendors or models.

## 3. Verify every finding

- Collect all reports. Merge duplicates.
- For each finding, run the demonstration it gives, or write one. Keep it only if the run shows the problem.
- Unproven findings: judge each on its merits. Either demonstrate it yourself, or list it as unproven with your assessment. Never drop one silently.
- Fixing proven findings is the calling playbook's job. Each fix gets its own check.

## 4. Later rounds

- Re-review only the diff since the last reviewed commit.
- When a round's proven findings share a mechanism with the previous round's (the same lock, state fold, or ordering), stop patching. Brief one structural change that removes the whole class, and say so in the next brief.
- Cap rounds by risk: about 2 for internal tooling, about 5 for money, persisted data, authentication, or security. At the cap, stop and list what remains in plain words for the user to decide: merge, fix again, or defer.

## Reply

Proven findings first, each with its demonstration output. Then unproven ones with your assessment. Then the panel: which reviewers ran, on which vendors or models.
