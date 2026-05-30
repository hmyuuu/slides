#import "@preview/cetz:0.5.2": canvas, draw

// dot-based 2D Quon plotting helpers for diagrams with dots instead of index labels

#let qtd-blue = rgb("#0000ff")
#let qtd-cyan = rgb("#008c95")
#let qtd-fill = rgb("#eaf7fa")
#let qtd-gray = rgb("#777777")
#let qtd-cap = rgb("#bebebe")
#let qtd-red = rgb("#ff0000")
#let qtd-orange = rgb("#ffa500")
#let ink = rgb("#202124")

#let _stroke(paint: ink, thickness: 0.7pt, dashed: false) = if dashed {
  (paint: paint, thickness: thickness, dash: "dashed")
} else {
  (paint: paint, thickness: thickness)
}

#let _wire(a, b, paint: ink, thickness: 0.7pt, dashed: false, mark: none) = {
  draw.line(a, b, stroke: _stroke(paint: paint, thickness: thickness, dashed: dashed), mark: mark)
}

#let _bezier(a, b, c, d, paint: ink, thickness: 0.7pt, dashed: false) = {
  draw.bezier(a, b, c, d, stroke: _stroke(paint: paint, thickness: thickness, dashed: dashed))
}

#let _dot(pos, radius: 0.055, fill: black) = {
  draw.circle(pos, radius: radius, fill: fill, stroke: _stroke(paint: black, thickness: 0.35pt))
}

#let _open-dot(pos, radius: 0.065) = {
  draw.circle(pos, radius: radius, fill: white, stroke: _stroke(paint: ink, thickness: 0.45pt))
}

#let _label(pos, body, anchor: "center") = {
  draw.content(pos, [#body], anchor: anchor)
}

#let _table-line(x, y0: 0, y1: 0.8) = {
  _wire((x, y0), (x, y1), paint: black, thickness: 0.65pt)
}

#let _table-dot(x, y) = {
  draw.circle((x, y), radius: 0.035, fill: black, stroke: none)
}

#let _table-label(x, body, y: -0.2) = {
  draw.content((x, y), text(size: 7pt)[#body], anchor: "center")
}

#let _table-dots(pos) = {
  draw.content(pos, $dots.c$, anchor: "center")
}

#let _table-cap(x, y: 0) = {
  _bezier((x, y), (x + 0.6, y), (x + 0.05, y + 0.34), (x + 0.55, y + 0.34), paint: black, thickness: 0.65pt)
}

#let _table-cup(x, y: 0) = {
  _bezier((x, y), (x + 0.6, y), (x + 0.05, y - 0.34), (x + 0.55, y - 0.34), paint: black, thickness: 0.65pt)
}

#let qtd-table-identity(length: 9mm) = canvas(length: length, {
  for x in (-1.2, -0.8, 0.8, 1.2) { _table-line(x) }
  _table-dots((0.05, 0.4))
  _table-label(-1.2, $1$)
  _table-label(-0.8, $2$)
  _table-label(0.05, $dots.c$)
  _table-label(1.2, $2 n$)
})

#let qtd-table-majorana(length: 9mm) = canvas(length: length, {
  for x in (-1.2, -0.4, 0, 0.4, 1.2) { _table-line(x) }
  _table-dots((-0.75, 0.4))
  _table-dots((0.85, 0.4))
  _table-dot(0, 0.4)
  _table-label(-1.2, $1$)
  _table-label(-0.6, $dots.c$)
  _table-label(0, $j$)
  _table-label(0.6, $dots.c$)
  _table-label(1.2, $2 n$)
})

#let qtd-table-parity(length: 9mm) = canvas(length: length, {
  for x in (-1.2, -0.4, 0, 0.6, 1, 1.8) { _table-line(x) }
  _table-dots((-0.75, 0.4))
  _table-dots((1.45, 0.4))
  _table-dot(0, 0.4)
  _table-dot(0.6, 0.4)
  _table-label(-1.2, $1$)
  _table-label(-0.6, $dots.c$)
  _table-label(0, $j$)
  _table-label(0.6, $j + 1$)
  _table-label(1.3, $dots.c$)
  _table-label(1.8, $2 n$)
})

#let qtd-table-global-parity(length: 9mm) = canvas(length: length, {
  for x in (-1.2, -0.8, -0.4, 0, 1.4, 1.8) {
    _table-line(x)
    _table-dot(x, 0.4)
  }
  _table-dots((0.75, 0.4))
  _table-label(-1.2, $1$)
  _table-label(-0.8, $2$)
  _table-label(-0.4, $3$)
  _table-label(0, $4$)
  _table-label(0.75, $dots.c$)
  _table-label(1.8, $2 n$)
})

#let qtd-table-ket-vac(length: 9mm) = canvas(length: length, {
  _label((-0.45, 0.1), $2^(-n / 4)$)
  for x in (0.2, 1.0, 2.25) { _table-cap(x) }
  _table-dots((1.95, 0.1))
})

#let qtd-table-ket-state(length: 9mm) = canvas(length: length, {
  _label((-0.82, -0.16), $2^(-n / 4)$)
  for x in (0.2, 1.0, 2.25) { _table-cap(x) }
  for x in (0.2, 0.8, 1.0, 1.6, 2.25, 2.85) { _table-line(x, y0: 0, y1: -0.4) }
  _table-dot(0.2, -0.25)
  _table-dot(1.0, -0.15)
  _table-dot(2.25, -0.05)
  draw.content((0.42, -0.28), text(size: 7pt)[$p_1$], anchor: "center")
  draw.content((1.22, -0.18), text(size: 7pt)[$p_2$], anchor: "center")
  draw.content((2.50, -0.08), text(size: 7pt)[$p_n$], anchor: "center")
  _table-dots((1.95, -0.28))
})

