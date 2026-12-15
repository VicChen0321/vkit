# Bug fix

A defect. Every line you ship traces to evidence from a real run. A change that "might help" is a hypothesis, and hypotheses do not ship.

1. Reproduce it yourself, on the surface where it was reported (API call, UI, job, CLI). When log search or metrics are available, use them to find the failing case. If it does not reproduce, tighten the conditions, synthesize the input, or add instrumentation until it does. Ask the user only after that, with the specific reason you cannot reach it.
2. Find the cause by elimination (**fix-root-causes**). List candidate hypotheses. Each round, run the check that rules out the most of them. Add logging or a debugger when state is unclear. Read the history of the affected lines (`git log -L`) for a recent regression.
3. If two fixes based on the same assumption fail, stop and test the assumption itself (**attack-the-premise**).
4. Confirm the mechanism with evidence before writing the fix: show the exact state or input that produces the bug.
5. Write a regression test that captures the bug when a test can reach it cheaply, at the narrowest level the existing suite already uses for that code path (**test-behavior-not-implementation**).
   - Run it before the fix and read the failure. It must fail because of this bug, not from a typo, a missing import, or the environment. If it passes or fails for another reason, fix the test or the reproduction first.
   - When the only test you could write mocks most of its subject, depends on timing, or needs heavy infrastructure for a small fix, write none. Use the closest executable check instead (a script, the reproduction command, a log assertion) and say why. No test beats a bad test.
   - Never edit an existing test or loosen an assertion to make it agree with the broken code. Change an assertion only when the expected behavior itself changed, and say so.

   Then the smallest fix that the evidence justifies (**smallest-change**), and rerun the test to see it pass.
6. Verify on the original surface. The original reproduction now passes. A passing unit test alone is not proof the bug is gone.
7. Revert any instrumentation and any change that the evidence did not support.
8. A security defect (injection, broken authorization, a leaked secret or personal data) also gets: a test that performs the attack and is refused after the fix; a search for the same pattern elsewhere in the repository (`rg` the vulnerable call or the missing check), with each other occurrence fixed or listed in the reply; and **interrogate** with the security seat. Never describe the exploit in a public commit message or request before the fix is released; say "fix(<scope>): validate <input>" and keep details for the private channel the project uses. Push the attack test and the fix together.
9. Order commits: the failing test first, the fix on top (**sequence-verifiable-units**). Run `opening-a-change`.

**Reply:** what was broken, the root cause, the fix, and the reproduction output before and after. Name the regression test with its failure before the fix, or say why there is none and which check stands in for it. For a security defect, add the other occurrences found and their state.
