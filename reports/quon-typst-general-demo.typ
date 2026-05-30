#import "../skills/quon-typst-graphs/lib.typ": *

#set page(width: 9.8in, height: 12in, margin: 16mm, fill: white)
#set text(font: "New Computer Modern", size: 10pt)

= General Quon Plotting Demo: Typst/CeTZ

This demo uses the reusable `quon-typst-graphs` plotting asset, not the original paper source.

== Charged Strings And Bases

#grid(columns: (1fr, 1fr), gutter: 20pt,
  [#charged-string(charge: $k$, partner: $-k$)],
  [#charged-string(charge: $k$, partner: $ell$, twist: true)],
  [#latex-quon-basis(kind: "Y", charge: $k$)],
)

== States, Transformations, And Relations

#latex-quon-state(n: 3, labels: ($v_1$, $v_2$, $v_3$))

#v(8pt)
#latex-quon-transformation(n: 3, label: $U$)

#v(8pt)
#latex-joint-relation()

== Gates And Protocols

#grid(columns: (1fr, 1fr), gutter: 18pt,
  [#latex-clifford-f()],
  [#latex-clifford-g()],
  [#latex-cnot()],
)

#v(8pt)
#latex-teleportation()

== Resources, Algebra, And Surfaces

#grid(columns: 2, gutter: 18pt,
  [#latex-resource-bells()],
  [#resource-state(kind: "ghz")],
  [#grid(columns: 2, gutter: 10pt,
    [#spider(color: "black", arms: 4, label: [COPY])],
    [#spider(color: "white", arms: 4, label: [SUM])],
  )],
  [#surface-tangle()],
)
