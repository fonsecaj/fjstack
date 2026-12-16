# Loop

Drive one unit of work to its exit predicate, one verified change at a time.

## Steps

1. **Baseline.** Run the predicate and record its output. Start the log.
2. **Iterate.** Each pass:
   - State the hypothesis in one line: the change, and why it moves the predicate.
   - Change as little as it takes to test it.
   - Run the predicate.
   - It moved: keep the change. Commit it on the task branch when the project lets agents commit. Otherwise leave it in the working tree and list the files.
   - It did not move: undo the whole change. A change that "might help" does not stay.
   - Add one row to the log.
3. **Exit.** The predicate passes. Then run the project's wider checks once, so that passing the predicate did not break the rest.

A plateau is not an exit. Change the kind of hypothesis, reread the source, or combine two near misses before you call a dead end.

## Log

One row per pass in `decisions.tsv`, kept out of the commit:

```
time	hypothesis	change	before	after	verdict	note
```

`verdict` is `kept`, `reverted` or `assumed`. Read the log before each pass, so that no hypothesis runs twice.

A choice you made for the user also gets a row, with verdict `assumed` and the options you set aside in `note`. The final report is built from these rows.

## Across turns

A loop that must outlive this turn needs the user to send one line. Give it to them ready to send:

```
/goal <the predicate in words, with its command>
```

To wait on something outside this machine, such as a CI run, use `/loop` with the predicate as its prompt.
