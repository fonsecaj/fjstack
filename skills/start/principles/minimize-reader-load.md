# Minimize reader load

A reader should be able to say where a value comes from and what can change it, without holding the rest of the code in mind. Two things stand in the way, and each is cut on its own: the layers between the question and the answer, and the state that changes out of sight.

- **Layers.** When the change reads or writes what sits behind a layer that only forwards, such as a wrapper with one caller, an interface with one implementation or a method that only calls the next, remove that layer first: point its caller at what it calls, and delete it. Never go around it: a second route to the same data is one more thing to trace. Keep a layer that decides something, has several implementations in use, or is reached from outside the project.
- **State.** Compute a value from its source when it is asked for, instead of storing a copy that every writer must keep in step. When the change would add one more such copy, compute it, and the copies beside it too. Keep a stored copy where the code says that computing it was too slow: a comment is enough.
