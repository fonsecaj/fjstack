# Type system discipline

In a language whose compiler checks types, make it refuse the mistakes the next change could bring: two values swapped, a case nobody handled.

- **Give each meaning its own type.** When a function or a record takes two values of the same primitive type that mean different things, such as two identifiers, or a weight and a distance, each gets a type the compiler does not mix with the other. One function per type creates it, and any check on the value is there. A name in the parameter is not enough. A value that stands alone keeps its primitive type.
- **Name every case.** Code that chooses on a closed set of cases fails to compile when a case is added. A map typed on the whole set does it, and so does a branch that returns a value for each case. A `switch` that only acts, or a chain of comparisons, compiles with a case missing: turn it into one of the two. When you add a case, do this in every place that chooses on that set, and take out the `default` or the last `else` that would have hidden it. To prove it, add a case that does not exist, see the compiler refuse each place, then take it out.
