#import "../skills/quon-2d-typst-graphs/lib.typ": *

#set page(width: 12.2in, height: 14.8in, margin: 0.45in)
#set text(size: 9pt)

#let cases(a, b) = text(size: 8pt)[
  #stack(dir: ttb, spacing: 6pt, align(center)[#a], align(center)[#b])
]

#align(center)[
  #text(size: 17pt)[2D Quon Majorana Diagram Dictionary] \
  #text(size: 9pt)[Table-I-faithful Typst/CeTZ glyphs for arXiv:2505.06336-style Quon plots]
]

#v(0.25em)

#table(
  columns: (1.65in, 2.6in, 3.65in, 2.85in),
  stroke: 0.45pt,
  inset: (x: 3pt, y: 5pt),
  align: center + horizon,
  table.cell(stroke: none)[],
  table.cell(colspan: 2)[state/operator],
  [Majorana diagram],
  table.cell(stroke: none)[],
  [fermionic Fock space],
  [qubit Hilbert space],
  [],

  [identity operator],
  [$1 : cal(H)_n -> cal(H)_n$],
  [$1 : H_n -> H_n$],
  [#qtd-table-identity()],

  [Majorana operator],
  [$gamma_j$],
  cases(
    $product_(a=1)^(k - 1) Z_a X_k, " if " j = 2 k - 1$,
    $i product_(a=1)^k Z_a X_k, " if " j = 2 k$,
  ),
  [#qtd-table-majorana()],

  [parity operator],
  [$i gamma_j gamma_(j + 1)$],
  cases(
    $Z_k, " if " j = 2 k - 1$,
    $X_k X_(k + 1), " if " j = 2 k$,
  ),
  [#qtd-table-parity()],

  [global parity operator],
  [$hat(P)_n = product_(k=1)^n (i gamma_(2 k - 1) gamma_(2 k))$],
  [$product_(k=1)^n Z_k$],
  [#qtd-table-global-parity()],

  [ket vacuum],
  [$| "vac" chevron.r$],
  [$|0 chevron.r^times n$],
  [#qtd-table-ket-vac()],

  [ket basis state],
  [$(c_1^dagger)^(p_1) (c_2^dagger)^(p_2) dots.c (c_n^dagger)^(p_n) | "vac" chevron.r$],
  [$|p_1, p_2, dots.c, p_n chevron.r$],
  [#qtd-table-ket-state()],

  [bra vacuum],
  [$chevron.l "vac" |$],
  [$chevron.l 0|^times n$],
  [#qtd-table-bra-vac()],

  [bra basis state],
  [$chevron.l "vac" | (c_n)^(p_n) dots.c (c_2)^(p_2) (c_1)^(p_1)$],
  [$chevron.l p_1, p_2, dots.c, p_n |$],
  [#qtd-table-bra-state()],

  [pair-creation],
  [$cal(F)_(n,j): cal(H)_(n - 1) -> cal(H)_n$],
  [$F_(n,j): H_(n - 1) -> H_n$],
  [#qtd-table-pair-creation()],

  [pair-annihilation],
  [$cal(F)_(n,j)^dagger: cal(H)_n -> cal(H)_(n - 1)$],
  [$F_(n,j)^dagger: H_n -> H_(n - 1)$],
  [#qtd-table-pair-annihilation()],

  [positive braid],
  [$e^(-i pi / 8) / sqrt(2) (1 + i gamma_j gamma_(j + 1))$],
  cases(
    $e^(-i pi / 8) e^(i pi Z_k / 4), " if " j = 2 k - 1$,
    $e^(-i pi / 8) e^(i pi X_k X_(k + 1) / 4), " if " j = 2 k$,
  ),
  [#qtd-table-positive-braid()],

  [negative braid],
  [$e^(i pi / 8) / sqrt(2) (1 - i gamma_j gamma_(j + 1))$],
  cases(
    $e^(i pi / 8) e^(-i pi Z_k / 4), " if " j = 2 k - 1$,
    $e^(i pi / 8) e^(-i pi X_k X_(k + 1) / 4), " if " j = 2 k$,
  ),
  [#qtd-table-negative-braid()],

  [scattering],
  [$(1 + e^(i theta)) / 2 + (1 - e^(i theta)) / 2 i gamma_j gamma_(j + 1)$],
  cases(
    $e^(i theta / 2) e^(-i theta Z_k / 2), " if " j = 2 k - 1$,
    $e^(i theta / 2) e^(-i theta X_k X_(k + 1) / 2), " if " j = 2 k$,
  ),
  [#qtd-table-scattering()],
)

#v(0.5em)

Reusable plotters include `qtd-table-identity`, `qtd-table-majorana`, `qtd-table-parity`,
`qtd-table-ket-state`, `qtd-table-positive-braid`, and the other `qtd-table-*` entries used above.
