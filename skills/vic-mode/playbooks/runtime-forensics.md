# Runtime forensics

A running process misbehaves and the source does not say why: memory that only grows, CPU busy while idle, threads stuck, connections exhausted, a pause nobody can explain. The deliverable is a diagnosis backed by an artifact from the process, not a fix.

There are two ways in. Usually you capture from the live process yourself (steps 1 to 3). Sometimes the capture already exists: a heap dump, a profile, a trace, or a thread dump someone handed you. Then the artifact is a fixed dataset. Skip steps 2 and 3, and read it rather than capture a fresh one, unless the user asks for one.

1. Name the symptom as an observation with a number and a time: "heap grows about 200 MB an hour and never drops after a full GC", "one core at 100% with no traffic". When metrics or log search are available, read them first to find when it started and what changed then (a deploy, a traffic shift, a config change).
2. Choose where to capture. A local or test process is yours to use. A shared or production process is not, because capturing can pause it and dumps can hold user data. Ask before capturing there, per vic-mode's Autonomy section, and say what the capture costs (for example, a heap dump pauses the JVM for seconds).
3. Capture the signal that matches the symptom, as a file:
   - Growing memory: a heap dump, ideally two taken some time apart to compare.
   - Busy CPU: a CPU profile, or several thread dumps a few seconds apart.
   - Stuck work: thread dumps, plus the connection or pool state.
   - Pauses: GC logs or the runtime's event recording.

   On the JVM, `jcmd` covers heap dumps, thread dumps, and Flight Recorder. Other runtimes have their own equivalents.
4. Reduce the artifact to the culprit. Load it with a tool that understands its format, and for a large one, convert it into something you can query (a heap dump through the runtime's analyzer, a trace or profile into SQLite with one row per sample or frame) before reading. Then find the retaining path from the leaked objects to a GC root, the hot frames, the lock everyone waits on. Delegate parsing of large artifacts and keep only the reduced finding (**guard-the-context-window**). Never paste dump contents into a reply or a request, because they can hold user data.
5. Prove the mechanism before believing it. With a paired capture (before and after, healthy and sick), diff the two and show the difference the theory predicts. Otherwise reproduce it on a local or test process with a small driver, or add temporary logging or metrics and watch the number move as the theory predicts (**fix-root-causes**). Remove the instrumentation afterwards. When neither a pair nor a reproduction is possible, call the finding the strongest hypothesis the artifact supports, not the cause.
6. Map the finding to source: the file and line that allocates, schedules, or holds the lock, and the commit that introduced it when history shows one. A frame with no symbols is not a diagnosis yet. Resolve the symbols against the build that produced the artifact, or say the artifact does not carry them.
7. Stop there. Hand the fix to `bug-fix`, or to `perf-issue` when the cause is cost rather than a defect.

**Reply:** the symptom, what you captured and where (or which existing artifact you read), the reduced finding, how you proved the mechanism or that it remains a hypothesis, the source location, and the artifact paths. Say which captures, if any, touched a shared or production process.
