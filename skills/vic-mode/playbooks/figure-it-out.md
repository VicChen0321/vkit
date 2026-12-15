# Figure it out

Work no other playbook fits: a large migration, a change spanning many parts, or a run the user reviews after stepping away. Design the playbook first; that design is the first deliverable, before any code. Small work no playbook fits does not need this. Write a few steps with the check each ends in, and follow them.

## 1. Frame

Do not start the run until you can state these three, grounded in the code rather than guessed:

- **Done**, as a predicate a run can falsify: "every caller of the old client is gone and the equivalence script reports 0 diffs on yesterday's traffic" (**prove-it-works**).
- **Scope**, counted: the units, the rough effort, and the blockers the grounding turned up. Count with a script where you can (**build-the-lever**).
- **Rigor**, chosen on purpose. A step that cannot be undone, or that touches persisted data, money, authentication, or many callers, gets more gates and artifacts. A cheap reversible step gets fewer. Rigor means gates and artifacts, not effort.

Show the user the framing and its tradeoffs before a run that will take hours. Keep working on reversible local steps while waiting (**never-block-on-the-human**).

## 2. Design the workflow

- Split the work into units that each land and check on their own, riskiest unknown first. Types, interfaces, storage, and verification come before features (**foundational-thinking**, **sequence-verifiable-units**).
- Build the verification before the work, and record its baseline from the state before any change, so every check reads "old value, new value".
- A design decision that is hard to reverse goes through the **architect** skill (`../../architect/SKILL.md`). Mechanical work whose shape is already concrete does not.
- Decide what fans out. Split only along seams that produce separate checkable results, each in its own worktree or branch (**separate-before-serializing-shared-state**), as vic-mode's Delegation section says.
- Write the phase list down, with the check each phase ends in. That list is what the user reviews.

Then copy the phases into the todo list and run them.

## 3. Run each unit as an experiment

State the hypothesis, make the smallest change, check it against the predicate on the real artifact, keep it if it advanced, revert it if it did not.

- Verify by inspecting the artifact, never a report about it. When something passes too easily, suspect the check before the system.
- Read every delegated result against its check. When a worker satisfied the check without doing the work, reset it and harden the brief. When the check itself is wrong, fix the check in its own commit instead of routing around it.
- Every verdict is VERIFIED, NOT VERIFIED, or INCONCLUSIVE. Inconclusive is not a pass, and a negative result is reported, not hidden.

## 4. Keep the trail

Keep a decision log per `<vic-mode>/decision-log.md`, a row as each unit lands, not all at the end. Work this size usually earns a committed trail so the reviewer can read it with the diff.

## 5. Verify the whole and hand back

Check the whole against the predicate from step 1, on the real product, not only on the harness. A correction you made more than once during the run becomes a check, a lint, or a script (**encode-lessons-in-structure**). Run `opening-a-change`.

**Reply:** the playbook you designed, the rigor level and why, the decision log path, what is verified against the predicate, and what remains open. End with the decision log's Attention section.
