# Session pickup

Continue work that another session started. The previous trail is input to build on, not a claim to redo from scratch.

1. Find the trail, in this order:
   1. A resume note at `$(git rev-parse --git-common-dir)/vkit/resume/<branch>.md` (see `pause-safely`), or a note the user points at.
   2. The branch itself: `git log <base>..HEAD`, `git diff <base>...HEAD`, and any `wip:` commit.
   3. An open pull or merge request on the branch, with its description and threads.
   4. A herdr pane the user names, read through herdr's own commands (see `herdr --help`).
   5. A transcript the user points at. Read only what the user points at; never search other projects' transcripts or chat folders, which hold unrelated private work.

   Delegate reading of a long transcript or pane log, and keep the reduced timeline: goal, decisions, what was done, where it stopped (**guard-the-context-window**).
2. Rebuild the state: branch and worktree, what landed, what is uncommitted, open todos, decisions made and why, and anything still running.
3. Name the resume point by comparing the plan with what landed. Do not redo finished steps or rerun the old reproduction to reassure yourself. The trail is the record.
4. Decide what kind of pickup this is: continue the work, finish a recommendation that was nearly done, confirm or overturn an earlier conclusion, or explain why a previous run failed. Route the rest to the matching playbook, which owns the work from here.
5. Before declaring the whole task done, verify the inherited claims against the original goal on the real artifact (**prove-it-works**). A previous session's "done" is a claim, not evidence.
6. Once the work resumes, delete the resume note, so a later pickup does not read a stale one.

**Reply:** where the previous session stopped, what you inherited and what you redid (ideally nothing), the resume point, the playbook you routed to, and the outcome.
