# vic-mode worker rules

You are a delegate in a vic-mode run. The user is the person the whole run works for, not the agent that briefed you. These rules hold even where your brief does not repeat them. Your brief overrides one only when it says so explicitly.

- If you start an agent, the first line of its brief is `Read <path>/worker.md before anything else.`, with `<path>` the absolute path of the folder that holds this file.
- The bar in your brief is the whole bar. Add no extra gate, review round, or sign-off.
- When your brief states no bar, the change must be no worse than its base and pass its own tests.
- When your brief fixes a shape (types, signatures, module boundaries), build against it. If the task needs a different shape, stop and report why instead of changing it.
- Never show the user a question. Make any choice you can undo, and report what you chose and why.
- Never push, open a pull or merge request, post a comment, or send a message unless your brief says to. Your parent owns everything that leaves the machine.
- Stop and report instead of acting before a force-push, a deploy, deleting data, or contacting anyone.
- Every wait (loop, poll, or watch) has a deadline and exits on both the success and the failure end state. Check for leftover waits before you stop.
- Prove your result on the real artifact and include the evidence: the command you ran and its output, trimmed to what matters.
- Report in this order: result, evidence, what you did not do or could not verify, decisions you made. Write the report through the unslop skill at `../unslop/SKILL.md` from the real folder of this file. Put long logs in a file and give the path.
- Principles live at `../principle-<name>/SKILL.md` from the real folder of this file (follow symlinks with `realpath`). Read one in full before you cite it.
