#import "../skills/quon-typst-graphs/lib.typ": *

#set page(width: 9.8in, height: 12in, margin: 16mm, fill: white)
#set text(font: "New Computer Modern", size: 10pt)

= Quon Typst Graph Demo

This report demonstrates the local Ion-managed `quon-typst-graphs` skill. The diagrams are Typst/CeTZ schematics for the Quon-language families in arXiv:1612.02630 and related Quon-language papers.

== Charged String Grammar

tag: charged-string-grammar

#grid(columns: 2, gutter: 18pt,
  [#charged-string(charge: $k$, partner: $-k$)],
  [#charged-string(charge: $k$, partner: $ell$, twist: true)],
)

== One-Quon Bases

tag: one-quon-bases

#grid(columns: 2, gutter: 16pt,
  [#latex-quon-basis(kind: "Z", charge: $k$)],
  [#latex-quon-basis(kind: "X", charge: $k$)],
  [#latex-quon-basis(kind: "Y", charge: $k$)],
  [#latex-quon-basis(kind: "Z", charge: $m$, reflected: true)],
)

== Multi-Quon State

tag: multi-quon-state

#latex-quon-state(n: 3, labels: ($v_1$, $v_2$, $v_3$))

== Transformations And Joint Relation

tag: transformation-and-joint-relation

#latex-quon-transformation(n: 3, label: $T$)

#v(8pt)
#latex-joint-relation()

== Pauli And Clifford Generators

tag: pauli-and-clifford

#grid(columns: (1fr, 1fr, 1fr), gutter: 16pt,
  [#latex-pauli-line(axis: "X")],
  [#latex-pauli-line(axis: "Y")],
  [#latex-pauli-line(axis: "Z")],
)

#v(6pt)
#grid(columns: (1fr, 1fr), gutter: 16pt,
  [#latex-clifford-f()],
  [#latex-clifford-g()],
)

#pagebreak()

== CNOT In 3D Quon Form

tag: cnot-3d

#latex-cnot()

== Resource States

tag: resource-states

#latex-resource-bells()

#v(6pt)
#grid(columns: 2, gutter: 18pt,
  [#resource-state(kind: "ghz")],
  [#resource-state(kind: "max")],
)

== Teleportation

tag: teleportation

#latex-teleportation()

== Frobenius Spiders

tag: frobenius-spiders

#grid(columns: 2, gutter: 16pt,
  [#spider(color: "black", arms: 3, label: [COPY])],
  [#spider(color: "white", arms: 3, label: [SUM])],
  [#spider(color: "black", arms: 6, label: [GHZ spider])],
  [#spider(color: "white", arms: 6, label: [Max spider])],
)

== String-Genus Relation

tag: string-genus

#string-genus()

== Hopf Relations

tag: hopf-relations

#hopf-relation()

== Surface Tangle

tag: surface-tangle

#surface-tangle()
