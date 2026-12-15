# Hillclimb

Sustained improvement of one measurable thing over many attempts: build time, bundle size, a flaky-test rate, memory at steady state, an eval score. A single slow path with a target that one fix can meet is `perf-issue`. This is the loop for when it takes many.

The discipline: one change, one measurement, keep or revert. Never stack untested changes, and never count a win you did not measure (**prove-it-works**).

1. Pick the case before the metric. Find a workload that reproduces what the user complains about, with realistic size, history, and concurrency. If nothing reproduces it, fix the reproduction first, because a loop on the wrong case improves a number the user does not care about. Then fix one metric, which direction is better, and a stop rule that pairs a target with a minimum number of attempts, so one lucky early win cannot end the run: "at least 30% below baseline, and at least 8 attempts". Use the user's numbers when given; otherwise agree on them.
2. Build the measurement as one repeatable command, prove it can tell cases apart, then freeze it (**build-the-lever**). Run it on the target case and on an easier case and confirm they separate. Make it print how much work it did and how many errors it hit, so a fast run that did nothing cannot pass. For a time, throughput, or resource metric, vet the harness with the **benchmark-checklist** skill (`../../benchmark-checklist/SKILL.md`) before freezing it. Sample enough runs to clear the noise and report the median with the spread. Record the baseline, plus a green run of the regression gate (the tests that must keep passing), before any change. From here on, nobody edits the harness; a harness change restarts the baseline.
3. Keep a decision log per `<vic-mode>/decision-log.md`, one row per attempt, with columns added for the hypothesis, before, after, delta, and gate result; `result` holds kept or reverted. Read it before each attempt, so no idea runs twice.
4. Ground each hypothesis in a named mechanism ("the test suite rebuilds the schema per file; share it across files"), never "try caching something". For a time or cost metric, rank hypotheses by the cheapest-first list in `perf-issue.md` step 4; borrow only its order, not its rule to stop at the first fix that meets the target.
5. Loop, one hypothesis per attempt:
   - Make the change, or hand it to a subagent with a tight scope and review its diff (**guard-the-context-window**). When several independent hypotheses are open, give each to its own subagent in its own worktree (**separate-before-serializing-shared-state**) and measure them one at a time on the same machine.
   - Measure with the frozen command and run the regression gate.
   - Keep it only when the metric moves past the noise and the gate stays green. Otherwise revert it completely. "Might help" is not kept.
   - One commit per kept change, staging only the files it touched. Log the row either way (**sequence-verifiable-units**).
6. Push past the first plateau. After several rejects in a row, switch category, combine near misses, or reread the source before you call the hill climbed. Correctness and simplicity outrank the number. Revert a win that changes behavior, and keep a simplification that holds the number (**smallest-change**).
7. Stop when the stop rule is met, or when every idea left costs more than it could gain. Never loosen the stop rule to reach it. If the run is unattended, every wait follows vic-mode's rule: a deadline, and an exit on both success and failure.
8. Run `opening-a-change`, with the kept commits in the order they landed. The request's Verification section carries the measurement command, the baseline, and the final number.

**Reply:** the metric and the stop rule, baseline to final with the percent change and spread, attempts run (kept versus reverted), each kept change in one line, the decision log path, and the next idea you would try.
