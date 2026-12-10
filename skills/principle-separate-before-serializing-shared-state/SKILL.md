---
name: principle-separate-before-serializing-shared-state
description: "When concurrent actors might write the same thing, remove the sharing before adding coordination. Apply when: threads, processes, jobs, agents, or services might write the same row, file, key, branch, or object."
disable-model-invocation: true
---

# Separate before serializing shared state

When concurrent actors might write the same thing, remove the sharing before adding coordination.

**Apply when:** threads, processes, jobs, agents, or services might write the same row, file, key, branch, or object.

- First ask whether they need to share at all: partition by key, give each actor its own copy, worktree, or queue, and merge results at the end.
- Add locks, transactions, or a single writer only when one shared owner is a real invariant of the domain.
- When you do serialize, do it in the structure (one owner, one queue, a database constraint), not by convention.

**Signs you skipped it:** a lock added to fix a race nobody understood; parallel agents editing the same branch; "it works if we run them one at a time".
