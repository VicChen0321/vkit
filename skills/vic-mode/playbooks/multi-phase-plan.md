# Multi-phase plan

The user wants a plan, not code: a change that will land as several pull or merge requests, written as a checklist someone else can run box by box and the user can audit from the evidence. Do not implement.

1. When the change is one or two files with an obvious approach, a plan is overhead. Say so and stop.
2. Settle open questions before writing. A question a run can settle goes through `prototype`, and the shape of new structure goes through the **architect** skill (`../../architect/SKILL.md`). Ask the user only about product or preference calls no run can settle.
3. Write the plan to a file. Open with what changes and why, the requests in landing order, and the dependency graph: which requests are independent and branch from the main branch, which wait for which, and which files each may touch. Requests that would write the same files are either merged or ordered (**separate-before-serializing-shared-state**).
4. Then one section per request. One request is one change with its own evidence (**sequence-verifiable-units**). Each section has checkboxes for what it depends on, the files it edits, the one change it makes, what you can observe when it works, and its verification.
5. Make verification concrete. Tests alone do not verify a request. Each one gets:
   - **Unit**: the tests that pin the change.
   - **Live**: a concrete scenario on the real surface with a pass predicate (**prove-it-works**).
   - **Perf**, when it touches a hot path: the metric, how it is measured, the baseline measured on the main branch first, and the number that fails (**benchmark-checklist**).
   - **Security**, when it crosses a trust boundary: the threat pass items and their attack tests (**treat-input-as-hostile**).
   Mark the requests that need the user's review before merge: anything that changes what users see or do, or that vic-mode's review panel rule would flag.
6. Hand back the plan path and stop. Building starts only when the user says go, and then each request runs through the playbook that fits it.

**Reply:** the plan path, the requests with their dependencies, the ones gated on review, and what stays unproven.
