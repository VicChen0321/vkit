---
name: tdd
description: Test-driven development as a method, not a task type. Each behavior gets a failing test written from the caller's side, the least code that passes it, then a cleanup under green tests. Use for /tdd, "do this with TDD", "test-first", or when vic-mode's rule routes a TDD request here.
disable-model-invocation: true
---

# TDD

TDD is a way to write code, not a kind of task. It runs inside whichever task you are doing, usually a feature, sometimes the fix step of a bug fix. The test is the first caller of the code, so writing it first is where the interface gets designed. A bug fix's regression test is different. It is evidence that a defect existed and is gone, and the `bug-fix` playbook owns it.

When this skill runs inside vic-mode, the playbook still owns the task. TDD replaces only how the code is built and tested, which in `feature` means the build and test steps. The data shape, the threat pass, and the parallelism plan still come first, and each threat pass item becomes a line on the test list.

## 1. Write the test list

From the acceptance check, list the behaviors the code must have, one line each, observable from outside: "an empty cart totals zero", "a coupon past its expiry date is refused". Order them from the simplest to the one that forces the general design. Put the list in the harness's todo list, or in your reply when there is none. Add a line whenever a new behavior occurs to you mid-cycle; do not chase it now.

## 2. Run the cycle once per behavior

1. **Red.** Pick the next behavior. Write one test through the public interface, using the code the way a caller would (**test-behavior-not-implementation**). If the interface reads badly in the test, change the interface now; this is the cheapest moment. When the **architect** skill already froze the shape as a contract, the change goes through whoever owns the contract. Change it yourself if you own it; otherwise stop and report.
2. **See it fail for the right reason.** Run it. The failure must name the missing behavior: a wrong value, a missing result, a refused call. A typo, a missing import, or a broken environment is not red; fix it and run again. In a compiled language, a missing symbol is an acceptable first red only when the next run, with a stub in place, fails on the assertion.
3. **Green.** Write the least code that passes this test and keeps the others passing. A hard-coded answer is fine; the next test on the list will force the general version (**smallest-change**).
4. **Refactor.** With every test green, remove duplication and name things well (**minimize-reader-load**). Rerun the tests after each step. Never refactor while a test is red.
5. **Close the unit.** The cycle ends green, and it is one unit of work (**sequence-verifiable-units**). Commit it when the task's playbook commits by unit. The test and the code that passes it go in the same commit.

## 3. Stop

Stop when the list is empty and the acceptance check passes on the real artifact (**prove-it-works**). Tests alone are not that proof. Then go back to the playbook's remaining steps.

## Where TDD does not fit

Say so in one line and leave that part to the playbook's own verification:

- A prototype. Its observation is the test, and it is thrown away.
- Visual layout, or anything judged by looking.
- Code reachable only through slow or shared infrastructure, where a test run takes minutes. Test the logic behind a seam with TDD and prove the wiring on the real artifact.
- Exploring an unknown API or library. Spike it first, throw the spike away, then TDD the real code.

## Reply

The test list as it ended, with any behavior you added or dropped and why; for each behavior, the failure seen at red; the parts you left outside TDD and what verified them instead.
