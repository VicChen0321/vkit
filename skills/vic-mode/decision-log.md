# Decision log

The decision log is the audit trail for long or unattended work. A reviewer who stepped away reads it, follows the evidence, and decides whether to trust the result. Playbooks that need a trail point here instead of inventing their own format.

## Format

One TSV file, one row per decision. Cells stay on one line. Evidence is a pointer, never prose.

| Column | Holds |
|---|---|
| `ts` | ISO 8601 timestamp. |
| `phase` | The phase or workstream. |
| `decision` | What was chosen or done, in one line. |
| `why` | The reason, in plain words. |
| `evidence` | A pointer that proves it: a commit, a request number, `file:line`, an artifact or screenshot path. |
| `result` | The outcome: `tests green`, `reverted`, `kept -12%`, `INCONCLUSIVE`, `open`. |

A playbook may add columns it needs, such as hillclimb's before, after, and delta, and keeps these six.

```
ts	phase	decision	why	evidence	result
2026-05-24T09:02:00Z	frame	counted the call sites first: 41 in 9 modules	know the size before a long run	scripts/count-callers.sh	3 modules need a decision first
2026-05-24T11:15:00Z	orders	moved orders to the new client	smallest module, proves the pattern	commit 7c21e0a	tests green, equivalence script 0 diffs
2026-05-24T12:30:00Z	billing	discarded a worker's change	its equivalence run compared a file to itself	worktree reset, run log at /tmp/eq-billing.txt	reverted, brief tightened
```

## Writing rows

- Write a row at each decision point, not each action: a fork taken, a unit finished with its check result, a pivot or revert with what triggered it, a blocker, a fixed gate. In a loop, one row per attempt.
- Write it the way you would tell a teammate what you did. Use concrete actions and plain words (**unslop**).
- Append only. A wrong call gets a new row that supersedes it; never edit or delete a row.
- Strip tabs and newlines from cells. Prefix a cell that starts with `=`, `+`, `-`, or `@` with a single quote, so a spreadsheet does not run it as a formula.
- When a session continues a log another session wrote, read the last rows first, then add a row with phase `start` that names this session.

## Where it lives

It lives outside the repository tree by default: the scratch directory, or a gitignored path such as `.audit/<task>.tsv`. Commit it only when the work is large enough that a reviewer needs the trail to trust the result, and then check it for secrets and personal data first.

## Before handing back

Check the log against what happened in this session:

- Every row maps to a real decision or action, and its evidence resolves and shows what the row claims.
- A fork, pivot, or abandoned approach that shaped the work but is missing is a gap. Add it.
- Fix a wrong row by adding one that supersedes it, never by editing.

Then, when the harness allows another model or the user allowed an agent team, have a reviewer that did not do the work read the log and the diff and flag: decisions with weak or missing evidence, verification claimed without proof, choices that look risky in hindsight, and anything the user would miss on a skim. End the reply with an **Attention** section: who reviewed, then each flag pointing at its rows, or "no flags".
