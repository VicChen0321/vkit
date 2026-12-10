---
name: principle-converge-on-target
description: "Design as if the new requirement had been there from day one, and move straight to that design. Apply when: integrating a new requirement into an existing design; a migration; replacing an internal API."
disable-model-invocation: true
---

# Converge on target

Design as if the new requirement had been there from day one, and move straight to that design.

**Apply when:** integrating a new requirement into an existing design; a migration; replacing an internal API.

- Ask what the design would look like if this requirement had been known at the start. Aim for that, not for the smallest bolt-on.
- Migrate every caller and delete the old API in the same wave. Do not keep a compatibility layer for internal callers.
- Do not build smooth intermediate states that exist only to be thrown away. Each phase should move toward the target, not around it.
- A compatibility layer is justified only by callers you cannot change (external clients, persisted data, other teams' release cycles). Name them.

**Signs you skipped it:** a `legacy` or `v2` path next to the old one with no removal plan; an adapter that translates between two shapes you own; a flag that will never be turned off.
