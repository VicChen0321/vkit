---
name: principle-model-the-domain
description: "Encode the domain in one structure instead of conditionals scattered across the code. Apply when: stateful logic; code that branches heavily; the same assumption about a shape repeated in several files."
disable-model-invocation: true
---

# Model the domain

Encode the domain in one structure instead of conditionals scattered across the code.

**Apply when:** stateful logic; code that branches heavily; the same assumption about a shape repeated in several files.

- For a lifecycle with states and transitions, use an explicit state machine or enum with allowed transitions.
- For rules that vary by type or category, use a table, registry, or polymorphic type, not a chain of `if`s.
- For values with meaning (money, IDs, durations), use a type, not a bare primitive.
- One place owns each rule. Everything else asks it.

**Signs you skipped it:** the same `switch` on a status in several files; a new case requires edits in many places; an invalid transition is caught only at runtime, if at all.