#let qtd-table-bra-vac(length: 9mm) = canvas(length: length, {
  _label((-0.45, -0.1), $2^(-n / 4)$)
  for x in (0.2, 1.0, 2.25) { _table-cup(x) }
  _table-dots((1.95, -0.1))
})

#let qtd-table-bra-state(length: 9mm) = canvas(length: length, {
  _label((-0.82, -0.22), $2^(-n / 4)$)
  for x in (0.2, 1.0, 2.25) { _table-cup(x, y: -0.4) }
  for x in (0.2, 0.8, 1.0, 1.6, 2.25, 2.85) { _table-line(x, y0: 0, y1: -0.4) }
  _table-dot(0.2, -0.15)
  _table-dot(1.0, -0.25)
  _table-dot(2.25, -0.35)
  draw.content((0.42, -0.12), text(size: 7pt)[$p_1$], anchor: "center")
  draw.content((1.22, -0.22), text(size: 7pt)[$p_2$], anchor: "center")
  draw.content((2.50, -0.32), text(size: 7pt)[$p_n$], anchor: "center")
  _table-dots((1.95, -0.08))
})

#let qtd-table-pair-creation(length: 9mm) = canvas(length: length, {
  for x in (-1.2, -0.9, -0.1, 1.1, 1.9) { _table-line(x) }
  _table-cap(0.2)
  _table-dots((-0.475, 0.4))
  _table-dots((1.525, 0.4))
  _table-label(-1.2, $1$)
  _table-label(-0.9, $2$)
  _table-label(0.2, $j$)
  _table-label(0.8, $j + 1$)
  _table-label(1.9, $2 n$)
})

#let qtd-table-pair-annihilation(length: 9mm) = canvas(length: length, {
  for x in (-1.2, -0.9, -0.1, 1.1, 1.9) { _table-line(x) }
  _table-cup(0.2, y: 0.8)
  _table-dots((-0.475, 0.4))
  _table-dots((1.525, 0.4))
  _table-label(-1.2, $1$, y: 1.0)
  _table-label(-0.9, $2$, y: 1.0)
  _table-label(0.2, $j$, y: 1.0)
  _table-label(0.8, $j + 1$, y: 1.0)
  _table-label(1.9, $2 n$, y: 1.0)
})

#let qtd-table-positive-braid(length: 9mm) = canvas(length: length, {
  for x in (-1, -0.3, 1.1, 1.8) { _table-line(x) }
  _wire((0, 0), (0.8, 0.8), paint: black, thickness: 0.65pt)
  _wire((0, 0.8), (0.8, 0), paint: white, thickness: 3pt)
  _wire((0, 0.8), (0.3, 0.5), paint: black, thickness: 0.65pt)
  _wire((0.8, 0), (0.5, 0.3), paint: black, thickness: 0.65pt)
  _table-dots((-0.65, 0.4))
  _table-dots((1.5, 0.4))
  _table-label(-1, $1$)
  _table-label(-0.5, $dots.c$)
  _table-label(0, $j$)
  _table-label(0.8, $j + 1$)
  _table-label(1.4, $dots.c$)
  _table-label(1.8, $2 n$)
})

#let qtd-table-negative-braid(length: 9mm) = canvas(length: length, {
  for x in (-1, -0.3, 1.1, 1.8) { _table-line(x) }
  _wire((0.8, 0), (0, 0.8), paint: black, thickness: 0.65pt)
  _wire((0, 0), (0.8, 0.8), paint: white, thickness: 3pt)
  _wire((0, 0), (0.3, 0.3), paint: black, thickness: 0.65pt)
  _wire((0.5, 0.5), (0.8, 0.8), paint: black, thickness: 0.65pt)
  _table-dots((-0.65, 0.4))
  _table-dots((1.5, 0.4))
  _table-label(-1, $1$)
  _table-label(-0.5, $dots.c$)
  _table-label(0, $j$)
  _table-label(0.8, $j + 1$)
  _table-label(1.4, $dots.c$)
  _table-label(1.8, $2 n$)
})

#let qtd-table-scattering(length: 9mm) = canvas(length: length, {
  for x in (-1, -0.3, 1.1, 1.8) { _table-line(x) }
  _wire((0, 0), (0.2, 0.2), paint: black, thickness: 0.65pt)
  _wire((0.6, 0.6), (0.8, 0.8), paint: black, thickness: 0.65pt)
  _wire((0.8, 0), (0.6, 0.2), paint: black, thickness: 0.65pt)
  _wire((0.2, 0.6), (0, 0.8), paint: black, thickness: 0.65pt)
  draw.circle((0.4, 0.4), radius: 0.285, fill: white, stroke: _stroke(paint: black, thickness: 0.65pt))
  draw.content((0.4, 0.4), text(size: 6.5pt)[$theta_(arrow.t.b)$], anchor: "center")
  _table-dots((-0.65, 0.4))
  _table-dots((1.5, 0.4))
  _table-label(-1, $1$)
  _table-label(-0.5, $dots.c$)
  _table-label(0, $j$)
  _table-label(0.8, $j + 1$)
  _table-label(1.4, $dots.c$)
  _table-label(1.8, $2 n$)
})

#let _frame(a, b, time: true) = {
  draw.rect(a, b, fill: qtd-fill, stroke: _stroke(paint: qtd-cyan, thickness: 0.65pt, dashed: true))
  if time {
    _label((a.at(0) + 0.22, b.at(1) - 0.22), [↓])
  }
}

