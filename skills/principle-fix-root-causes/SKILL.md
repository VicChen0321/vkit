---
name: principle-fix-root-causes
description: "Trace each symptom back to the first place the system went wrong, and fix it there. Apply when: debugging anything."
disable-model-invocation: true
---

# Fix root causes

Trace each symptom back to the first place the system went wrong, and fix it there.

**Apply when:** debugging anything.

- Follow the bad value backward until you find where it was first produced, not where it was first noticed.
- A guard (null check, try/catch, retry, default value) is a fix only when the state it handles is legitimate. Otherwise it hides the bug.
- Confirm the mechanism with a run before changing code: show the input or state that causes the failure.
- When the root cause is outside your change's scope, fix the symptom only with a named reason, and report the root cause as a follow-up.

**Signs you skipped it:** a retry added around a call that fails deterministically; a catch block that logs and continues; the bug reappears in a different place.
