---
name: principle-guard-the-context-window
description: "Route bulk to subagents and keep summaries in the main thread. Apply when: large outputs, long files, wide searches, repeated reads, fan-out work."
disable-model-invocation: true
---

# Guard the context window

Route bulk to subagents and keep summaries in the main thread.

**Apply when:** large outputs, long files, wide searches, repeated reads, fan-out work.

- Delegate wide searches and long reads. Ask for conclusions with `path:line` pointers, not dumps.
- Read only the part of a file you need.
- Trim command output to what matters before it enters the conversation; write long logs to a file.
- Do not re-read what you already know.

**Signs you skipped it:** whole log files pasted into the conversation; the same file read three times; the session runs out of room before the task is done.