#let _basis-at(x, y, bit: 0) = {
  draw.circle((x, y + 0.2), radius: (0.78, 0.33), fill: qtd-cap, stroke: none)
  _bezier((x - 0.75, y), (x + 0.75, y), (x - 0.68, y + 0.72), (x + 0.68, y + 0.72), paint: qtd-blue, thickness: 1pt)
  _bezier((x - 0.55, y), (x + 0.55, y), (x - 0.42, y + 0.47), (x + 0.42, y + 0.47), thickness: 0.7pt)
  _bezier((x - 0.32, y), (x + 0.32, y), (x - 0.25, y + 0.27), (x + 0.25, y + 0.27), thickness: 0.7pt)
  _wire((x, y + 0.68), (x, y + 1.38), paint: qtd-gray, thickness: 3pt)
  for dx in (-0.45, -0.15, 0.15, 0.45) {
    _wire((x + dx, y), (x + dx, y - 0.38))
  }
  _wire((x, y), (x + 0.56, y))
  if bit == 1 {
    _dot((x - 0.45, y + 0.08))
    _dot((x - 0.15, y + 0.26))
  } else {
    _open-dot((x - 0.45, y + 0.08))
    _open-dot((x - 0.15, y + 0.26))
  }
  _open-dot((x + 0.24, y + 0.02))
  _open-dot((x + 0.46, y + 0.02))
}

#let qtd-basis-encoder(bit: 0, length: 7mm) = canvas(length: length, {
  _basis-at(0, 0, bit: bit)
})

#let qtd-basis-dictionary(length: 6.5mm) = canvas(length: length, {
  _label((-0.65, 0.65), $j = 0$)
  _basis-at(0.55, 0, bit: 0)
  _label((2.0, 0.65), $j = 1$)
  _basis-at(3.2, 0, bit: 1)
})

#let qtd-majorana-dot-dictionary(length: 7mm) = canvas(length: length, {
  for x in (0, 0.3, 0.6, 1.2, 1.5, 1.8, 2.4, 2.7, 3.0, 3.3) {
    _wire((x, 0), (x, 1.1))
  }
  _dot((0.6, 0.55))
  _dot((1.2, 0.55))
  _dot((1.8, 0.55))
  for x in (2.4, 2.7, 3.0, 3.3) { _dot((x, 0.55)) }
  _label((0.3, -0.28), $gamma_j$)
  _label((1.5, -0.28), $i gamma_j gamma_(j+1)$)
  _label((2.85, -0.28), $hat(P)$)
})

#let qtd-pair-dots-to-braid(length: 6.5mm) = canvas(length: length, {
  for x in (0, 0.35, 1.05, 1.4) { _wire((x, 0), (x, 1.15)) }
  _dot((0, 0.58))
  _dot((1.4, 0.58))
  _label((0.7, 0.58), $dots.c$)
  _label((1.85, 0.58), $=$)
  for x in (2.3, 2.65, 3.35) { _wire((x, 0), (x, 1.15)) }
  _bezier((3.7, 0), (3.7, 1.15), (3.25, 0.25), (2.45, 0.9))
  _dot((2.3, 0.58))
  _dot((2.1, 0.58))
  _label((3.0, 0.58), $dots.c$)
  _label((4.15, 0.58), [~])
  for x in (4.7, 5.05, 5.75) { _wire((x, 0), (x, 1.15)) }
  _bezier((6.1, 0), (6.1, 1.15), (5.55, 0.42), (4.95, 0.72))
})

#let qtd-one-leg-zero(length: 7mm) = canvas(length: length, {
  _frame((-0.95, -0.55), (0.95, 1.55))
  draw.circle((0, 0.2), radius: (0.72, 0.34), fill: qtd-fill, stroke: none)
  _bezier((-0.72, 0), (0.72, 0), (-0.62, 0.7), (0.62, 0.7), paint: qtd-blue, thickness: 1pt)
  _bezier((-0.48, 0), (0.48, 0), (-0.38, 0.46), (0.38, 0.46), paint: qtd-red, thickness: 0.8pt)
  _bezier((-0.28, 0), (0.28, 0), (-0.22, 0.26), (0.22, 0.26))
  _basis-at(0, 0, bit: 0)
})

#let _two-leg-base(bit: 0, crossed: false, scatter: none) = {
  _frame((-0.95, -0.85), (0.95, 2.05))
  draw.rect((-0.7, 0), (0.7, 1.2), fill: qtd-fill, stroke: none)
  _wire((-0.7, 0), (-0.7, 1.2), paint: qtd-blue, thickness: 1pt)
  _wire((0.7, 0), (0.7, 1.2), paint: qtd-blue, thickness: 1pt)
  _bezier((-0.7, 1.2), (0.7, 1.2), (-0.55, 1.55), (0.55, 1.55), paint: qtd-blue, thickness: 1pt)
  _bezier((0.7, 0), (-0.7, 0), (0.55, -0.35), (-0.55, -0.35), paint: qtd-blue, thickness: 1pt)
  if crossed {
    _wire((-0.5, 0), (0.5, 1.2), paint: qtd-red, thickness: 0.8pt)
    _wire((0.5, 0), (-0.5, 1.2), paint: qtd-red, thickness: 0.8pt)
    _bezier((-0.25, 0), (0.25, 1.2), (-0.05, 0.55), (0.05, 0.65))
    _bezier((0.25, 0), (-0.25, 1.2), (0.05, 0.55), (-0.05, 0.65))
  } else {
    _wire((-0.5, 0), (-0.5, 1.2), paint: qtd-red, thickness: 0.8pt)
    _wire((0.5, 0), (0.5, 1.2), paint: qtd-red, thickness: 0.8pt)
    _wire((-0.25, 0), (-0.25, 1.2))
    _wire((0.25, 0), (0.25, 1.2))
  }
  if scatter != none {
    draw.circle((0, 0.62), radius: 0.23, fill: white, stroke: _stroke())
    _label((0, 0.62), scatter)
  }
  _basis-at(0, 1.2, bit: bit)
  _basis-at(0, -0.05, bit: bit)
}

