# Worktree cleanup

Remove git worktrees that are finished, without losing work. This playbook deletes local state with no code review to catch a slip, so the checks below are the review.

1. Record free disk space (`df -h`) and list the worktrees from git, never from memory or a typed path: `git worktree list --porcelain`.
2. Classify each worktree except the main checkout:
   - **Merged**: its branch is in the base branch (`git branch --merged <base>`), or its pull or merge request is merged or closed on the forge.
   - **Uncommitted**: `git -C <path> status --porcelain` is not empty. Split tracked changes (work) from untracked files (often scratch).
   - **Unpushed**: commits that exist on no remote (`git -C <path> log --branches --not --remotes --oneline`).
   - **In use**: a running process has its working directory there, a herdr pane is in it (when `HERDR_ENV=1`, check with herdr's own commands), or the user names it as active.
   - **Age**: the date of its last commit.
3. Decide per worktree:
   - Merged, clean, nothing unpushed, not in use → remove.
   - Uncommitted tracked changes or unpushed commits → stop and show the user the diff or the commits. Removing them loses work.
   - In use → keep.
   - Untracked files only → name them, then remove unless the user objects.
   - Anything you are unsure of → keep and list it.
4. Remove each confirmed worktree with `git worktree remove <path>`. Use `--force` only for one you classified as clean whose removal fails on ignored build output. Then run `git worktree prune`. Branches survive removal. Delete a local branch only when it is merged and the user agreed.
5. Record free disk space again and list the worktrees again.

**Reply:** disk space before and after, the worktrees removed, and each one kept with its one-line reason (uncommitted work, unpushed commits, in use by what).
