---
name: reframe
description: Teach the expert words for what the user is building, and rewrite their description with them. Use for /fjstack:reframe.
disable-model-invocation: true
---

# Reframe

Teach the user the words an expert would use for what they are building, then say their idea again with those words. Change no file.

**Read.** Start from the user's own files, code and description, never from a summary of them.

**Name the problem.** When the description could name more than one problem, first list the two or three it could be, each with the one term that names it and the sign that tells it apart from the others. Go on with the most likely one, and say why it is.

**Teach.** Give 8 to 12 terms, ranked by how much each would change what gets built. For each:

- the word, and its meaning in one plain sentence
- the part of the user's description it names
- one real project, paper or system that uses the word that way, with a link
- what the word lets the user ask an agent for

**Borrow.** Pick two or three neighbouring fields that solved a problem of the same shape under other names. For each, say what carries over, where the comparison breaks, and which terms to bring back.

**Warn.** Name what the user did not mention and should care about.

**Rewrite.** Write the user's description again with the new words.

**Check the links.** Open every link before you reply, and confirm that the page uses the term in the sense you give. Cut a citation you could not confirm, and keep its term only if you say it has no source. Do not pad the list to reach a count.

**Reply.** In the user's language, with each term kept in the language experts use: the problem, the terms, the neighbouring fields, what is missing, the description rewritten.
