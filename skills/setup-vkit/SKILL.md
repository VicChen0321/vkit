---
name: setup-vkit
description: Installs vkit's skills into each agent harness and verifies the result. Use for /setup-vkit, first-time setup after cloning vkit, or after pulling new skills.
disable-model-invocation: true
---

# Set up vkit

First-time setup works before vkit is installed. The user asks an agent to read this file and follow it. Later runs come from `/setup-vkit` and only add what is new.

Find the vkit repository first. Resolve this file's folder through any symlink (`realpath`), then go up two levels to the folder that holds `skills/` and `scripts/`. Call it `<vkit>`.

vkit writes no settings file. Preferences such as autonomy and commit language come from the user's own instruction files and what they say in a session, so this skill never asks for them.

## 1. Check tools

Run `command -v` for each tool and report a table of found and missing.

- Required: `bash`, `git`, `rg`, `fd`.
- To open pull or merge requests: `gh` for GitHub, `glab` for GitLab, self-managed hosts included. Check login per host the user's repositories use (the hosts in their `origin` remotes): `gh auth status --hostname <host>`, `glab auth status --hostname <host>`. A failure for a host the user does not use, such as `gitlab.com` by default, is not a problem; say so.
- Optional, for an agent team: `herdr`, and the agent CLIs the user wants on the team (for example `claude`, `codex`, `agy`). Remind the user that a team runs only where their instructions allow it, with a line such as `vkit agent team: claude, codex, agy` in that machine's user-level `AGENTS.md`. Do not write that line for them.

Do not install anything or log in for the user. Name each missing tool, what it is for, and the install or login command for the user's platform, and let the user run it. Continue with the steps that do not need the missing tools.

## 2. Link the skills

Skip this step when vkit is installed as a plugin. A plugin install shows in `<vkit>`'s path, which contains `/plugins/cache/` (Claude Code, Codex) or `/.gemini/config/plugins/` (Antigravity). A plugin cache can hold `scripts/` and even `.git`, so judge by the path, not by those. Linking a clone as well would list every skill twice. Say which install you found.

Otherwise, run `<vkit>/scripts/install.sh install`. It links each skill into `${VKIT_SKILLS_DIR:-~/.agents/skills}` and mirrors it into the harness folders in `VKIT_MIRROR_DIRS` that exist (default `~/.claude/skills` and `~/.gemini/config/skills`).

If a line says `skip`, a file or another link already holds that name. Show it to the user and ask what to do. Never delete or move it yourself.

If the user's harnesses read skills from other folders, rerun with `VKIT_MIRROR_DIRS` set to them.

## 3. Verify

- Clone install: list the vkit skills linked in each harness folder, confirm each link resolves to a folder with a `SKILL.md`, then run `<vkit>/scripts/check.sh` and show the result.
- Plugin install: list the plugin's skills with the harness (for example `claude plugin details vkit@vkit`), and confirm no harness skills folder also links vkit skills. Skip `check.sh`, because it checks a git clone, and a plugin cache is not one.

## Reply

What was linked and where, the verification output, and any missing tools with their install or login commands. Tell the user to start a new session in each harness so it picks up the skills, then try `/vic-mode` (Claude Code, Antigravity) or `$vic-mode` (Codex).
