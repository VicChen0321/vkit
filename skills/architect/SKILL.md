---
name: architect
description: Design before code. Traces every system a change touches, sketches two different shapes (types, signatures, module boundaries), picks one by ownership and caller knowledge, freezes it as a contract, and keeps ownership of that shape while the implementation fills in. Use for /architect, "architect this", "design this first", or when vic-mode routes non-trivial structure here.
disable-model-invocation: true
---

# Architect

Code written before its shape is decided locks in the first shape that came to mind. Architect is a method with no playbook of its own. It runs inside whichever playbook needs a new structure, such as a feature, a refactoring's target shape, or a bug whose root cause is a design flaw. Skip it when the change is plain and local, and say so in one line.

## 1. Trace what the change touches

Before designing anything, map it. Read the code; do not guess from names.

- Entry points: what calls into the area, and what it calls out to.
- Where each piece of state lives today, who writes it, and who reads it.
- Data that leaves the process: API responses, stored rows, queue messages, cache entries, files. Each has readers a symbol search will not find, in this repository or in other services.
- Actors that run at the same time: requests, jobs, consumers, retries (**separate-before-serializing-shared-state**).

Keep the map to a short list. Delegate a wide trace and keep only its summary (**guard-the-context-window**).

## 2. Name the data shape

Name the types, the states, and which states are illegal (**foundational-thinking**). Make illegal states unrepresentable where the language allows (**model-the-domain**, **type-system-discipline**).

## 3. Sketch two different shapes

Write the caller's code first, for the most common case, then the signatures it needs. Then sketch a second shape that differs in substance: where the state lives, who owns it, how the modules split. Two namings of one design are one sketch.

Pick by these criteria, in a small table:

- Each piece of state has one owner.
- Each task has one way to do it.
- Callers need to know the least: fewer parameters, fewer steps, fewer concepts.
- It removes branches or illegal states rather than adding indirection (**minimize-reader-load**).

When the sketches do not settle it, run something. A question a throwaway run can settle goes to the `prototype` playbook in vic-mode (`../vic-mode/playbooks/prototype.md`). A shape that is contested and costly to change later goes to the **arena** skill (`../arena/SKILL.md`).

## 4. Freeze the shape as a contract

Write the chosen shape down where the implementation can be checked against it: type definitions and signatures as compiling stubs where the language allows, plus a few lines naming each module's job and each piece of state's owner. This is the contract. Every worker brief points at it.

## 5. Own the shape while it is built

The shape is yours until the change ships, whoever writes the bodies.

- Workers implement against the contract. When one finds the task needs a different shape, it stops and reports instead of changing it. You decide, update the contract, and tell every worker whose part it touches.
- The same holds when you implement yourself. A body that needs a workaround the shape does not allow points to a problem in the shape. Revise the shape rather than patching around it, and when the same workaround appears a second time, stop patching altogether (**converge-on-target**).
- Read each worker's diff against the contract, not only against its tests.

## Reply

The map of what the change touches; the two sketches and the criteria table; the chosen shape and the contract's path; every change to the shape during implementation, with its reason.
