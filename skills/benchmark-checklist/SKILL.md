---
name: benchmark-checklist
description: Vet a performance number before it is reported or acted on. Use for /fjstack:benchmark-checklist.
disable-model-invocation: true
---

# Benchmark checklist

Vet a performance number before it is reported or acted on. Answer each question from a run, never from reading the code, and leave the measured code as it is.

**Claim.** Write the sentence you expect to ship, with its number, unit and data size. Read the script that measures: what it times, what it counts, what it ignores. Check how busy the machine is, and alternate the sides when you cannot quiet it.

**Questions.**

1. **Did the work happen?** Show that the timed region did the work: rows written, bytes read, result used. Lazy code and timeouts give numbers for work that never ran.
2. **Did it fail?** Count errors, and check the output is right, not only present. A rejection is fast.
3. **What limits it?** Name what stops it from being twice as fast, from a profile taken in a run you do not report.
4. **Is each side tuned?** Both run as production runs them: build, flags, caches, versions, data.
5. **Is it possible?** Compare the result with what the disk, the network and the cores allow, and the time saved with the time the changed part took. A result past a limit measured something else.
6. **Does it repeat?** At least five runs a side, alternated. Give the median and the range. A gap smaller than the range is no difference.
7. **Does it matter?** Give the result as a share of what the user waits for, on realistic sizes.

For a rough figure the user asked for, one run is enough: answer 1 and 2, and say it is one run. A choice between options is never a rough figure.

**Reply.** In the user's language, labels included:

- **Verdict.** Faster, slower, no measurable difference, or inconclusive. Inconclusive when 1 or 2 has no answer, a side ran untuned, or the limit has no name.
- **Number.** With its unit, the run count, the range and the limit.
- **Questions.** One line each, with the command and what it printed.
