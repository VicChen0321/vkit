# Prototype

A throwaway experiment that settles a design decision cheaper than arguing about it.

This is the one playbook where the quality bar inverts. Speed beats polish: no tests, no abstractions, no production framework unless the question is about that framework. The rigor goes into choosing the right question and comparing fairly. Try variants the user did not ask for, and throw an approach away as soon as it loses.

1. Write the decision the prototype exists to make, and the observation that would settle it. Examples: "does approach A or B keep p99 under 50 ms at 1k rps", "which data shape makes this call site simplest", "which layout reads better at a glance". No decision means no prototype. Route the work to `feature`.
2. When the design space is open, look for prior art first (other modules in the repository, well-known libraries, references the user gave). When the direction is already set, skip this.
3. Build in a scratch directory or a separate worktree, never in production source. Use the lightest stack that shows the idea: a static page for a visual question, the smallest script for a behavioral or timing question.
4. When there is no precedent and more than one plausible design, build two or three competing variants, each as small as possible. With subagent support, give each variant to its own subagent in its own directory (**separate-before-serializing-shared-state**). For a visual question, put the variants behind one switcher (buttons or a key), each labeled, so they compare in one place.
5. Run every variant against the same check, and observe the thing being decided: the timing, the output, the rendered screen. When browser or screen control is available, capture a screenshot of each visual variant. Here the observation is the test. When the result is a number, apply **explain-the-number**.
6. Compare side by side. Pick one and say why. Product or preference choices that the experiment cannot settle go to the user with the evidence attached.
7. Delete the prototypes, or keep them outside the main branch. A prototype never ships as-is. Rebuild the chosen design through the `feature` or `refactoring` playbook.

**Reply:** the decision, each variant with its evidence (screenshots, output, timing), the tradeoffs, your recommendation, and the scratch path. Say plainly that the prototype is throwaway.
