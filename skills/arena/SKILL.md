---
name: arena
description: Bakeoff. Gives the same task to several candidates (agent team members when the user allowed a team, otherwise same-harness subagents), scores them against a rubric fixed in advance, picks a base, and grafts the best parts of the others into it. Use for /arena, "arena this", "have several models try it", or when vic-mode routes a contested design here.
disable-model-invocation: true
---

# Arena

One attempt at a hard artifact locks in the first shape that came to mind. Several independent attempts show the shapes you did not think of, and their agreement or disagreement tells you how settled the design really is.

Use it for something you will keep and that is costly to get wrong: an API or schema, a data model, a design document, a tricky algorithm, a prompt. It is not `prototype`, which settles a question and throws the code away, and not **interrogate**, which tries to break one existing change. An arena costs about N times one attempt; do not run one for work a single attempt and a review would cover.

## 1. Frame

Every candidate gets the same brief, so the brief is the contract.

- Write the brief to `<scratch>/brief.md`, in a scratch directory outside the repository: the artifact each candidate produces, its constraints, the repository path and base commit, and file paths to read for grounding. Ask each candidate for the artifact plus a short rationale naming the alternatives it considered and why it rejected them. If vic-mode is in use, the brief's first line is `Read <vic-mode>/worker.md before anything else.`
- Write the rubric to `<scratch>/rubric.md` before anything runs: three to six criteria you can grade on this task, such as "each piece of state has one owner", "a caller needs one call for the common case", "a schema change needs no backfill". Candidates do not see it; it is for judging. Fixing it now keeps you from grading toward the candidate you happen to like.
- Give each candidate its own output location: a git worktree for code, a directory under `<scratch>` otherwise (**separate-before-serializing-shared-state**).

Never pass credentials or secrets in a brief.

## 2. Seat the candidates

Aim for three. Under vic-mode's lean usage, or when the user asks for fewer, seat two, and skip the separate judge in step 4.

- **Agent team allowed** (the gate in `../agent-team/SKILL.md`, step 0): run candidates as team members through the **agent-team** skill, spread across the allowed vendors; different vendors produce more different shapes. When only your own vendor is allowed, vary the model across seats if the CLI accepts a model option, never choosing a costlier one than yours unless the user asks. Fill remaining seats with subagents.
- **Otherwise**: seat same-harness subagents only. Never start another vendor's CLI because it happens to be installed. If the harness lets a subagent use a different model, vary it across seats.
- **No subagent support**: build two candidates yourself, one after the other, each in its own directory, and write the second without reopening the first. Say that the candidates were not independent.

Start them all at once when the harness allows it. A candidate that produces nothing drops out; go on with the rest and note it. Tell the user which seats ran, on which vendors or models.

## 3. Read every candidate

Read each candidate in full, artifact and rationale, before you score any. Label them A, B, C, so the scoring is about the work, not about which model wrote it.

## 4. Judge

Seat one judge that wrote none of the candidates, on a vendor other than yours when the team allows it, otherwise a subagent. Give it the labeled candidates and the rubric, and ask for a score per criterion per candidate and a recommended base. While it runs, score them yourself the same way, criterion by criterion.

If you and the judge pick the same base, that confirms it. If you differ, one of you misread a candidate or the rubric is ambiguous: reread both rationales and the disputed criterion before deciding, and say how you resolved it.

## 5. Pick a base and graft

- Pick the base a future maintainer can extend most easily without breaking its invariants. Between two that feel tied, take the smaller interface or the cleaner boundary (**smallest-change**).
- Walk each other candidate once more for what is worth taking: usually one or two things each, not most of it. Rewrite each graft into the base by hand so the result stays one coherent design (**converge-on-target**). Do not paste.
- Candidates that converged on one shape are strong agreement: take that shape, and no graft is needed. Candidates that diverged wildly mean the brief was underspecified: fix the brief and run again rather than averaging them.

## 6. Verify

Verify the result like any other output (**prove-it-works**). If verification finds a problem, either the brief missed it (fix the brief, run again) or a candidate handled it and you missed the graft (go back to step 5). When the artifact is code that is risky by vic-mode's review panel rule, run **interrogate** on it next; the arena does not replace review.

## Reply

The base and why, citing rubric scores; the judge's verdict, or that it was skipped; each graft with the candidate it came from; what was rejected and why; any convergence or dropouts; the seats, on which vendors or models; and the verification result. Keep the scratch path so the user can read the candidates.
