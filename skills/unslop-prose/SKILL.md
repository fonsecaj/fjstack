---
name: unslop-prose
description: Cut AI tells from text written for a person, keeping its meaning and facts. Use for /fjstack:unslop-prose.
disable-model-invocation: true
---

# Unslop prose

Rewrite text written for a person so it carries no AI tells. Keep its meaning, its facts and its tone. Code is `unslop-code`'s. A project's own writing rules win over these.

Find each pattern below in the text, then rewrite. Numbers are stable ids that other skills cite: a removed rule leaves a gap.

3. No trailing "-ing" phrase that adds no fact ("highlighting…", "ensuring…").
5. No vague source ("experts believe"). Name the source or cut the claim.
7. No AI vocabulary: additionally, crucial, delve, enhance, foster, landscape, pivotal, showcase, testament, underscore, vibrant.
8. Write "is" or "has", not "serves as", "stands as", "boasts", "features".
9. No "not just X, but Y". State the point.
10. No forced groups of three.
11. One name per thing, repeated.
12. No "from X to Y" unless X and Y sit on a real scale.
13. No em dash, en dash, or hyphen used as a dash, and no parentheses in their place. Use a period or a comma.
14. A colon comes before a list or an example, never mid-sentence as a link.
15. No bold on every proper noun or acronym.
16. No bold label and colon that repeats its line ("**Performance:** Performance improved…"). A bold lead-in that ends with a period and adds a fact is fine.
17. Headings in sentence case.
18. No decorative emoji.
19. Straight quotes.
20. No chatbot phrases ("I hope this helps!", "Let me know if…").
22. No praise or agreement at the start. Answer.
23. Cut filler: "in order to" becomes "to", and "it is important to note that" goes.
24. One hedge at most, and "may" is enough.
25. No generic conclusion. End on a plan or a fact.
26. No abstract metaphor nouns: substrate, wedge, vector, nexus, primitive, harness, surface, scaffolding, paradigm, ratchet, north star, flywheel. Use the concrete word.
27. Say what it does, not how it feels: name the mechanism or the number. Cut a sentence that would fit another project's docs as it stands.
28. One idea per sentence. Split a sentence the reader has to read twice.
29. Active voice. Name the actor, unless it is unknown or does not matter.
30. Cut the adverb or use a stronger verb. Give the number.
31. The plain word: "use", not "utilize" or "leverage".
32. No metaphor, aphorism, code given feelings, or figurative verb where a literal phrase exists.
33. Whole sentences, with their articles and verbs. Spell out arrows and abbreviations.

**French.** Every rule holds, with these readings:

- 3: a trailing participle that adds no fact ("garantissant ainsi…", "témoignant de…").
- 7: also constituer, crucial, essentiel, incontournable, levier, favoriser, renforcer, mettre en lumière, véritable.
- 9: "non seulement… mais aussi", "ne se contente pas de… il…".
- 19: French keeps « » and the space before `:`, `;`, `!` and `?`.
- 23: also "il est important de souligner que", "afin de" where "pour" works.
