# Build the lever

When the work is not trivial, build the tool that does it or proves it, such as a codemod, a script, a generator or a check you can rerun, instead of working by hand. The bar is triviality, not repetition: skip the tool only for a couple of obvious edits.

- Do the first unit by hand, then build the tool and prove it by rerunning it on that unit. Make it safe to rerun.
- A deterministic tool beats parallel agents. When you do start them, write the recipe, the check each result must pass and the files each may touch as one file they read and cannot edit.
- Applying this leaves a file in the repository: no script in the diff means it was not applied. Commit it with the change when the work outlives the session.
- Build the smallest script that does the job, never a framework.
