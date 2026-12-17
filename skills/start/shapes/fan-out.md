# Fan-out

Run independent work in parallel agents, then bring it back as one result.

## Steps

1. **Seams.** List the units and the files each one owns. Two units that write the same file are one unit. If you cannot name disjoint ownership, run one worker at a time instead.
2. **Checkout.** Workers share the checkout and do not commit. A unit gets its own worktree and branch only when its predicate reads files that another unit changes.
3. **Script.** Call the Workflow tool with one script for the whole run, the units as its data. The script holds these rules:
   - A unit loops: a worker, then the challengers its change calls for. A challenger runs the unit's predicate before it attacks.
   - The loop ends only when the predicate passes and no challenger has a finding.
   - Every round starts a fresh worker, with the brief and the findings of the round before.
   - A unit gets three rounds at most. One still open after the last returns open, with its findings.
   - Every agent is a `fjstack:worker` with a model and an effort.
4. **Aggregate.** When the run returns, rerun each unit's predicate yourself and read its diff. Challengers ran inside the run: skip the Challenge step. A unit that returned open is yours: run it again, or report it as a decision.
5. **Integrate.** Commit each unit that passed on the task branch, by the files it owns, or merge its branch. Restore the files of a unit left open. Then run every predicate again: one that fails now goes to a fresh worker. Remove any worktree.

## Race

For one artifact with several valid designs, give the same brief to two or three agents. Before you spawn, write down the rule that picks the winner: the first to pass, or the best against three to five criteria you name. Keep one result. Port a part of a losing result only when you can say what it adds.

## Report format for each agent

`PASS`, `FAIL` or `BLOCKED`, then the predicate's command and its output. `FAIL` comes with every failure the agent reproduced, not the first one alone.

## Report to the user

One table: unit, verdict, evidence. Then the gaps. No raw agent output.
