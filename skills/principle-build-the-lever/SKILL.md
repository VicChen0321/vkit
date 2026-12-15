---
name: principle-build-the-lever
description: "Build the tool that does the work or proves it, instead of doing it by hand. Apply when: any non-trivial work: repetitive edits, migrations, analyses, checks, verifications."
disable-model-invocation: true
---

# Build the lever

Build the tool that does the work or proves it, instead of doing it by hand.

**Apply when:** any non-trivial work: repetitive edits, migrations, analyses, checks, verifications.

- A codemod or script beats a hundred hand edits, because it is consistent and a reviewer can rerun it.
- A script that proves a result beats a one-time look, because it can run again after the next change.
- When an agent keeps doing the same thing by hand, write the script or skill it needed.
- Keep scripts deterministic. Save agents for judgment calls.

**Signs you skipped it:** the same edit made by hand in many files; "I checked and it looked fine" with no command to rerun; a verification nobody else can repeat.
