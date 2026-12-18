# Prototype

You own the design decision, not the code. The prototype is a throwaway instrument: the real build follows `${CLAUDE_PLUGIN_ROOT}/skills/start/playbooks/feature.md`.

Take this playbook for a new interaction or an architectural decision with no precedent in the codebase, and for a product decision where the experience depends on feel more than logic. Here the least change and the usual bar for verification turn around: speed over polish, code quality does not count, no planning. The rigor is in picking the right design cheaply. Propose variants the user did not ask for, and throw an approach away to try another.

1. **Scope.** Name the decision the prototype exists to make: which layout, which interaction, which density, or for an empirical fork, which behavior, timing or approach. No decision means no prototype: take the feature playbook.
2. **References.** When the design space is open, search for prior art, sum up the themes, palettes and layouts found, and let the user pick directions before building. Skip this when the direction is set.
3. **Build.** Build the throwaway in a scratch folder apart from the source. For a visual decision: plain HTML, CSS and JS, or the lightest stack that renders the idea, with dependencies from a CDN and a dev server that reloads. For a behavior or a timing: the smallest script that exercises the question. No production framework, no tests, no abstractions.
4. **Variants.** Build two or three competing variants and compare them side by side before committing to one: behind one switcher, with buttons or a key, each variant labeled, or run on the same inputs.
5. **Verify.** On the surface the decision shows on. For a visual decision, take a screenshot of each variant with the project's own tool for that surface, and drive the interaction. For a behavior or a timing, observe the thing you decide: log the timing, print the output, watch the render. The observation is the test here, not an assertion.
6. **Present.** The variants, their tradeoffs and a recommendation. The result is the decision and the throwaway, not code to ship. Hand the chosen direction to the feature playbook, or to `${CLAUDE_PLUGIN_ROOT}/skills/architect/SKILL.md` for the shape.

**Reply.** In place of Predicate and Changed: the variants explored, the evidence (screenshots for a visual decision, the output or timing observed for a behavior), the tradeoffs, your recommendation, and the scratch path. Say plainly that the prototype is throwaway.
