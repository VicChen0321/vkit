# Feature

New or changed behavior.

1. Write down who uses the behavior and what they observe when it works. That observation is the acceptance check.
2. Read the code it will touch, and remove what is dead or redundant first (**smallest-change**).
3. Name the data shape before any logic (**foundational-thinking**): the types, the states, and which states are illegal. Use **model-the-domain** and **type-system-discipline** to make illegal states unrepresentable.
4. When the feature crosses a module or public API boundary, write the caller's code first, then the signature, then the body. Before the body, sketch two different shapes (types, signatures, module boundaries) and pick the one where each piece of state has one owner, each task has one way to do it, and callers need to know the least. If the sketches do not settle it and there is no precedent, run the `prototype` playbook before committing to one, or the **arena** skill when the shape is contested and costly to change later.
5. Threat pass, when the feature crosses a trust boundary (**treat-input-as-hostile**). Write down, before building: each new or changed entry point; who can call it and how they are authenticated; which records each caller may read or change; the inputs that reach a query, command, path, or markup; and the secrets or personal data it touches. Each item becomes a test in step 8. Otherwise write `n/a: no trust boundary` and move on.
6. Plan the parallelism. Add these four items to the todo list. When one does not apply, keep it and write `n/a: <reason>` instead of dropping it.
   - **Blocking first steps**: what must land before anything can run in parallel, such as the shared types from step 3 or a migration.
   - **Independent workstreams**: parts that touch disjoint files, modules, or layers.
   - **Shared mutable state**: files, tables, or config that more than one workstream would write. Split the target first (**separate-before-serializing-shared-state**). Serialize only where a real invariant requires it.
   - **Smallest safe split**: the number of workers. One is often right. When it is one, say why.

   Code that is tightly coupled, such as one feature in one module, goes to one owner. Split only across parts that produce separate, checkable results. Then choose subagents or an agent team as vic-mode's Delegation section says, and give each worker its scope, the data shape from step 3, the threat pass from step 5, and its success check. Without subagent support, do the workstreams yourself in the planned order.
7. Build it in small units that each end in a passing check (**sequence-verifiable-units**). Put validation at the boundaries (**boundary-discipline**). Make retried operations converge (**make-operations-idempotent**).
8. Test what a user of the code can observe (**test-behavior-not-implementation**). Each threat pass item gets a test that tries the attack and shows it refused: another account's ID, an injection string, a missing or wrong role.
9. Prove it on the real artifact (**prove-it-works**): run the service, call the endpoint, run the CLI, and capture the output that shows the acceptance check passing. A check that ran on the wrong surface, or came back inconclusive, is not a pass. Say so.
10. Blast radius: find what this could break outside the diff. Listing callers is the easy part; look where a symbol search stops: serialized data (API responses, stored rows, queue messages, cache entries) that other code or other services read, config and feature flags, the library source at its pinned version, and when things run (startup, shutdown, retries). Then name the one fact the change is safe because of, such as "no reader depends on the old field order", and prove it by running real code, a script or a test that fails loudly if the fact is false. If you cannot prove it, write "unproven" next to it. The result fills the request's `## Blast radius` section.
11. If the change is risky by vic-mode's review panel rule, run **interrogate**.
12. Run `opening-a-change`.

**Reply:** what the user can now do, the data shape you chose and why, the fact the change is safe because of with its proof or "unproven", the threat pass when there was one, the parallelism plan as it ran, and the evidence that the acceptance check passes. Use a table when you compared design alternatives.
