#import "../skills/quon-2d-typst-graphs/lib.typ": *

#set page(width: 10.8in, height: 6.4in, margin: 0.32in)
#set text(size: 10pt)

#let plotcell(label, body) = block(width: 30%, height: 1.52in)[
  #align(center)[
    #text(size: 7pt)[#label]
    #v(0.35em)
    #body
  ]
]

#align(center)[
  #text(size: 15pt)[Typst/CeTZ Quon Plot Candidate]
  #linebreak()
  #text(size: 7pt)[Same plot cases used for LaTeX screening]
]

#v(0.35em)

#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 14pt,
  row-gutter: 4pt,
  plotcell([three-qubit repetition], qtd-three-qubit-repetition-graph()),
  plotcell([three-qubit charged], qtd-three-qubit-charged-graph()),
  plotcell([three-qubit cycle], qtd-three-qubit-cycle-stabilizer()),
  plotcell([three-qubit VGQEC], qtd-three-qubit-vgqec-graph()),
  plotcell([five-qubit code], qtd-five-qubit-code-graph()),
  plotcell([five-qubit cycle $L_1$], qtd-five-qubit-cycle-l-one()),
  plotcell([five-qubit VGQEC], qtd-five-qubit-vgqec-graph()),
  plotcell([basis primer], qtd-quon-basis-primer()),
  plotcell([crossing primer], qtd-quon-crossing-primer()),
)
