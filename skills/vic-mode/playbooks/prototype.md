# Prototype

A throwaway experiment that settles a question cheaper than arguing about it.

1. Write the question and the observation that would answer it. Example: "does approach A or B keep p99 under 50 ms at 1k rps", "which data shape makes this call site simplest".
2. When there is no precedent and more than one plausible design, build two or three competing prototypes, each as small as possible. With subagent support, give each prototype to its own subagent in its own worktree or scratch directory, never a shared one (**separate-before-serializing-shared-state**).
3. Make each prototype runnable, and run them all against the same check.
4. Compare side by side on the observation from step 1. When the result is a number, apply **explain-the-number**.
5. Pick one and say why. Product or preference choices that the experiment cannot settle go to the user with the evidence attached.
6. Delete the prototypes, or keep them outside the main branch. A prototype never ships as-is: the chosen design is rebuilt through the `feature` or `refactoring` playbook.

**Reply:** the question, each option with its result, the choice and its reason.
