# Feature

New or changed behavior.

1. Write down who uses the behavior and what they observe when it works. That observation is the acceptance check.
2. Read the code it will touch, and remove what is dead or redundant first (**smallest-change**).
3. Name the data shape before any logic (**foundational-thinking**): the types, the states, and which states are illegal. Use **model-the-domain** and **type-system-discipline** to make illegal states unrepresentable.
4. When the feature crosses a module or public API boundary, write the caller's code first, then the signature, then the body. If the design has more than one plausible shape and no precedent, run the `prototype` playbook before committing to one.
5. Plan the parallelism. Add these four items to the todo list. When one does not apply, keep it and write `n/a: <reason>` instead of dropping it.
   - **Blocking first steps**: what must land before anything can run in parallel, such as the shared types from step 3 or a migration.
   - **Independent workstreams**: parts that touch disjoint files, modules, or layers.
   - **Shared mutable state**: files, tables, or config that more than one workstream would write. Split the target first (**separate-before-serializing-shared-state**). Serialize only where a real invariant requires it.
   - **Smallest safe split**: the number of workers. One is often right. When it is one, say why.

   Code that is tightly coupled, such as one feature in one module, goes to one owner. Split only across parts that produce separate, checkable results. Then choose subagents or an agent team as vic-mode's Delegation section says, and give each worker its scope, the data shape from step 3, and its success check. Without subagent support, do the workstreams yourself in the planned order.
6. Build it in small units that each end in a passing check (**sequence-verifiable-units**). Put validation at the boundaries (**boundary-discipline**). Make retried operations converge (**make-operations-idempotent**).
7. Test what a user of the code can observe (**test-behavior-not-implementation**).
8. Prove it on the real artifact (**prove-it-works**): run the service, call the endpoint, run the CLI, and capture the output that shows the acceptance check passing. A check that ran on the wrong surface, or came back inconclusive, is not a pass. Say so.
9. If the change is risky by vic-mode's review panel rule, run **interrogate**.
10. Run `opening-a-change`.

**Reply:** what the user can now do, the data shape you chose and why, the parallelism plan as it ran, and the evidence that the acceptance check passes. Use a table when you compared design alternatives.
