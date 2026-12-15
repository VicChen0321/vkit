---
name: reflect
description: Turns the lessons of a finished task into proposed changes to vkit, the user's own agent config, or the project, and applies only the ones the user approves. Use for /reflect, "capture what we learned", or at the end of a vic-mode task that taught something.
disable-model-invocation: true
---

# Reflect

Capture what this session taught, so the next session does not repeat it. Propose first; change nothing until the user approves.

## 1. Collect candidate lessons

Read back over this session. A candidate is something that would change a future agent's decision: a correction the user made, a dead end that cost time, a check that caught a real problem, a step a playbook was missing.

Drop anything that only applies to this one task. One occurrence is an anecdote, so mark single-session lessons as weak.

## 2. Route each lesson to where it belongs

| Kind of lesson | Destination |
|---|---|
| Engineering discipline that holds for any project | vkit: a principle, a playbook step, or a check |
| A writing pattern that makes any text worse (filler, a stock phrase, a misused connector) | vkit: a rule in the **unslop** skill |
| A personal preference (reply language, favorite tools) | The user's own agent config, outside vkit |
| A rule for one repository | That repository's `AGENTS.md`, or better, a check in its CI |
| Anything naming an organization, internal system, or person | Never vkit. vkit is public. Route it to the user's config or the project. |

For each, pick the strongest form that works (the `principle-encode-lessons-in-structure` skill): structure or a type, then a lint or check, then a test, then a script, and prose last.

## 3. Propose

Present three lists:

- **Accept**: lessons worth encoding now. For each: the evidence from this session, the destination file, the exact change (a short diff), and why that form.
- **Backlog**: plausible but weak, for example seen only once. Say what would promote it.
- **Reject**: considered and dropped, with the reason.

Ask the user which to apply. This is the one step that always waits for the user.

## 4. Apply the approved ones

- vkit changes go to a git clone of vkit, never to an installed copy. Resolve this skill's folder through its symlink (`realpath`) and go up to the folder that holds `skills/`:
  - A path that contains `/plugins/cache/` or `/.gemini/config/plugins/` is a plugin install. Edits there are lost on the next update. Use the clone named by a line such as `vkit clone: ~/src/vkit` in the user's instruction files, or ask the user for its path. Without a clone, offer to clone the `repository` URL from the installed `plugin.json`.
  - Any other path is the clone itself.

  Work on a new branch in the clone, never on the default branch, and leave the user's current project untouched. Edit, run `scripts/check.sh`, and commit each lesson separately in English with a `type(scope): subject` title. Do not push unless the user asks. For a plugin install, the change reaches sessions only after it is pushed, merged, and the plugin is updated; say so.
- Changes to the user's config or another repository: show the exact edit and apply it only to the files the user approved.
- Never edit vkit in the middle of another task. Reflect runs after the task, in the session where the lessons happened, because it reads that session's conversation, which another session cannot see.

## Reply

What was applied and where, with commit hashes for vkit; what went to the backlog.
