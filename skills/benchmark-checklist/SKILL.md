---
name: benchmark-checklist
description: Vets a performance number before anyone trusts it. Seven questions answered from runs, not from reading code. They cover the limiter, tuning, physical limits, errors, repeatability, end-to-end relevance, and whether the work happened at all. Use for /benchmark-checklist, before reporting a speedup or regression, choosing between libraries or configs, or freezing a perf-issue baseline or hillclimb harness.
disable-model-invocation: true
---

# Benchmark checklist

The principle **explain-the-number** says to find what limits a number and rule out that it measured something else. This skill is the procedure. Answer each question with evidence from a run. A guess about the code answers none of them.

A quick ballpark the user asked for needs one run: still answer questions 4 and 7, and say it was one run. A choice between options is never a ballpark.

## Before running anything

- Write the claim you expect to make, in the words you would ship: "export is 30% faster at p50 on the 60k-row dataset". The questions test that sentence.
- Read the measurement script. Note what it times, what it counts, and what it ignores.
- Check that the machine is quiet: the load average (`uptime`) against the core count (`nproc` on Linux, `sysctl -n hw.ncpu` on macOS). If something busy is running and you cannot stop it, interleave the sides so both see the same noise, and say so.

## The questions

1. **Why not twice as fast?** Name the limiter: CPU on one core or many, I/O wait, a lock, the network, a pool size, GC, or the load generator itself. Find it with a profiler or per-process CPU, in a run you do not report, since profilers slow the work. If the load generator saturates first, you measured the load generator. If a change did not move the number, the limiter says why; find it before calling the change useless.
2. **Was each side tuned?** Run every side the way production runs it: release build, production flags and environment, the same pool, batch, and transaction settings, caches as warm or cold as production sees them, the same versions and data. A side left on defaults means you compared configurations, not implementations. A limiter that is a setting (a commit per row, a debug build, a missing index) means that side is untuned: tune it and measure again before picking a winner.
3. **Does it break a physical limit?** Do the arithmetic: bytes per second against disk and network bandwidth, operations per second times cost per operation against the cores, the time saved against the time the changed part took. Removing a part that takes 10% of the run can make it at most about 11% faster. A result past a limit measured something else: a cache, a no-op, a bug.
4. **Did it error?** Count failures and non-success responses, and check that outputs are correct, not only present. Rejections are fast; timeouts and retries are slow. If the script does not count errors, add the count.
5. **Does it reproduce?** Run each side at least five times, alternating A, B, A, B, so warmup, lazy initialization, caches, and drift favor neither. Report the median and the range. A gap smaller than the run-to-run variation is no measurable difference. When it is close, use a rank-sum test or the harness's own statistics.
6. **Does it matter?** Next to any micro result, measure the end-to-end path someone waits on, with realistic data sizes and concurrency, and report the micro result as a share of it. A helper that takes 1% of a request can speed the request up by at most 1%.
7. **Did the work happen?** Confirm the work ran inside the timed region: the request reached the server, the rows were written, the bytes were read, the result was used. Lazy code (a generator nobody iterates, a promise nobody awaits, a result the JIT can discard) and timeouts produce numbers for work that never happened.

## Report

- Lead with the verdict: faster, slower, no measurable difference, or inconclusive.
- Give the number with its unit, the run count, the range, and the limiter: "p50 41 ms → 33 ms, median of 7 runs per side, range 32 to 35 ms after, bound by JSON parsing on one core."
- The verdict is inconclusive when you cannot name the limiter, when a side ran untuned, or when questions 4 or 7 went unchecked. Name the gap.
- A pull or merge request carries one primary number. Put the runs, the range, and the limiter evidence in a linked file.
