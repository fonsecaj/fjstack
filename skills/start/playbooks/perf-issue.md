# Perf issue

Tie every change to a measurement. Reading the code forms a hypothesis, never a gain.

1. **Baseline.** Measure before any change, with the project's own tool for that surface, and save the output to a file. Read `${CLAUDE_PLUGIN_ROOT}/skills/benchmark-checklist/SKILL.md` and follow it on this number and on each one after.
2. **Find the cost.** Trace the code to ground each hypothesis, and run it before you claim a limit. Try these in order, cheapest first, and stop at the first that meets the target:
   1. Don't do it: drop work whose result nothing uses, rather than make it cheaper.
   2. Do it once, not again.
   3. Do less of it.
   4. Do it later.
   5. Do it where no one waits on it.
   6. Do it concurrently.
   7. Do it cheaper.
3. **Fix.** Give the fix to a worker with a precise scope. Review its diff, then measure again on the same surface and save the output. Measure each attempt before you try the next.
4. **Compare.** Set the saved outputs side by side. A result that is inconclusive, or from another surface, is not a pass: say so.
5. **Open the pull request.** When the project lets agents open one, read `${CLAUDE_PLUGIN_ROOT}/skills/start/playbooks/opening-a-pr.md` and follow it, with the numbers in its `Verification`.

**Reply.** Add to the report the baseline, the number after the fix, the change between them, and the path of the saved outputs.
