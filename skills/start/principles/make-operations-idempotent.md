# Make operations idempotent

Design every operation that changes state, such as a command, a job or a migration, to reach the same end state however many times it runs and wherever the run before it stopped.

- **Start from what exists.** Read the state, compare it to the goal, and do only what is missing. When one unit of work writes to several places, look at each place by itself: a mark in one of them does not prove the others were written.
- **Write whole or not at all.** Write a file beside its target under a temporary name, then rename it into place. This holds for a file the operation writes through a function that already exists, and for one it only adds a line to.
- **Recognize what a stopped run left.** The next run must tell a leftover, such as a temporary file, a lock or a claimed job, from live work, by evidence that holds wherever that run stopped.
- **Prove it.** Test a second run, then a stop after each write followed by a new run: each ends in the state of one clean run.
