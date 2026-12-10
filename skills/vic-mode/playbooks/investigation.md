# Investigation

A read-only question: how does X work, why is Y built this way, is Z true, or which of A and B should we pick. No code changes.

1. Write the question as one sentence, and pick the reply shape it needs (see **Reply**).
2. Find the entry points. Search by name, then follow calls. For a wide search, delegate it (**guard-the-context-window**) and ask for file paths with line numbers, not file dumps.
3. For "how": trace one real path end to end, from the entry point to the final effect. Name each hop as `path:line`.
4. For "why": read the history before guessing. `git log -L` or `git log -S` on the relevant lines, the commit messages, and the pull or merge request that introduced them. When a knowledge base or issue tracker is available, search it too. Quote what the authors wrote. Mark your own inference as inferred.
5. For "is it true": run something that would show it is false. A test, a query, a log search when log search is available, or a small script. Reading code is evidence for "it should"; running it is evidence for "it does".
6. For "which should we pick": list the options, including doing nothing, and compare them on the criteria that decide the question. Check claims about each option the same way as step 5.
7. Stop when the answer is complete. Do not fix what you found unless asked; list it as a follow-up. If the user then wants a change, route to `bug-fix` or `feature`.

**Reply:** one of three shapes.

- **Explaining a system** ("how does X work"): these sections, in order, each kept short.
  - **Overview**: the answer in two or three sentences.
  - **Key concepts**: the terms and types a reader needs, one line each.
  - **How it works**: the traced path as `path:line` hops or a small diagram.
  - **Where things live**: the files and modules that own each part.
  - **Gotchas**: what surprises people, and what the record does not answer.
- **A decision** ("A or B"): the recommendation first, then a table with one row per option and one column per criterion, then what would change the recommendation.
- **A narrow question** ("why is Y", "is Z true"): the answer first, then the evidence (the quote, the command and its output), then what remains unknown.

If the premise of the question is wrong, say so first (**attack-the-premise**).
