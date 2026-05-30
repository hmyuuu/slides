#import "../lib.typ": *

#set page(width: 10.8in, height: 6.4in, margin: 0.32in)
#set text(font: "New Computer Modern", size: 9pt)

#align(center)[
  #text(size: 15pt)[2D Quon Typst Library Harness] \
  #text(size: 8pt)[Public import surface for `skills/quon-2d-typst-graphs/lib.typ`]
]

#v(0.3em)

#let demo-cell(label, body) = block(height: 1.45in)[
  #align(center)[
    #text(size: 7pt)[#label]
    #v(4pt)
    #body
  ]
]

#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 14pt,
  row-gutter: 4pt,
  demo-cell([Majorana], qtd-table-majorana()),
  demo-cell([ket state], qtd-table-ket-state()),
  demo-cell([basis primer], qtd-quon-basis-primer()),
  demo-cell([three-qubit VGQEC], qtd-three-qubit-vgqec-graph()),
  demo-cell([five-qubit code], qtd-five-qubit-code-graph()),
  demo-cell([five-qubit VGQEC], qtd-five-qubit-vgqec-graph()),
)
