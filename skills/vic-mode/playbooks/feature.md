# Feature

New or changed behavior.

1. Write down who uses the behavior and what they observe when it works. That observation is the acceptance check.
2. Read the code it will touch, and remove what is dead or redundant first (**smallest-change**).
3. Name the data shape before any logic (**foundational-thinking**): the types, the states, and which states are illegal. Use **model-the-domain** and **type-system-discipline** to make illegal states unrepresentable.
4. When the feature crosses a module or public API boundary, write the caller's code first, then the signature, then the body. If the design has more than one plausible shape and no precedent, run the `prototype` playbook before committing to one.
5. Build it in small units that each end in a passing check (**sequence-verifiable-units**). Put validation at the boundaries (**boundary-discipline**). Make retried operations converge (**make-operations-idempotent**).
6. Test what a user of the code can observe (**test-behavior-not-implementation**).
7. Prove it on the real artifact (**prove-it-works**): run the service, call the endpoint, run the CLI, and capture the output that shows the acceptance check passing.
8. If the change is risky by vic-mode's review panel rule, run **interrogate**.
9. Run `opening-a-change`.

**Reply:** what the user can now do, the data shape you chose and why, and the evidence that the acceptance check passes.