#let qtd-two-leg-identity(length: 7mm) = canvas(length: length, { _two-leg-base() })
#let qtd-two-leg-x(length: 7mm) = canvas(length: length, { _two-leg-base(bit: 1, crossed: true) })
#let qtd-two-leg-z-rotation(theta: $theta$, length: 7mm) = canvas(length: length, { _two-leg-base(bit: 1, scatter: theta) })

#let qtd-parity-tensor(length: 6.5mm) = canvas(length: length, {
  _frame((-1.25, -0.9), (1.55, 2.0))
  _wire((-0.55, 0), (0, 1.05), paint: qtd-blue, thickness: 1pt)
  _wire((0, 1.05), (0.95, 0), paint: qtd-blue, thickness: 1pt)
  _bezier((-0.2, 0), (0.3, 0), (-0.1, 0.22), (0.2, 0.22), paint: qtd-blue, thickness: 1pt)
  _bezier((-0.36, 0), (0.3, 1.05), (-0.1, 0.45), (0.15, 0.65), paint: qtd-red, thickness: 0.8pt)
  _bezier((0.78, 0), (0.08, 1.05), (0.52, 0.45), (0.25, 0.65), paint: qtd-red, thickness: 0.8pt)
  _bezier((-0.05, 0), (0.78, 0), (0.25, -0.25), (0.55, -0.25), paint: qtd-red, thickness: 0.8pt)
  draw.circle((0.18, 0.5), radius: 0.18, fill: white, stroke: _stroke(paint: qtd-gray))
  _label((0.18, 0.5), $P$)
  _basis-at(0.18, 1.05, bit: 0)
  _wire((-0.55, 0), (-0.95, -0.45), paint: qtd-gray, thickness: 3pt)
  _wire((0.95, 0), (1.35, -0.45), paint: qtd-gray, thickness: 3pt)
  _dot((-0.55, 0))
  _dot((0.95, 0))
})

#let qtd-planar-tensor(label: $g$, length: 7mm) = canvas(length: length, {
  _frame((-1.55, -0.85), (1.55, 1.4))
  draw.rect((-0.85, 0.15), (0.85, 0.78), fill: rgb("#d4d4d4"), stroke: _stroke(paint: qtd-gray, thickness: 0.7pt))
  _label((0, 0.47), label)
  for x in (-0.55, 0.55) {
    _wire((x, 0.78), (x, 1.22), paint: qtd-gray, thickness: 3pt)
    _wire((x, 0.15), (x, -0.3), paint: qtd-gray, thickness: 3pt)
    _dot((x, 0.78))
    _dot((x, 0.15))
  }
  _wire((-1.1, -0.05), (-1.1, 1.0), paint: qtd-blue, thickness: 1pt)
  _wire((-1.1, 1.0), (1.1, 1.0), paint: qtd-blue, thickness: 1pt)
  _wire((1.1, 1.0), (1.1, -0.05), paint: qtd-blue, thickness: 1pt)
})

#let qtd-leg-bending(length: 6.5mm) = canvas(length: length, {
  _frame((-0.75, -0.55), (0.75, 1.45), time: false)
  draw.rect((-0.35, 0.1), (0.35, 0.55), fill: rgb("#d4d4d4"), stroke: _stroke(paint: qtd-gray))
  _label((0, 0.33), $f$)
  _wire((0, 0.55), (0, 1.15), paint: qtd-gray, thickness: 3pt)
  _dot((0, 0.55))
  _label((1.05, 0.48), $=$)
  _frame((1.35, -0.55), (2.85, 1.45), time: false)
  draw.rect((1.75, 0.1), (2.45, 0.55), fill: rgb("#d4d4d4"), stroke: _stroke(paint: qtd-gray))
  _label((2.1, 0.33), $f$)
  _bezier((2.1, 0.55), (2.55, 0.25), (2.1, 1.05), (2.55, 1.05), paint: qtd-gray, thickness: 3pt)
  _dot((2.1, 0.55))
})

#let qtd-tensor-contraction(length: 6.5mm) = canvas(length: length, {
  draw.rect((-1.3, -0.55), (-0.15, 0.55), fill: rgb("#d4d4d4"), stroke: _stroke(paint: qtd-gray))
  draw.rect((0.75, -0.55), (1.9, 0.55), fill: rgb("#d4d4d4"), stroke: _stroke(paint: qtd-gray))
  _label((-0.72, 0), $A$)
  _label((1.32, 0), $B$)
  _wire((-0.15, 0), (0.75, 0), paint: qtd-gray, thickness: 3pt)
  _dot((-0.15, 0))
  _dot((0.75, 0))
  _label((2.45, 0), [→])
  _frame((3.0, -0.8), (5.6, 1.05))
  draw.rect((3.45, -0.25), (5.15, 0.45), fill: rgb("#d4d4d4"), stroke: _stroke(paint: qtd-gray))
  _label((4.3, 0.1), $A B$)
  draw.circle((4.3, -0.35), radius: 0.28, fill: white, stroke: _stroke(paint: qtd-blue, thickness: 1pt))
  _bezier((4.02, -0.35), (4.58, -0.35), (4.05, -0.05), (4.55, -0.05), paint: qtd-red, thickness: 0.8pt)
})

