---
name: principle-minimize-reader-load
description: "Code is read far more than it is written. Count what a reader must hold in their head. Apply when: shaping or reviewing code that is hard to follow."
disable-model-invocation: true
---

# Minimize reader load

Code is read far more than it is written. Count what a reader must hold in their head.

**Apply when:** shaping or reviewing code that is hard to follow.

- Count the hops from a question ("where is this value set?") to its answer. Fewer is better.
- Collapse wrappers, interfaces, and factories that have a single caller or implementation.
- Shrink mutable scope by narrowing the lifetime and visibility of anything that changes.
- Make data flow explicit through parameters and return values rather than hidden fields or globals.

**Signs you skipped it:** jumping through four files to find one rule; an interface with one implementation and no test double; a field written in one method and read in a distant one.
