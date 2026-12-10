---
name: principle-sequence-verifiable-units
description: "Break work into small units that each end in a check, and verify each before starting the next. Apply when: multi-step work such as migrations, sweeps, or runs of similar edits; ordering commits and stacked changes."
disable-model-invocation: true
---

# Sequence verifiable units

Break work into small units that each end in a check, and verify each before starting the next.

**Apply when:** multi-step work such as migrations, sweeps, or runs of similar edits; ordering commits and stacked changes.

- Each unit ends in a state you can check: tests pass, the build works, a script confirms the result.
- Do not start the next unit until the current one passes. A failure then points at one unit.
- Order commits so the sequence proves itself: a failing test before its fix; a pure move before the edit that relies on it; a new API before callers move to it.
- Each commit should build and pass tests on its own.

**Signs you skipped it:** one giant commit; a failure that could come from any of ten changes; a commit that only compiles together with the next one.
