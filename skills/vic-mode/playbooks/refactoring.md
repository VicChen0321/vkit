# Refactoring

A change to structure that must keep behavior identical.

1. State the target shape in one or two sentences, and why it is better (fewer layers, one owner for a rule, a type that removes a class of bugs).
2. Pin current behavior before changing anything. Find the tests that cover it and run them. Where coverage is thin, add characterization tests that assert what users of the code observe today, bugs included (**test-behavior-not-implementation**).
3. Delete before you restructure: dead code, unused options, one-caller wrappers (**smallest-change**, **minimize-reader-load**).
4. When the change is mechanical and repeats across many sites, write a script or codemod and run it instead of editing by hand (**build-the-lever**). Commit the script output, and keep the script where a reviewer can rerun it.
5. Move straight to the target shape. Migrate every caller and delete the old path in the same change; do not leave a compatibility layer without a named reason (**converge-on-target**).
6. Run the pinned tests after each unit (**sequence-verifiable-units**). A behavior change discovered mid-way is a separate change: note it, do not fold it in.
7. Run `opening-a-change`. Separate pure moves from logic edits into different commits so each diff reads on its own.

**Reply:** the old and new shape, the evidence that behavior is unchanged, and any behavior change you found and left alone.
