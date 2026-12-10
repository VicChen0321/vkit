---
name: principle-prove-it-works
description: "Verify against the real artifact, not a proxy. Apply when: after completing any task, before saying it is done."
disable-model-invocation: true
---

# Prove it works

Verify against the real artifact, not a proxy.

**Apply when:** after completing any task, before saying it is done.

- Run the feature, call the endpoint, read the actual value from the actual store, inspect the actual diff.
- Proxies do not count: "it compiles", a self-report from a subagent, cached output, a test you did not run, a log line that only says the code was reached.
- When a check fails, suspect the way you observed it before suspecting the system.
- Prefer a script that reruns the check over a one-time look (**build-the-lever**).
- Show the evidence: the command and the relevant part of its output.

**Signs you skipped it:** "should work now"; "tests pass" for a change no test covers; a subagent's success claim repeated without reading its diff.
