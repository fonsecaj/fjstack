# Boundary discipline

Data from outside the program, such as a request, a file, an argument or the answer of another system, is checked once, where it enters, and becomes a typed value there. Past that point, the code trusts the type.

What the project writes itself and reads back through its own code, such as its store, is not from outside. Use it as the code beside yours does, with no parsing and no new type for it.

- **Check every field before it becomes typed.** A type annotation checks nothing at run time. For each field, down to the elements of a list, check that it is there, that it has the right type, then that its value is allowed. Refuse a missing field: give it a default only where the requirement does. Unusable data gets the error this entry point already answers with, and nothing is kept. The tests send one wrong type for each field.
- **Keep what already runs.** An entry point the task does not name gives the same answer as today to every input, the loose ones included, even when it moves to the new code. What it lets through goes in the reply, not in the diff.
- **Keep the outside out of the rules.** The function that holds the rules takes typed values, never the request or the raw data, even when the function beside it does.
- **Do not check again inside.** A function that receives a typed value has no check for a missing value or a wrong type, even when its neighbours do. A limit that belongs to the domain is checked in one place.
