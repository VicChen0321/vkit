# Refactoring

A change to structure that must keep behavior identical. A refactoring that reveals a bug or a missing feature splits it out. Ship the structural change first, then route the rest to `bug-fix` or `feature`.

1. State the target shape in one or two sentences, and why it is better (fewer layers, one owner for a rule, a type that removes a class of bugs). The new shape must remove branches or illegal states, not add indirection (**model-the-domain**). When the code is plain and local, leave it alone. When the target shape is not obvious, run the **architect** skill (`../../architect/SKILL.md`) to choose it; its trace of what the code touches also feeds the blast radius step.
2. Pin current behavior before changing anything. Find the tests that cover it and run them. Where coverage is thin, add characterization tests that assert what users of the code observe today, bugs included (**test-behavior-not-implementation**). A passing type check or lint is not a pin.
3. Delete before you restructure: dead code, unused options, one-caller wrappers (**smallest-change**, **minimize-reader-load**).
4. When the change is mechanical and repeats across many sites, write a script or codemod and run it instead of editing by hand (**build-the-lever**). Commit the script output, and keep the script where a reviewer can rerun it.
5. Move straight to the target shape. Migrate every caller and delete the old path in the same change; do not leave a compatibility layer without a named reason (**converge-on-target**).
6. After every rename or move, search for the old name across the whole repository, including strings, config, documentation, and reflection or serialization keys. Compilers miss those.
7. Run the pinned tests after each unit (**sequence-verifiable-units**). A behavior change discovered mid-way is a separate change. Note it, and do not fold it in.
8. Prove behavior is unchanged on the real artifact, not only that it compiles (**prove-it-works**). For a larger reshape, run an equivalence check: a script that compares old and new outputs on the same inputs, or a recorded baseline replayed against the new code.
9. Blast radius: the pinned tests only cover what they call. Look for what they miss: other services or jobs that read the same serialized data, rows or cache entries already stored in the old shape, names looked up by reflection or config, and changes in when things run (startup order, lazy versus eager, retries). Name the one fact the change is safe because of and prove it by running real code, or write "unproven" next to it. The result fills the request's `## Blast radius` section.
10. Check that the change earned its place. Read the result as a newcomer would. If it does not lower reader load somewhere (fewer concepts, fewer hops, fewer special cases), revert it and say so.
11. Run `opening-a-change`. Order the commits: deletions first, then the reshape, then follow-up cleanup. Keep pure moves and logic edits in different commits so each diff reads on its own.

**Reply:** the old and new shape, the pin you held it against, the equivalence evidence, the fact the change is safe because of with its proof or "unproven", where reader load dropped, what you reverted, and any behavior change you found and left alone.
