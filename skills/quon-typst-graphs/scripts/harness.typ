#import "../lib.typ": *

#set page(width: 9.8in, height: 6.5in, margin: 0.45in)
#set text(font: "New Computer Modern", size: 9pt)

#align(center)[
  #text(size: 15pt)[General Quon Typst Library Harness] \
  #text(size: 8pt)[Public import surface for `skills/quon-typst-graphs/lib.typ`]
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
  demo-cell([charged strings], charged-string(charge: $k$, partner: $-k$)),
  demo-cell([basis], latex-quon-basis(kind: "Y", charge: $k$)),
  demo-cell([state], latex-quon-state(n: 3, labels: ($v_1$, $v_2$, $v_3$))),
  demo-cell([joint relation], latex-joint-relation()),
  demo-cell([CNOT], latex-cnot()),
  demo-cell([surface tangle], surface-tangle()),
)
