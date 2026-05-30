#import "../lib.typ": *

#set page(width: 9.8in, height: 6.5in, margin: 0.45in)
#set text(font: "New Computer Modern", size: 9pt)

#align(center)[
  #text(size: 15pt)[General Quon LaTeX Reference Harness] \
  #text(size: 8pt)[Typst mirror for screening LaTeX/TikZ plot grammar]
]

#v(0.35em)

#let demo-cell(label, body) = align(center)[
  #text(size: 8pt)[#label]
  #v(4pt)
  #body
]

#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 16pt,
  row-gutter: 10pt,
  demo-cell([state], latex-quon-state(n: 3, labels: ($v_1$, $v_2$, $v_3$))),
  demo-cell([transformation], latex-quon-transformation(n: 3, label: $T$)),
  demo-cell([joint relation], latex-joint-relation()),
  demo-cell([basis], latex-quon-basis(kind: "Z", charge: $k$)),
  demo-cell([CNOT], latex-cnot()),
  demo-cell([teleportation], latex-teleportation()),
)
