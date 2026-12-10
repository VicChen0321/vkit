---
name: principle-make-operations-idempotent
description: "Running an operation twice, or after a partial run, must reach the same end state. Apply when: designing commands, jobs, message handlers, migrations, setup scripts, or any step that can be retried or can crash midway."
disable-model-invocation: true
---

# Make operations idempotent

Running an operation twice, or after a partial run, must reach the same end state.

**Apply when:** designing commands, jobs, message handlers, migrations, setup scripts, or any step that can be retried or can crash midway.

- Describe the desired end state and converge to it, instead of applying blind increments.
- Use idempotency keys or natural unique constraints for writes that may be retried.
- Check-then-act must be atomic, or tolerate a concurrent actor doing the same thing.
- Make cleanup safe to run when there is nothing to clean.

**Signs you skipped it:** a retry creates duplicates; a rerun fails because something "already exists"; recovery requires manual cleanup first.
