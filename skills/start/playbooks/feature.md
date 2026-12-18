# Feature

You own the design: you plan, review and verify. Workers write the code.

1. **Trace.** Trace the subsystem the feature touches.
2. **Shape.** Read `${CLAUDE_PLUGIN_ROOT}/skills/architect/SKILL.md` and `${CLAUDE_PLUGIN_ROOT}/skills/start/principles/model-the-domain.md`. Sketch two different shapes, as architect's Sketch says, each with the data structure that organizes the domain, and pick one by architect's Pick. The least change is not the pick by default: weigh it against the other.
3. **Checkpoint.** Write the throughput checkpoint as four items. An item that does not apply stays, marked `n/a` with its reason:
   - **Blocking first steps.** What must run before any parallel work.
   - **Independent workstreams.** Disjoint files, services or layers run in parallel. Shared writes run one after another.
   - **Shared mutable state.** Read `${CLAUDE_PLUGIN_ROOT}/skills/start/principles/separate-before-serializing-shared-state.md` and apply it.
   - **Smallest safe decomposition.** When one worker is best, say why.
4. **Build.** Give the code to a worker with a precise scope: the file paths, both shapes with the one picked and why, the checkpoint, and the success criteria. Put this line in its brief: read `${CLAUDE_PLUGIN_ROOT}/skills/start/principles/sequence-verifiable-units.md` and commit each unit apart, in that order. When the change admits several valid shapes, such as its error handling, a layer or the test structure, run it as a race instead. Never skip the worker: the gain is a review apart from the writing. Edit surgically. When the change improves a shared piece, carry it to every caller and verify each.
5. **Verify.** On the surface the feature shows on, with the project's own tool for it. A result that is inconclusive, or from another surface, is not a pass: say so.
6. **Commit.** Check that the history is small commits in order, each built and verified before the next. Stack follow-ups.
7. **Open the pull request.** When the project lets agents open one, read `${CLAUDE_PLUGIN_ROOT}/skills/start/playbooks/opening-a-pr.md` and follow it.

Work tied by its code, such as one feature or one migration, goes to one worker: it fans out inside, after the blocking steps. Parallel workers at your level are for slices that each produce their own result. Rewrite the checkpoint at each phase, and start a fresh worker rather than redirecting one.

**Reply.** Add to the report what you built, what you chose and why, with a table for the shapes compared, and the throughput checkpoint.
