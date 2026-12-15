# Perf issue

Something is too slow or uses too much: latency, throughput, memory, CPU, query time. Every change is tied to a measurement. Reading the source suggests where to measure; it never replaces measuring.

1. Write the target as a number on a named surface: "p99 of `GET /orders` under 200 ms at 500 rps", "the nightly job finishes in under 10 minutes". Without a target, agree on one with the user or report the baseline and stop.
2. Capture a baseline on the surface where the problem shows, under stated conditions (data size, load, warm or cold, hardware). Run it more than once and note the spread. When metrics are available, read the production numbers for the same window. Vet it with the **benchmark-checklist** skill (`../../benchmark-checklist/SKILL.md`) before planning from it, and every number after it.
3. Profile before guessing. Use the runtime's profiler (for example JFR or async-profiler on the JVM, pprof in Go, the browser's performance panel), a query plan (`EXPLAIN ANALYZE`), or traces. Delegate parsing of large profiles and keep only the reduced finding (**guard-the-context-window**).
4. Pick the fix from the profile. Try these in order, cheapest first, and stop at the first one that meets the target:
   1. Don't do it: remove work whose result nothing uses.
   2. Don't do it again: cache or reuse a result.
   3. Do less of it: batch, paginate, narrow the query, fix an N+1.
   4. Do it later: defer it, make it lazy.
   5. Do it out of the way: move it to a background job or queue.
   6. Do it concurrently.
   7. Do it cheaper: a better algorithm, index, or data structure.
5. Change one thing per measurement (**sequence-verifiable-units**). Rerun the baseline under the same conditions after each change. Keep the changes that moved the number, and revert the ones that did not.
6. Check that behavior did not change: run the tests, and compare outputs where the fix touched a query or a cache (**prove-it-works**). A cache or a concurrency change also needs **make-operations-idempotent** and **separate-before-serializing-shared-state**.
7. Run `opening-a-change`. The request's Verification section carries the baseline, the result, the conditions, and how to rerun the measurement.

**Reply:** the target, the baseline and the result with the spread, the change that moved it, what you tried and reverted, and where the measurement artifacts live.
