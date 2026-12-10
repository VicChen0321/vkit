---
name: principle-smallest-change
description: "Solve the problem with the least new code, and remove before you add. Apply when: sizing a diff, or tempted to add a layer, option, flag, abstraction, or \"just in case\" handling."
disable-model-invocation: true
---

# Smallest change

Solve the problem with the least new code, and remove before you add.

**Apply when:** sizing a diff, or tempted to add a layer, option, flag, abstraction, or "just in case" handling.

- Look for what you can delete first: dead code, unused options, redundant checks, stale references. Build on the simpler base.
- Prefer changing one existing place over adding a new one.
- An abstraction needs at least two real callers today, not imagined future ones.
- A defensive check needs a state that can really happen. Name it, or drop the check.

**Signs you skipped it:** the diff adds more than the problem needs; a new helper has one caller; a config option nobody asked for.
