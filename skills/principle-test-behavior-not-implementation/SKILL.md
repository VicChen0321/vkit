---
name: principle-test-behavior-not-implementation
description: "Assert what the code's users can observe. Apply when: writing, changing, or deciding whether to keep a test."
disable-model-invocation: true
---

# Test behavior, not implementation

Assert what the code's users can observe.

**Apply when:** writing, changing, or deciding whether to keep a test.

- A good test fails when observable behavior breaks, and keeps passing when only the internals change.
- Test through the public interface: inputs in, outputs and observable side effects out.
- Mock only at real boundaries (network, clock, external services), not internal collaborators.
- Do not assert on private methods, call counts of internal helpers, or the order of internal steps unless that order is the behavior.
- Delete a test that only restates the implementation.

**Signs you skipped it:** a refactor that changes no behavior breaks many tests; a test full of mocks of your own classes; a test that passes with the feature deleted.