#let qtd-punctured-matchgate(length: 6.5mm) = canvas(length: length, {
  _frame((-1.4, -0.9), (1.4, 1.45))
  draw.rect((-1.05, -0.55), (1.05, 1.05), fill: qtd-fill, stroke: _stroke(paint: qtd-blue, thickness: 1pt))
  draw.circle((-0.18, 0.25), radius: 0.3, fill: white, stroke: _stroke(paint: qtd-blue, thickness: 1pt))
  _wire((-0.82, -0.55), (-0.82, 1.05), paint: qtd-red, thickness: 0.8pt)
  _wire((0.82, -0.55), (0.82, 1.05), paint: qtd-red, thickness: 0.8pt)
  _bezier((-0.42, -0.55), (0.58, 1.05), (-0.1, 0.05), (0.2, 0.4))
  _bezier((0.52, -0.55), (-0.58, 1.05), (0.1, 0.05), (-0.2, 0.4))
  _dot((-0.42, -0.25))
  _dot((0.58, 0.75))
})

#let qtd-time-direction-dots(length: 6.5mm) = canvas(length: length, {
  _bezier((-0.35, 0.2), (0.35, 0.2), (-0.7, 0.85), (0.7, 0.85))
  _bezier((0.35, 0.2), (-0.35, 0.2), (0.7, -0.45), (-0.7, -0.45))
  _dot((-0.32, 0.35))
  _dot((0.32, 0.35))
  _wire((0.8, 0.85), (0.8, 0.25), paint: qtd-blue, thickness: 1pt)
  _label((1.25, 0.2), $!=$)
  _bezier((1.85, 0.7), (2.45, -0.25), (1.5, 1.05), (2.85, 0.35))
  _bezier((2.45, -0.25), (1.85, 0.7), (2.75, -0.7), (1.5, -0.1))
  _dot((1.78, 0.57))
  _dot((2.22, 0.35))
  _wire((3.0, 0.9), (3.0, 0.3), paint: qtd-blue, thickness: 1pt)
})

#let _error-dot(pos, radius: 0.07) = {
  draw.circle(pos, radius: radius, fill: qtd-red, stroke: _stroke(paint: qtd-red, thickness: 0.4pt))
}

#let _syndrome-dot(pos, radius: 0.1) = {
  draw.circle(pos, radius: radius, fill: white, stroke: _stroke(paint: qtd-blue, thickness: 0.85pt))
}

#let _tiny(pos, body, anchor: "center") = {
  draw.content(pos, text(size: 7pt)[#body], anchor: anchor)
}

#let qtd-noisy-circuit-slice(length: 8.5mm) = canvas(length: length, {
  _frame((-0.45, -0.42), (5.8, 3.1))
  _wire((-0.2, 2.85), (-0.2, 2.25), paint: qtd-blue, thickness: 1pt)
  _tiny((0.18, 2.82), [time])
  for pair in ((0, $1$), (1, $2$), (2, $j$), (3, $j + 1$), (4.2, $2 n - 1$), (5.3, $2 n$)) {
    let x = pair.at(0)
    _wire((x, 0), (x, 2.55))
    _tiny((x, -0.25), pair.at(1))
  }
  for y in (0.65, 1.55, 2.25) {
    _wire((-0.1, y), (5.45, y), paint: qtd-gray, thickness: 0.55pt, dashed: true)
  }
  _wire((2, 1.02), (3, 1.78), paint: black, thickness: 0.65pt)
  _wire((2, 1.78), (3, 1.02), paint: white, thickness: 3pt)
  _wire((2, 1.78), (2.33, 1.53), paint: black, thickness: 0.65pt)
  _wire((2.67, 1.27), (3, 1.02), paint: black, thickness: 0.65pt)
  draw.circle((2.5, 1.4), radius: 0.18, fill: white, stroke: _stroke(paint: black, thickness: 0.65pt))
  _tiny((2.5, 1.4), $G$)
  _error-dot((1, 0.95))
  _error-dot((4.2, 2.06))
  _syndrome-dot((1.5, 0.65))
  _syndrome-dot((4.78, 2.25))
  _tiny((1.5, 0.37), $s_1$)
  _tiny((4.78, 2.52), $s_2$)
  draw.rect((4.42, 0.75), (5.22, 1.08), fill: white, stroke: _stroke(paint: qtd-gray, thickness: 0.55pt))
  _tiny((4.82, 0.92), [noise])
})

#let qtd-syndrome-extraction(length: 8.5mm) = canvas(length: length, {
  _frame((-0.55, -0.45), (5.55, 3.0))
  _wire((-0.28, 2.75), (-0.28, 2.15), paint: qtd-blue, thickness: 1pt)
  _tiny((0.15, 2.74), [time])
  for pair in ((0.45, $d_1$), (1.25, $d_2$), (2.05, $d_3$), (2.85, $d_4$)) {
    let x = pair.at(0)
    _wire((x, 0), (x, 2.55))
    _tiny((x, -0.25), pair.at(1))
  }
  draw.rect((0.12, 0.9), (3.2, 1.72), fill: qtd-fill, stroke: _stroke(paint: qtd-gray, thickness: 0.55pt))
  _tiny((1.66, 1.31), $S_Z = Z_1 Z_2 Z_3 Z_4$)
  _error-dot((1.25, 1.31))
  _tiny((1.42, 1.76), [data fault], anchor: "west")
  _wire((3.2, 1.31), (4.05, 1.31), paint: qtd-gray, thickness: 0.55pt, dashed: true)
  _syndrome-dot((4.25, 1.31))
  _tiny((4.45, 1.31), $m = 1$, anchor: "west")
  _tiny((4.05, 0.72), [readout defect], anchor: "west")
})

