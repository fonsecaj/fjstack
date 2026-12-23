# Redesign from first principles

When a requirement breaks something the design took for granted, such as one owner, two sides or a single currency, change the design as if the requirement had been known from the start. Do not add the exception beside it.

- **Test the fit.** Ask what you would write today, from nothing, with this requirement known. If it is the current design plus a line, make the least change and stop: this principle does not apply. If it is another shape, the least change is a patch: a numbered twin of a field, a flag for the new case, a helper that hides the old shape.
- **Replace, do not wrap.** Move to the new shape and delete the old one, in every place that knows it: types, callers, tests, documentation, examples. The shape changes, not the results: a case the requirement does not mention gives the same output as before, and a test shows it.
- **Keep the outside working.** Where the old shape comes from outside the project, such as a form, a stored file or a published function, still accept it, and translate it at that edge only.
