Draw three flowcharts, never one that holds everything:

1. The run: the units, with `After` as arrows and parallel units side by side. A unit's box gives its name and its challengers.
2. One unit's loop: the worker, its challengers, the condition that ends the loop and the way back to a fresh worker.
3. The lead's return: the checks it reruns, the condition, the fresh worker on a failure, the commit and the report.

Each is a Mermaid `flowchart TD`. It opens with the theme and ends with the classes it uses. Every node takes the shape and the class of its kind:

| Kind | Shape | Class |
| --- | --- | --- |
| Start or end | `([text])` | `term` |
| Command or check | `[text]` | `action` |
| Agent | `[[text]]` | `agent` |
| Condition | `{text}` | `cond` |
| Unit | `(text)` | `unit` |
| User decision | `[/text/]` | `decision` |

One unit's loop, as a model:

```mermaid
---
config:
  theme: redux-color
---
flowchart TD
  brief(["Unit brief"]):::term --> w[["Worker"]]:::agent
  w --> c[["Challengers"]]:::agent
  c --> ok{"Predicate passes,<br/>no finding?"}:::cond
  ok -->|"no: fresh worker,<br/>three rounds at most"| w
  ok -->|yes| done(["Unit passes"]):::term

  classDef term fill:#E1F5EE,stroke:#0F6E56,color:#04342C
  classDef action fill:#F1F1F1,stroke:#5E5E5E,color:#2C2C2C
  classDef agent fill:#EEEDFE,stroke:#534AB7,color:#26215C
  classDef cond fill:#FAEEDA,stroke:#854F0B,color:#412402
  classDef unit fill:#E6F1FB,stroke:#185FA5,color:#042C53
  classDef decision fill:#FAECE7,stroke:#993C1D,color:#4A1B0C
```

The theme needs Mermaid 13. With a tool that renders HTML, render each flowchart in its own view:

```html
<div id="g"></div>
<script type="module">
import mermaid from 'https://cdn.jsdelivr.net/npm/mermaid@13/dist/mermaid.esm.min.mjs';
mermaid.initialize({ startOnLoad: false });
const { svg } = await mermaid.render('g-svg', `the flowchart`);
document.getElementById('g').innerHTML = svg;
</script>
```

With no such tool, write each flowchart as a `mermaid` code block.