#let qtd-paper-vgqec-overview(width: 100%) = image("paper/513code.pdf", width: width)
#let qtd-paper-five-qubit-encoding-circuit(width: 100%) = image("paper/513encode_circuit.pdf", width: width)

#let _code-disc(name, pos) = {
  draw.circle(pos, radius: 0.31, fill: white, stroke: _stroke(paint: qtd-blue, thickness: 0.4pt))
  draw.content(pos, text(size: 10pt)[#name], anchor: "center")
}

#let _open-charge(pos) = {
  draw.circle(pos, radius: 0.055, fill: white, stroke: _stroke(paint: ink, thickness: 0.45pt))
}

#let _param-square(pos, body, label-pos) = {
  draw.rect((pos.at(0) - 0.035, pos.at(1) - 0.035), (pos.at(0) + 0.035, pos.at(1) + 0.035), fill: qtd-red, stroke: none)
  draw.content(label-pos, text(size: 8pt)[#body], anchor: "center")
}

#let _p3q1 = (0.5, 0.866)
#let _p3q2 = (-1, 0)
#let _p3q3 = (0.5, -0.866)

#let _paper-three-vertices() = {
  _code-disc($2$, _p3q2)
  _code-disc($1$, _p3q1)
  _code-disc($3$, _p3q3)
}

#let _paper-three-arrows() = {
  let tip = (end: ">", scale: 0.32)
  _wire((-1.3, 0), (-1.3, 0.1), paint: qtd-blue, thickness: 1pt, mark: tip)
  _wire((0.8, 0.866), (0.8, 0.766), paint: qtd-blue, thickness: 1pt, mark: tip)
  _wire((0.8, -0.866), (0.8, -0.966), paint: qtd-blue, thickness: 1pt, mark: tip)
}

#let _paper-three-edges() = {
  _bezier((-1, 0.3158), (0.2264, 1.0239), (-1, 0.8695), (-0.2530, 1.3008), thickness: 0.4pt)
  _bezier((-0.8421, 0.2735), (0.1841, 0.8660), (-0.6104, 0.6748), (-0.2791, 0.8660), thickness: 0.4pt)
  _bezier((-1, -0.3158), (0.2264, -1.0239), (-1, -0.8695), (-0.2530, -1.3008), thickness: 0.4pt)
  _bezier((-0.8421, -0.2735), (0.1841, -0.8660), (-0.6104, -0.6748), (-0.2791, -0.8660), thickness: 0.4pt)
  _bezier((0.7735, 0.7080), (0.7735, -0.7080), (1.2519, 0.4320), (1.2519, -0.4320), thickness: 0.4pt)
  _bezier((0.6579, 0.5926), (0.6579, -0.5926), (0.8890, 0.1922), (0.8890, -0.1922), thickness: 0.4pt)
}

#let _paper-three-vgqec-edges() = {
  _bezier((-1, 0.3158), (0.2264, 1.0239), (-1, 0.8695), (-0.2530, 1.3008), thickness: 0.4pt)
  _bezier((-0.8421, -0.2735), (0.1841, -0.8660), (-0.6104, -0.6748), (-0.2791, -0.8660), thickness: 0.4pt)
  _bezier((0.7735, 0.7080), (0.7735, -0.7080), (1.2519, 0.4320), (1.2519, -0.4320), thickness: 0.4pt)
  _bezier((-1, -0.3158), (0.2264, -1.0239), (-1, -0.8695), (-0.2530, -1.3008), thickness: 0.4pt)
  _open-charge((1.125, 0))
  _open-charge((0.55, 0.35))
  let x = (0.083, 0.216)
  _bezier((-0.8421, 0.2735), x, (-0.6610, 0.5871), (-0.2669, 0.1223), thickness: 0.4pt)
  _bezier(x, (0.6579, 0.5926), (0.3430, 0.2858), (0.7925, 0.3593), thickness: 0.4pt)
  _bezier((0.1841, 0.8660), x, (-0.0733, 0.8660), (0.0163, 0.4649), thickness: 0.4pt)
  _bezier(x, (0.6579, -0.5926), (0.1833, -0.1585), (0.8518, -0.2568), thickness: 0.4pt)
  _param-square(x, $alpha$, (-0.32, 0.46))
}

#let _f1 = (1.9, 0.94)
#let _f2 = (0.81, 0.56)
#let _f3 = (0.81, -0.56)
#let _f4 = (1.9, -0.94)
#let _f5 = (2.6, 0)

#let _paper-five-vertices() = {
  _code-disc($1$, _f1)
  _code-disc($2$, _f2)
  _code-disc($3$, _f3)
  _code-disc($4$, _f4)
  _code-disc($5$, _f5)
}

#let _paper-five-arrows() = {
  let tip = (end: ">", scale: 0.32)
  _wire((1.9, 1.25), (1.91, 1.25), paint: qtd-blue, thickness: 1pt, mark: tip)
  _wire((1.91, -1.25), (1.9, -1.25), paint: qtd-blue, thickness: 1pt, mark: tip)
  _wire((2.9, 0), (2.9, -0.01), paint: qtd-blue, thickness: 1pt, mark: tip)
  _wire((0.6, 0.8), (0.61, 0.81), paint: qtd-blue, thickness: 1pt, mark: tip)
  _wire((0.6, -0.8), (0.59, -0.79), paint: qtd-blue, thickness: 1pt, mark: tip)
}

