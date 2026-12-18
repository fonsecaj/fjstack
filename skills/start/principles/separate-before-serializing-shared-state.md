# Separate before serializing shared state

When parallel actors might write the same file, branch, key or object, first ask whether they need one shared object or publish independent facts. By default, give each actor its own file, key, branch or state folder, and merge only where the state is read. Two workers each writing their own field into one `state.json` still share it.

Serialize access only when one shared write target is a real invariant, and then by structure: a lockfile, a single writer, phases in sequence, or compare-and-swap. An instruction is not concurrency control, and "we need a lock" is a sign to check first.
