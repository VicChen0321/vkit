# Investigation

A read-only question: how does X work, why is Y built this way, is Z true. No code changes.

1. Write the question as one sentence, and what a complete answer must contain (a flow, a reason, a yes or no with proof).
2. Find the entry points. Search by name, then follow calls. For a wide search, delegate it (**guard-the-context-window**) and ask for file paths with line numbers, not file dumps.
3. For "how": trace one real path end to end, from the entry point to the final effect. Name each hop as `path:line`.
4. For "why": read the history before guessing. `git log -L` or `git log -S` on the relevant lines, the commit messages, and the pull or merge request that introduced them. When a knowledge base or issue tracker is available, search it too. Quote what the authors wrote. Mark your own inference as inferred.
5. For "is it true": run something that would show it is false. A test, a query, a log search when log search is available, or a small script. Reading code is evidence for "it should"; running it is evidence for "it does".
6. Stop when the answer is complete. Do not fix what you found unless asked; list it as a follow-up.

**Reply:** the answer first in two or three sentences, then the path as `path:line` hops or a small diagram, then what the record does not answer.