#let _paper-five-edges(split: true) = {
  _wire(_f1, _f2, thickness: 0.4pt)
  _wire(_f2, _f3, thickness: 0.4pt)
  _wire(_f3, _f4, thickness: 0.4pt)
  _wire(_f4, _f5, thickness: 0.4pt)
  _wire(_f5, _f1, thickness: 0.4pt)
  if split {
    _wire(_f1, (1.25, 0.05), thickness: 0.4pt)
    _wire((1.18, -0.05), _f3, thickness: 0.4pt)
    _wire(_f1, (1.89, 0.28), thickness: 0.4pt)
    _wire((1.89, 0.15), _f4, thickness: 0.4pt)
    _wire(_f2, (1.45, -0.3), thickness: 0.4pt)
    _wire((1.5, -0.4), _f4, thickness: 0.4pt)
    _wire(_f2, (1.4, 0.36), thickness: 0.4pt)
    _wire((1.53, 0.33), _f5, thickness: 0.4pt)
    _wire(_f3, (1.83, -0.25), thickness: 0.4pt)
    _wire((1.95, -0.23), _f5, thickness: 0.4pt)
  } else {
    for pair in ((_f1, _f3), (_f1, _f4), (_f2, _f4), (_f2, _f5), (_f3, _f5)) {
      _wire(pair.at(0), pair.at(1), thickness: 0.4pt)
    }
  }
}

#let _paper-five-open-charges() = {
  for p in (
    (1.355, 0.75), (0.81, 0), (1.355, -0.75), (2.25, -0.47), (2.25, 0.47),
    (1.355, 0.19), (1.9, 0), (1.355, -0.19), (1.705, 0.28), (1.705, -0.28),
  ) { _open-charge(p) }
}

#let qtd-quon-basis-primer(length: 7.5mm) = canvas(length: length, {
  _tiny((-0.55, 1.25), $sqrt(2) |0 chevron.r_Z$)
  _table-cap(0.35, y: 0.95)
  _table-cap(1.25, y: 0.95)
  _tiny((-0.55, 0.15), $sqrt(2) |1 chevron.r_Z$)
  _table-cap(0.35, y: -0.15)
  _table-cap(1.25, y: -0.15)
  _dot((0.35, -0.15))
  _dot((1.95, -0.15))
  _tiny((2.55, 0.55), [charges encode #box($|1 chevron.r$)])
})

#let qtd-quon-crossing-primer(length: 7.5mm) = canvas(length: length, {
  _wire((0, 0), (0.8, 0.9), paint: black, thickness: 0.65pt)
  _wire((0, 0.9), (0.8, 0), paint: white, thickness: 3pt)
  _wire((0, 0.9), (0.28, 0.58), paint: black, thickness: 0.65pt)
  _wire((0.52, 0.32), (0.8, 0), paint: black, thickness: 0.65pt)
  _tiny((0.4, 0.45), $alpha$)
  _tiny((1.15, 0.45), $=$)
  _tiny((1.95, 0.45), $(1 + e^(i alpha)) / 2$)
  _wire((2.75, 0), (2.75, 0.9), paint: black, thickness: 0.65pt)
  _wire((3.15, 0), (3.15, 0.9), paint: black, thickness: 0.65pt)
  _tiny((3.62, 0.45), $+$)
  _tiny((4.38, 0.45), $(1 - e^(i alpha)) / 2$)
  _wire((5.15, 0), (5.15, 0.9), paint: black, thickness: 0.65pt)
  _wire((5.55, 0), (5.55, 0.9), paint: black, thickness: 0.65pt)
  _dot((5.15, 0.45))
  _dot((5.55, 0.45))
})

#let _three-code-base(charged: false, cycle: false, param: false) = {
  if cycle {
    _bezier((-1, 0.3158), (0.2264, 1.0239), (-1, 0.8695), (-0.2530, 1.3008), thickness: 0.4pt)
    _bezier((-0.8421, 0.2735), (0.1841, 0.8660), (-0.6104, 0.6748), (-0.2791, 0.8660), thickness: 0.4pt)
    _bezier((-1, -0.3158), (0.2264, -1.0239), (-1, -0.8695), (-0.2530, -1.3008), thickness: 0.4pt)
    _bezier((-0.8421, -0.2735), (0.1841, -0.8660), (-0.6104, -0.6748), (-0.2791, -0.8660), thickness: 0.4pt)
    _bezier((0.7735, 0.7080), (0.7735, -0.7080), (1.2519, 0.4320), (1.2519, -0.4320), paint: qtd-orange, thickness: 0.4pt)
    _bezier((0.6579, 0.5926), (0.6579, -0.5926), (0.8890, 0.1922), (0.8890, -0.1922), paint: qtd-orange, thickness: 0.4pt)
    for p in ((0.75, 0.4), (0.75, -0.4), (0.95, 0.55), (0.95, -0.55)) { _dot(p, radius: 0.05) }
  } else if param {
    _paper-three-vgqec-edges()
  } else {
    _paper-three-edges()
  }
  if charged {
    _dot((0.825, 0), radius: 0.055)
    _dot((1.125, 0), radius: 0.055)
  }
  _paper-three-vertices()
  _paper-three-arrows()
}

#let qtd-three-qubit-repetition-graph(length: 10mm) = canvas(length: length, {
  _three-code-base()
})

#let qtd-three-qubit-charged-graph(length: 10mm) = canvas(length: length, {
  _three-code-base(charged: true)
})

#let qtd-three-qubit-cycle-stabilizer(length: 10mm) = canvas(length: length, {
  _three-code-base(cycle: true)
})

#let qtd-three-qubit-vgqec-graph(length: 10mm) = canvas(length: length, {
  _three-code-base(param: true)
})

