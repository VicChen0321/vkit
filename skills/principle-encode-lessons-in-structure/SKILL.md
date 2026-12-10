---
name: principle-encode-lessons-in-structure
description: "When you write the same instruction twice, turn it into something that fails when ignored. Apply when: you catch yourself repeating a correction, a rule, or a warning."
disable-model-invocation: true
---

# Encode lessons in structure

When you write the same instruction twice, turn it into something that fails when ignored.

**Apply when:** you catch yourself repeating a correction, a rule, or a warning.

Prefer the highest level that works:

1. Architecture or data structure that makes the mistake impossible.
2. A type, lint, or CI check whose error message names the fix.
3. A test.
4. A script that does the step correctly every time.
5. Prose in a doc, skill, or agent rule. Nothing fails when an agent skips prose, so this comes last.

**Signs you skipped it:** the same review comment on many changes; a rule in AGENTS.md that is broken every week; "remember to..." in a doc.
