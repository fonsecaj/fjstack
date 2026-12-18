# Model the domain

Encode the domain in a data structure instead of spreading it across conditionals. The right structure makes invalid states impossible to write and removes branches.

Reach for a state machine instead of scattered booleans or phase checks, a typed model instead of loose parameters, a map, a registry or a tagged union instead of branches spread across files, a reducer instead of ad hoc mutations, and an index, a queue or a normalized collection where the access pattern calls for it.

Do not force it. Keep plain code when the shape is clear, local and unlikely to grow, and distrust an abstraction that adds indirection without removing a branch or an invalid state.

The sign this was skipped: an if/else chain that grows by one more branch, or a second boolean that must stay in step with the first.
