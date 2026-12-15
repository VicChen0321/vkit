# Pause safely

Stop cleanly and leave a checkpoint that another session can resume from cold. Use it only on an explicit request to pause, hand off, or stop for now. "Keep going" and "don't stop" are not requests to pause.

1. Stop at a safe boundary. Finish the current small step or back it out. Start nothing new. Stop any subagents or team members you started, or record where they are if they must keep running.
2. Take no outbound action to pause: no push, no new pull or merge request, no comments. If one is already open, leave it as it is.
3. Make the work durable. Commit uncommitted edits on the current branch as one commit titled `wip: <what was in progress>`. If the tree does not build or tests fail, say so in one line of the body. This commit is temporary. On resume, fold it into proper commits before `opening-a-change`.
4. Write the resume note to `$(git rev-parse --git-common-dir)/vkit/resume/<branch>.md`, with `/` in the branch name replaced by `-`, creating the folder if needed. It lives inside the repository's git folder, so it is never committed, and `session-pickup` looks there first. Include:
   - **Goal**: the task in one or two sentences, and the playbook in use.
   - **Done and verified**: each finished step with the command or evidence that proved it.
   - **In progress**: what the `wip` commit holds and its state.
   - **Next steps**: in order, starting with the exact first action.
   - **Decisions**: what was chosen and why, so the next session does not reopen it.
   - **Key files and gotchas**: paths, and what surprised you.
   - **Running things**: worktrees, herdr panes, background processes, and open requests, with how to find each.

   Point at existing records (the request, an issue, a design note) instead of copying them.

**Reply:** where the work stopped, the `wip` commit and whether the tree is clean, the resume note's path, and the first action on resume. This is a pause, not a final report.
