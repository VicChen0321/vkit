---
name: principle-explain-the-number
description: "Before you trust, report, or act on a measured number, find what limits it and rule out that it measured something else. Apply when: a speedup, a regression, a throughput, a latency, an error rate, an eval score. Apply before measuring too."
disable-model-invocation: true
---

# Explain the number

Before you trust, report, or act on a measured number, find what limits it and rule out that it measured something else.

**Apply when:** a speedup, a regression, a throughput, a latency, an error rate, an eval score. Apply before measuring too.

- Name the limiter: CPU, I/O, lock, network, pool size, GC, the load generator itself.
- Check the run was valid: no errors hidden in the results, warmed up, same environment and data for both sides.
- Repeat the run and report the spread, not one sample.
- Check the number matters end to end, not only in the micro-benchmark.
- Compare like with like: same percentile, same window, same traffic mix.
- For a performance number, run the **benchmark-checklist** skill (`../benchmark-checklist/SKILL.md`), which turns these checks into a procedure.

**Signs you skipped it:** "3x faster" from one run; a latency drop that is really an error spike returning early; a dashboard read over different time windows.
