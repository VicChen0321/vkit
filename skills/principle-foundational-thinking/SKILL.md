---
name: principle-foundational-thinking
description: "Get the data structures right first, and the code that uses them becomes obvious. Apply when: before writing logic; choosing types, records, tables, or collections; deciding what to build first."
disable-model-invocation: true
---

# Foundational thinking

Get the data structures right first, and the code that uses them becomes obvious.

**Apply when:** before writing logic; choosing types, records, tables, or collections; deciding what to build first.

- Name the data shape before the algorithm: what fields exist, which are optional, which combinations are legal.
- Build the scaffold (types, interfaces, storage) before the feature logic that fills it.
- Ask what concurrent actors share, and whether they need to.
- If the logic keeps fighting the shape, change the shape.

**Signs you skipped it:** null checks spread across call sites; a boolean that only makes sense when another field is set; logic that reconstructs a structure the data should have held.
