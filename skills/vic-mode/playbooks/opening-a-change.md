# Opening a change

Every playbook that changes code ends here. It covers commits and the pull request (GitHub) or merge request (GitLab).

## Language

Write commit messages and the request text in the first language that applies:

1. What the user said in this session, or a rule in the instruction files the harness loaded (the repository's or the user's `AGENTS.md`, `CLAUDE.md`, or equivalent).
2. The language of the repository's recent commits (`git log -20 --format=%s`).
3. The language you reply to the user in.

Write both through the **unslop** skill (`../../unslop/SKILL.md`).

## Commits

- Work on a branch off the default branch, or in a worktree when other work is in progress. Keep unrelated changes out.
- Small commits in an order that proves itself: a failing test before its fix, a pure move before the edit that relies on it (**sequence-verifiable-units**).
- Title: `type(scope): subject`. Types: `feat`, `fix`, `refactor`, `perf`, `test`, `docs`, `build`, `ci`, `chore`. Name the real symbol or module when one carries the change. If the repository already uses another convention, follow it instead.
- Body only when the title cannot carry the why.
- Run the repository's own format, lint, and test commands before each commit. When the repository runs security scanners (static analysis, dependency audit, secret scan), run them too and treat new findings as failures.
- Before each commit, check the staged diff for secrets: keys, tokens, passwords, connection strings, private keys, and personal data in fixtures. Use a secret scanner when one is installed; otherwise search the diff (`git diff --cached`) for those patterns. A hit stops the commit. A secret that was ever pushed is burned. Tell the user to rotate it, since deleting it from history does not unpublish it.

## The request

Find the forge from the host of the `origin` remote (`git remote get-url origin`):

- `github.com`: GitHub, with `gh pr create`.
- Any other host: whichever CLI is logged in to it: `glab auth status --hostname <host>` for GitLab, `gh auth status --hostname <host>` for GitHub Enterprise.
- No remote, no CLI installed, or no CLI logged in to the host: stop after committing, report the branch, and name the CLI to install or log in with.

Before pushing, follow vic-mode's Autonomy section. By default, show the branch, the commit list, and the drafted title and body, and ask once.
- Open it ready for review, not as a draft, unless the user asked for a draft.
- Title: same format as a commit title. Body: under 40 lines, with these headings in order, dropping any that are empty:
  - `## Why`: the goal, in one or two sentences.
  - `## What changed`
  - `## Tradeoffs`: only rejected alternatives a reviewer would otherwise ask about.
  - `## Blast radius`: what else this could affect.
  - `## Security`: only when the change crosses a trust boundary. The entry points, who may call them, how input is validated and authorization checked, and the tests that try the attacks.
  - `## Verification`: the commands you ran and what they showed.
- Put long logs and tables in a comment or a file and link them.

**Reply:** the link, or the branch and the reason it was not opened. To follow the request to merge-ready, offer the `babysit` playbook.
