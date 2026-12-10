# Bug fix

A defect. Every line you ship traces to evidence from a real run. A change that "might help" is a hypothesis, and hypotheses do not ship.

1. Reproduce it yourself, on the surface where it was reported (API call, UI, job, CLI). When log search or metrics are available, use them to find the failing case. If it does not reproduce, tighten the conditions, synthesize the input, or add instrumentation until it does. Ask the user only after that, with the specific reason you cannot reach it.
2. Find the cause by elimination (**fix-root-causes**). List candidate hypotheses. Each round, run the check that rules out the most of them. Add logging or a debugger when state is unclear. Read the history of the affected lines (`git log -L`) for a recent regression.
3. If two fixes based on the same assumption fail, stop and test the assumption itself (**attack-the-premise**).
4. Confirm the mechanism with evidence before writing the fix: show the exact state or input that produces the bug.
5. Write a failing test that captures the bug when a test can reach it cheaply. Then the smallest fix that the evidence justifies (**smallest-change**).
6. Verify on the original surface. The original reproduction now passes. A passing unit test alone is not proof the bug is gone.
7. Revert any instrumentation and any change that the evidence did not support.
8. Order commits: the failing test first, the fix on top (**sequence-verifiable-units**). Run `opening-a-change`.

**Reply:** what was broken, the root cause, the fix, and the reproduction output before and after.
