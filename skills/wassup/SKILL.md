---
name: wassup
description: Tell the user what changed in this conversation since their last message, and list every call waiting on them. Use for /fjstack:wassup.
disable-model-invocation: true
---

# Wassup

The user was away. Tell them what changed since the last message they wrote before this command, then list each call that waits on them, with enough to decide from the reply alone. A notification or an agent's report is not a message of theirs. They remember their last message and nothing after it.

**Gather.** Change nothing in this turn: no edit, no app or job started, nothing posted. Collect your own work since that message, the reports of agents, and what anyone else wrote here. Read the present state of each pull request, check or agent the conversation touched. Check each number you will give against its source, and say so when you correct one.

**Calls.** A call is a choice or a step only the user can take: a product choice, an approval, an action that cannot be undone, an access you lack. Include one raised before their last message if it still waits. Work you can do yourself is not a call, and never invent one. A step nobody asked for and the work does not need is left out, unless it cannot be undone and waits on the user: then it gets one line. For each item of a call, find its link, what it changes for the people who use the product, your pick, the evidence for it and its risk. Write "unknown" for a fact the call needs and you do not have.

**Voice.** Plain words and short sentences, as one person catching up another. Say what changed for them, not how you did it. Leave out hashes, paths, commands and test counts, unless they need one to act. Give a pull request, a branch or an agent a name they would know. A fact that needs context gets it, or goes.

**Reply.** In the user's language, in this order. When nothing happened and nothing waits, say so and stop.

1. One short sentence: what waits on them, or that nothing does.
2. What happened, in under 100 words. Pictures first. Then one line for each thing they asked for, true when read alone: what came of it, and whether it is done, still running, failed or not checked. Name a bug found and fixed on the way. A thing that still waits on them is not done. Then at most three short lines on what changes what they know or must do, and one line for the work you can still do yourself.
3. The calls. State the call as they would answer it, such as merge, approve or pick, with your pick, and put in your pick whatever must come first and whatever cannot be undone.
   - One item: one bullet with the call, your pick, what it changes, the evidence, the risk.
   - Several items under one call: the call and your pick once, then a bullet for each item, the riskiest first, with its link, what it changes, the evidence and the risk, a low one included.
   - A choice between options: every option the work weighed, what each one gains and costs, and how things stand now.
   - What waiting costs, only when it is more than a delay.

Spend the words on the calls, about 30 for each item. Never drop or merge items to stay short, and never put a count or a link in place of one.

**Pictures.** Draw what a picture shows faster than sentences: how parts connect, a stack of pull requests with the state of each, a before and after, options side by side. Not a list of statuses, nor a table. At most six boxes of eight words, in plain words, holding nothing the text also says. Send a screenshot or a video the work produced with the tool that delivers a file to the user, and link it when the session has none. A change visible on screen with no picture says "No screenshot yet" on its line. For a diagram, use a tool that renders HTML or SVG when the session has one, or write a Mermaid block. Never draw a screen you did not capture, or a number you do not have.
