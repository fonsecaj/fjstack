# Fan-out

Run independent work in parallel agents, then bring it back as one result.

## Steps

1. **Seams.** List the slices and the files each one owns. Two slices that write the same file are one slice. If you cannot name disjoint ownership, use the loop instead.
2. **Briefs.** One per slice: the goal, the slice, the files it owns, its own predicate, and the report format below.
3. **Spawn.** Start every agent in one message as `fjstack:worker`. An agent that writes files gets `isolation: "worktree"`.
4. **Aggregate.** Read each report. Rerun each slice's predicate yourself on its branch. A report without command output is a gap: start that slice again once, then record the gap. A gap is not a pass.
5. **Integrate.** Merge the slices into the task branch, then run the whole task's predicate with the loop.

## Race

For one artifact with several valid designs, give the same brief to two or three agents. Before you spawn, write down the rule that picks the winner: the first to pass, or the best against three to five criteria you name. Keep one result. Port a part of a losing result only when you can say what it adds.

## Report format for each agent

`PASS`, `FAIL` or `BLOCKED`, then the predicate's command and its output. `FAIL` comes with every failure the agent reproduced, not the first one alone.

## Report to the user

One table: slice, verdict, evidence. Then the gaps. No raw agent output.
