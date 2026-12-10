---
name: principle-attack-the-premise
description: "When fixes keep failing, the shared assumption is the suspect. Apply when: two or more fixes that rest on the same assumption have failed the same check."
disable-model-invocation: true
---

# Attack the premise

When fixes keep failing, the shared assumption is the suspect.

**Apply when:** two or more fixes that rest on the same assumption have failed the same check.

- Write the assumption down in one sentence. ("The request reaches this handler." "The cache is cold here." "This config is loaded.")
- Test that sentence directly with a run, a log line, or a debugger, before writing another fix.
- If it is false, discard every fix built on it.

**Signs you skipped it:** a third variation of the same fix; "maybe it needs a retry too"; a fix that works locally but not where the bug was reported.