#let _five-code-base(cycle: false, param: false) = {
  if cycle {
    _wire(_f1, _f2, thickness: 0.4pt)
    _wire(_f2, _f3, thickness: 0.4pt)
    _wire(_f3, _f4, paint: qtd-orange, thickness: 0.4pt)
    _wire(_f4, _f5, thickness: 0.4pt)
    _wire(_f5, _f1, thickness: 0.4pt)
    _wire(_f1, (1.25, 0.05), thickness: 0.4pt)
    _wire((1.18, -0.05), _f3, thickness: 0.4pt)
    _wire(_f1, (1.89, 0.28), thickness: 0.4pt)
    _wire((1.89, 0.15), _f4, thickness: 0.4pt)
    _wire(_f2, (1.45, -0.3), paint: qtd-orange, thickness: 0.4pt)
    _wire((1.5, -0.4), _f4, paint: qtd-orange, thickness: 0.4pt)
    _wire(_f2, (1.4, 0.36), paint: qtd-orange, thickness: 0.4pt)
    _wire((1.53, 0.33), _f5, paint: qtd-orange, thickness: 0.4pt)
    _wire(_f3, (1.83, -0.25), paint: qtd-orange, thickness: 0.4pt)
    _wire((1.95, -0.23), _f5, paint: qtd-orange, thickness: 0.4pt)
    for p in ((1.2, 0.43), (1.05, 0.2), (1.2, -0.43), (1.2, -0.71), (1.5, -0.8), (1.65, -0.6), (2.2, 0.13), (2.2, -0.13)) {
      _dot(p, radius: 0.05)
    }
  } else if param {
    _paper-five-edges(split: false)
    _paper-five-open-charges()
    _param-square((1.4731, 0.3525), $alpha_1$, (1.24, 0.52))
    _param-square((1.2169, 0), $alpha_2$, (0.96, -0.16))
    _param-square((1.4731, -0.3525), $alpha_3$, (1.18, -0.50))
    _param-square((1.9, -0.219), $alpha_4$, (2.02, -0.06))
    _param-square((1.9, 0.219), $alpha_5$, (2.05, 0.40))
  } else {
    _paper-five-edges()
    _paper-five-open-charges()
  }
  _paper-five-vertices()
  _paper-five-arrows()
}

#let qtd-five-qubit-code-graph(length: 10mm) = canvas(length: length, {
  _five-code-base()
})

#let qtd-five-qubit-cycle-l-one(length: 10mm) = canvas(length: length, {
  _five-code-base(cycle: true)
})

#let qtd-five-qubit-vgqec-graph(length: 10mm) = canvas(length: length, {
  _five-code-base(param: true)
})

#let qtd-five-qubit-encoding-circuit(width: 100%, length: none) = image("paper/513encode_circuit.pdf", width: width)

#let qtd-repetition-code-timeline(length: 8.5mm) = canvas(length: length, {
  _frame((-0.55, -0.45), (3.95, 3.25))
  _wire((-0.28, 3.0), (-0.28, 2.35), paint: qtd-blue, thickness: 1pt)
  _tiny((0.1, 2.98), [cycles])
  for pair in ((0, $d_1$), (1.15, $d_2$), (2.3, $d_3$)) {
    let x = pair.at(0)
    _wire((x, 0), (x, 2.9))
    _tiny((x, -0.25), pair.at(1))
  }
  for pair in ((0.65, $r_1$), (1.35, $r_2$), (2.05, $r_3$), (2.75, $r_4$)) {
    let y = pair.at(0)
    _wire((-0.1, y), (2.85, y), paint: qtd-gray, thickness: 0.55pt, dashed: true)
    _tiny((3.25, y), pair.at(1))
  }
  _error-dot((1.15, 1.02))
  _wire((1.15, 1.02), (1.15, 1.72), paint: qtd-red, thickness: 0.82pt)
  _syndrome-dot((0.58, 0.65))
  _syndrome-dot((0.58, 1.35))
  _syndrome-dot((1.72, 1.35))
  _syndrome-dot((1.72, 2.05))
  _tiny((2.65, 1.68), [paired defects])
})

#let qtd-surface-code-patch(length: 7.3mm) = canvas(length: length, {
  _frame((-0.55, -0.55), (4.05, 4.15))
  for x in (0, 1, 2, 3) {
    _wire((x, 0), (x, 3), paint: qtd-gray, thickness: 0.55pt, dashed: true)
    _wire((0, x), (3, x), paint: qtd-gray, thickness: 0.55pt, dashed: true)
  }
  _wire((0, 1), (1, 1), paint: qtd-red, thickness: 0.82pt)
  _wire((1, 1), (2, 1), paint: qtd-red, thickness: 0.82pt)
  _wire((2, 1), (2, 2), paint: qtd-red, thickness: 0.82pt)
  for triple in (
    (0.5, 0.5, $Z$), (1.5, 0.5, $X$), (2.5, 0.5, $Z$),
    (0.5, 1.5, $X$), (1.5, 1.5, $Z$), (2.5, 1.5, $X$),
    (0.5, 2.5, $Z$), (1.5, 2.5, $X$), (2.5, 2.5, $Z$),
  ) {
    let x = triple.at(0)
    let y = triple.at(1)
    draw.rect((x - 0.18, y - 0.18), (x + 0.18, y + 0.18), fill: white, stroke: _stroke(paint: qtd-gray, thickness: 0.55pt))
    _tiny((x, y), triple.at(2))
  }
  for x in (0, 1, 2, 3) {
    for y in (0, 1, 2, 3) {
      _dot((x, y), radius: 0.055)
    }
  }
  _error-dot((1, 1))
  _error-dot((2, 1))
  _syndrome-dot((0.5, 1.5))
  _syndrome-dot((2.5, 2.5))
  _tiny((1.5, -0.35), [data Majoranas])
  _tiny((3.82, 3.68), [syndrome], anchor: "east")
})
