---
name: correct
description: Finds the mistakes agents keep repeating in a repository and makes each one impossible. It works through architecture first, then types, then a check whose error names the fix, then a test, and written rules last. Proves every new check fails on a real past mistake. Use for /correct, "agents keep doing X here", or "stop this from happening again".
disable-model-invocation: true
---

# Correct

Agents keep making the same mistakes in this repository. Change the repository so the next agent cannot make them.

Assume every contributor is an agent that sees only the files it opened, copies the nearest example, and takes the shortest path that compiles. Design the repository so that a change that looks right from one file is right for the whole repository.

This differs from **reflect**, which turns one session's lessons into proposals. Correct sweeps the repository's history for mistakes that already repeated. It changes the project you run it in, never vkit.

## 1. Find the mistake classes

Read the record, not your memory of it:

- Recent commits and reverts (`git log`, `git log --grep=revert -i`), and fixes that follow a change within days.
- Review comments on merged pull or merge requests, when the forge CLI is logged in.
- The agent instruction files (`AGENTS.md`, `CLAUDE.md`, or equivalent). Every rule there is a mistake someone saw.
- Code comments that explain a workaround or warn "do not".
- The issue tracker or chat, when available, for incidents caused by a change.

Group the mistakes into classes, such as "imports the internal client instead of the wrapper" or "adds a column without a migration". A class counts once it has happened twice. Delegate a wide sweep and keep only the classes with their evidence (**guard-the-context-window**).

## 2. Fix each class at the highest level that works

Try the levels in order, and stop at the first that makes the mistake impossible or loud:

1. **Architecture removes it.** Give each piece of state one owner and each task one supported way. Hide internals so the wrong import fails. Replace hand-synced lists with one source of truth. Delete the old way and the dead code an agent would copy (**smallest-change**, **converge-on-target**).
2. **Types forbid it.** Make the bad state unwritable (**type-system-discipline**).
3. **A check catches it.** When bad code still compiles, add a lint rule or CI check whose error names the file, type, or function to use instead. When the pattern is already common, fail only when a change adds more of it.
4. **A test catches it.** Fix or delete a test that keeps passing when its behavior breaks, or fails when only internals change (**test-behavior-not-implementation**).
5. **A written rule, last,** and only for judgment calls no check can make. Nothing fails when an agent skips a rule.

## 3. Fix and prove

Fix the most frequent classes now, one commit each (**sequence-verifiable-units**). Prove each new check fails on a real past mistake by checking out or reapplying the offending change and showing the error. A check never seen failing proves nothing. Make the same command run locally and in CI. An exception goes on the offending line with a reason and an expiry date, and the user approves it.

## 4. Keep the rule table

In the project's agent instruction file, keep a table pairing each rule with what enforces it, or "nothing: judgment call". When the user corrects an agent for a mistake whose rule is already in the table with nothing enforcing it, that is a repeat. Fix it at the highest level that works, in the same change. Remove a rule once its mistake can no longer happen.

## Reply

Each class with its evidence (commits, comments, reverts); the level you chose and why a higher level did not work; for each new check, the past mistake it failed on; and the classes you found but did not fix yet.
