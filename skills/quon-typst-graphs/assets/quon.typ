#import "@preview/cetz:0.5.2": canvas, draw

#let quon-blue = rgb("#2f6fab")
#let quon-purple = rgb("#7a4fb3")
#let quon-red = rgb("#c84646")
#let quon-gray = rgb("#777777")
#let ink = rgb("#202124")

#let _stroke(paint: ink, thickness: 0.7pt, dashed: false) = if dashed {
  (paint: paint, thickness: thickness, dash: "dashed")
} else {
  (paint: paint, thickness: thickness)
}

#let _wire(a, b, paint: ink, thickness: 0.7pt) = {
  draw.line(a, b, stroke: _stroke(paint: paint, thickness: thickness))
}

#let _over-wire(a, b, paint: ink, thickness: 0.7pt) = {
  draw.line(a, b, stroke: _stroke(paint: white, thickness: thickness + 2.2pt))
  draw.line(a, b, stroke: _stroke(paint: paint, thickness: thickness))
}

#let _dash-wire(a, b, paint: ink, thickness: 0.7pt) = {
  draw.line(a, b, stroke: _stroke(paint: paint, thickness: thickness, dashed: true))
}

#let _label(pos, body, anchor: "center") = {
  draw.content(pos, [#body], anchor: anchor)
}

#let _dot(pos, fill: black, radius: 0.08) = {
  draw.circle(pos, radius: radius, fill: fill, stroke: _stroke())
}

#let _hemisphere(x, y, label: none, reflected: false) = {
  draw.circle((x + 1, y), radius: (1.05, 0.38), stroke: _stroke(paint: quon-blue, dashed: true))
  draw.bezier((x, y), (x + 2, y), (x + 0.15, y + 1.15), (x + 1.85, y + 1.15), stroke: _stroke(paint: quon-blue))
  draw.bezier((x, y), (x + 2, y), (x + 0.15, y - 1.15), (x + 1.85, y - 1.15), stroke: _stroke(paint: quon-blue, dashed: true))
  draw.rect((x + 0.28, y + 0.24), (x + 1.72, y + 0.92), stroke: _stroke(paint: quon-gray, dashed: true))
  for i in range(4) {
    let px = x + 0.45 + i * 0.37
    if reflected {
      _wire((px, y + 0.24), (px, y - 0.25))
    } else {
      _wire((px, y + 0.24), (px, y + 1.28))
    }
  }
  if label != none {
    _label((x + 1, y + 0.58), label)
  }
}

#let _latex-wl(a, b, paint: ink, thickness: 1.05pt, dashed: false, over: false) = {
  if over {
    draw.line(a, b, stroke: _stroke(paint: white, thickness: thickness + 2.2pt))
  }
  draw.line(a, b, stroke: _stroke(paint: paint, thickness: thickness, dashed: dashed))
}

#let _latex-half-ellipse(center, radius: (1.25, 0.55), upper: true, paint: quon-blue, dashed: false, thickness: 1.05pt) = {
  let x = center.at(0)
  let y = center.at(1)
  let rx = radius.at(0)
  let ry = radius.at(1)
  let s = if upper { 1 } else { -1 }
  draw.bezier(
    (x - rx, y),
    (x + rx, y),
    (x - rx * 0.82, y + s * ry),
    (x + rx * 0.82, y + s * ry),
    stroke: _stroke(paint: paint, thickness: thickness, dashed: dashed),
  )
}

#let _latex-four-ticks(x, y, spacing: 0.34, height: 0.9, up: true, paint: ink) = {
  let s = if up { 1 } else { -1 }
  for i in range(4) {
    let px = x + i * spacing
    _latex-wl((px, y), (px, y + s * height), paint: paint)
  }
}

#let _latex-quon-shell(x, y, label: none, reflected: false, box: true) = {
  let cx = x + 0.9
  _latex-half-ellipse((cx, y), radius: (0.95, 0.38), upper: false, paint: quon-blue, dashed: true)
  _latex-half-ellipse((cx, y), radius: (0.95, 1.08), upper: true, paint: quon-blue)
  _latex-half-ellipse((cx, y), radius: (0.95, 0.38), upper: true, paint: quon-blue)
  if box {
    draw.rect((x + 0.27, y + 0.55), (x + 1.53, y + 1.22), stroke: _stroke(paint: quon-gray, thickness: 0.5pt, dashed: true))
  }
  _latex-four-ticks(x + 0.42, y + 0.02, spacing: 0.32, height: if reflected { -0.7 } else { 1.34 }, up: true)
  if label != none {
    _label((cx, y + 0.88), label)
  }
}

#let _latex-cylinder-wall(x, y0, y1, width: 1.8, paint: quon-blue, dashed-back: true) = {
  _latex-half-ellipse((x + width / 2, y1), radius: (width / 2, 0.28), upper: true, paint: paint)
  _latex-half-ellipse((x + width / 2, y0), radius: (width / 2, 0.28), upper: false, paint: paint, dashed: dashed-back)
  _latex-wl((x, y0), (x, y1), paint: paint)
  _latex-wl((x + width, y0), (x + width, y1), paint: paint)
}

#let _latex-basis-pairing(kind: "Z", x: 0, y: 0, charge: $k$, reflected: false) = {
  let s = if reflected { -1 } else { 1 }
  let p = ((x + 0.0, y), (x + 0.55, y), (x + 1.1, y), (x + 1.65, y))
  let cy = y + s * 0.95
  if kind == "Z" {
    draw.bezier(p.at(0), p.at(1), (x, cy), (x + 0.55, cy), stroke: _stroke())
    draw.bezier(p.at(2), p.at(3), (x + 1.1, cy), (x + 1.65, cy), stroke: _stroke())
    _label((x - 0.12, y + s * 0.48), charge, anchor: "east")
    _label((x + 1.78, y + s * 0.48), $-k$, anchor: "west")
  } else if kind == "X" {
    draw.bezier(p.at(0), p.at(3), (x - 0.02, cy), (x + 1.67, cy), stroke: _stroke())
    draw.bezier(p.at(1), p.at(2), (x + 0.55, y + s * 0.48), (x + 1.1, y + s * 0.48), stroke: _stroke())
    _label((x - 0.12, y + s * 0.48), charge, anchor: "east")
    _label((x + 1.78, y + s * 0.48), $-k$, anchor: "west")
  } else {
    draw.bezier(p.at(0), p.at(2), (x - 0.02, cy), (x + 1.1, cy), stroke: _stroke())
    draw.bezier(p.at(1), p.at(3), (x + 0.55, cy), (x + 1.67, cy), stroke: _stroke(paint: white, thickness: 2.9pt))
    draw.bezier(p.at(1), p.at(3), (x + 0.55, cy), (x + 1.67, cy), stroke: _stroke())
    _label((x - 0.12, y + s * 0.48), charge, anchor: "east")
    _label((x + 1.78, y + s * 0.48), $-k$, anchor: "west")
  }
}

#let _latex-bell-shell(x, y, labels: (1, 2, 3, 4)) = {
  _latex-half-ellipse((x + 0.85, y), radius: (0.8, 0.24), upper: false, paint: quon-blue, dashed: true)
  _latex-half-ellipse((x + 0.85, y), radius: (0.8, 0.64), upper: true, paint: quon-blue)
  for i in range(4) {
    let px = x + 0.22 + i * 0.42
    _latex-wl((px, y), (px, y - 0.46))
    _label((px, y - 0.7), [#labels.at(i)])
  }
}

#let latex-quon-state(n: 3, labels: ($v_1$, $v_2$, $v_3$), length: 8mm) = canvas(length: length, {
  for i in range(n) {
    let x = i * 2.45
    let label = if i < labels.len() { labels.at(i) } else { none }
    _latex-quon-shell(x, 0, label: label)
  }
})

#let latex-quon-transformation(n: 3, label: $T$, length: 8mm) = canvas(length: length, {
  let w = n * 2.25
  draw.rect((0.28, 1.45), (w - 0.15, 2.38), stroke: _stroke(paint: quon-gray, thickness: 0.5pt, dashed: true))
  _label((w / 2, 1.92), label)
  for i in range(n) {
    let x = i * 2.25
    _latex-four-ticks(x + 0.48, 0.35, spacing: 0.30, height: 1.08)
    _latex-four-ticks(x + 0.48, 2.38, spacing: 0.30, height: 0.9)
    _latex-cylinder-wall(x + 0.18, 0.22, 3.36, width: 1.74)
  }
})

#let latex-joint-relation(length: 7mm) = canvas(length: length, {
  _latex-cylinder-wall(0.0, 0.1, 3.05, width: 1.6)
  draw.rect((0.25, 1.2), (1.35, 2.0), stroke: _stroke(paint: quon-gray, thickness: 0.5pt, dashed: true))
  _label((0.8, 1.6), $T$)
  _latex-four-ticks(0.34, 0.1, spacing: 0.3, height: 1.1)
  _latex-four-ticks(0.34, 2.0, spacing: 0.3, height: 1.05)
  _label((2.1, 1.6), $=$)
  for j in range(3) {
    let y = 0.12 + j * 0.96
    draw.rect((2.65, y), (3.95, y + 0.58), stroke: _stroke(paint: quon-gray, thickness: 0.5pt, dashed: true))
  }
  _label((3.3, 0.41), $T$)
  _label((3.3, 1.37), $alpha$)
  _label((3.3, 2.33), $alpha^*$)
  _latex-wl((2.9, -0.15), (2.9, 0.12))
  _latex-wl((3.7, -0.15), (3.7, 0.12))
  _latex-wl((2.9, 2.98), (2.9, 3.25))
  _latex-wl((3.7, 2.98), (3.7, 3.25))
  _label((4.65, 1.6), $=$)
  _latex-cylinder-wall(5.15, 0.1, 3.05, width: 1.6)
  draw.rect((5.4, 1.2), (6.5, 2.0), stroke: _stroke(paint: quon-gray, thickness: 0.5pt, dashed: true))
  _label((5.95, 1.6), $T$)
  _label((6.35, 0.62), $beta$)
  _label((5.58, 2.62), $beta^*$)
})

#let latex-quon-basis(kind: "Z", charge: $k$, reflected: false, length: 9mm) = canvas(length: length, {
  _latex-basis-pairing(kind: kind, x: 0, y: 0, charge: charge, reflected: reflected)
  _label((0.82, if reflected { 1.35 } else { -0.55 }), [#kind])
})

#let latex-pauli-line(axis: "Z", length: 9mm) = canvas(length: length, {
  for i in range(4) {
    let x = i * 0.42
    _latex-wl((x, 0), (x, 1.55))
  }
  if axis == "X" {
    _label((-0.08, 0.7), $1$, anchor: "east")
    _label((1.34, 0.7), $-1$, anchor: "west")
  } else if axis == "Y" {
    _label((-0.08, 0.7), $-1$, anchor: "east")
    _label((0.9, 0.7), $1$, anchor: "west")
  } else {
    _label((-0.08, 0.7), $1$, anchor: "east")
    _label((0.9, 0.7), $-1$, anchor: "west")
  }
  _label((0.63, -0.43), [#axis])
})

#let latex-clifford-f(length: 9mm) = canvas(length: length, {
  _latex-wl((0, 0), (1.45, 1.6))
  _latex-wl((0.48, 0), (0.96, 1.6))
  _latex-wl((0.96, 0), (0.48, 1.6))
  _latex-wl((1.45, 0), (0, 1.6), over: true)
  _label((0.72, -0.45), $F$)
})

#let latex-clifford-g(length: 9mm) = canvas(length: length, {
  _latex-wl((0, 0), (0, 1.6))
  _latex-wl((0.48, 0), (0.48, 1.6))
  _latex-wl((0.96, 0), (1.45, 1.6))
  _latex-wl((1.45, 0), (0.96, 1.6), over: true)
  _label((0.72, -0.45), $G$)
})

#let latex-cnot(length: 7.5mm) = canvas(length: length, {
  _label((1.45, 3.28), [2D])
  for i in range(4) {
    let x = i * 0.32
    _latex-wl((x, 0), (x, 2.65), paint: if i < 2 { quon-red } else { quon-blue })
    _latex-wl((2.05 + x, 0), (2.05 + x, 2.65), paint: if i < 2 { quon-blue } else { quon-red })
    _label((x, 2.92), [#(i + 1)])
    _label((2.05 + x, -0.3), [#(i + 1)])
  }
  _latex-wl((0.32, 2.25), (2.05, 1.4), paint: quon-blue, over: true)
  _latex-wl((0.96, 2.1), (2.69, 1.25), paint: quon-red, over: true)
  _latex-wl((0.0, 0.55), (2.37, 2.25), paint: quon-purple, dashed: true)
  _label((3.75, 1.35), $=$)
  _label((5.9, 3.15), [3D])
  for y in (0.45, 1.95) {
    _latex-half-ellipse((5.0, y), radius: (0.75, 0.25), upper: true, paint: quon-blue)
    _latex-half-ellipse((7.0, y), radius: (0.75, 0.25), upper: true, paint: quon-blue)
  }
  _latex-wl((4.55, 0.45), (7.45, 1.95), paint: quon-red)
  _latex-wl((4.85, 1.95), (7.15, 0.45), paint: quon-blue, over: true)
  _latex-wl((5.15, 0.45), (6.85, 1.95), paint: quon-purple, dashed: true)
  _latex-wl((5.45, 1.95), (6.55, 0.45), paint: ink, over: true)
})

#let latex-resource-bells(length: 7.5mm) = canvas(length: length, {
  _latex-bell-shell(0, 0.85, labels: (1, 2, 3, 4))
  _label((0.85, -0.18), $B_+$)
  _latex-bell-shell(2.35, 0.85, labels: (3, 4, 1, 2))
  _label((3.2, -0.18), $B_-$)
  _latex-wl((0.22, 0.85), (3.88, 0.85), over: true)
  _latex-wl((0.64, 0.85), (3.46, 0.85), over: true)
  _latex-wl((1.06, 0.85), (3.04, 0.85))
  _latex-wl((1.48, 0.85), (2.62, 0.85))
})

#let latex-teleportation(length: 8mm) = canvas(length: length, {
  _label((0, 2.3), $psi$)
  _latex-wl((0.3, 2.25), (2.6, 1.55), paint: quon-red)
  _latex-wl((0.7, 0.7), (2.6, 1.25), paint: quon-blue, over: true)
  _latex-wl((1.2, 0.7), (3.2, 2.15), paint: quon-purple, dashed: true)
  _latex-wl((1.6, 2.4), (3.2, 1.0), paint: ink, over: true)
  _latex-bell-shell(0.45, 0.7, labels: (1, 2, 3, 4))
  draw.rect((2.55, 0.9), (3.55, 2.35), stroke: _stroke(paint: quon-gray, thickness: 0.5pt, dashed: true))
  _label((3.05, 1.62), [Bell])
  _latex-wl((3.55, 1.65), (4.35, 1.65))
  draw.rect((4.35, 1.28), (5.05, 2.02), stroke: _stroke(thickness: 0.5pt))
  _label((4.7, 1.65), $X^a Z^b$)
  _latex-wl((5.05, 1.65), (5.9, 1.65))
  _label((6.1, 1.65), $psi$)
})

#let charged-string(charge: $k$, partner: $-k$, twist: false, length: 9mm) = canvas(length: length, {
  _wire((0, 0), (0, 1.4))
  _wire((1, 0), (1, 1.4))
  if twist {
    _wire((2, 0), (3, 1.4), paint: quon-purple)
    _over-wire((3, 0), (2, 1.4), paint: quon-purple)
    _label((1.82, 0.28), charge, anchor: "east")
    _label((3.18, 1.08), partner, anchor: "west")
  } else {
    _wire((2.2, 0), (2.2, 1.4), paint: quon-purple)
    _wire((3, 0), (3, 1.4), paint: quon-purple)
    _label((2.05, 0.72), charge, anchor: "east")
    _label((3.15, 0.72), partner, anchor: "west")
  }
})

#let quon-basis(kind: "Z", charge: $k$, reflected: false, length: 9mm) = canvas(length: length, {
  _hemisphere(0, 0, label: none, reflected: reflected)
  let y0 = if reflected { -0.2 } else { 1.3 }
  let y1 = if reflected { -1.2 } else { 2.25 }
  let pts = ((0.45, y0), (0.82, y0), (1.19, y0), (1.56, y0))
  if kind == "Z" {
    draw.bezier(pts.at(0), pts.at(1), (0.45, y1), (0.82, y1), stroke: _stroke())
    draw.bezier(pts.at(2), pts.at(3), (1.19, y1), (1.56, y1), stroke: _stroke())
    _label((0.38, (y0 + y1) / 2), charge, anchor: "east")
    _label((1.64, (y0 + y1) / 2), $-k$, anchor: "west")
  } else if kind == "X" {
    draw.bezier(pts.at(0), pts.at(3), (0.4, y1), (1.6, y1), stroke: _stroke())
    draw.bezier(pts.at(1), pts.at(2), (0.82, y1 - 0.1), (1.19, y1 - 0.1), stroke: _stroke())
    _label((0.38, (y0 + y1) / 2), charge, anchor: "east")
    _label((0.9, (y0 + y1) / 2), $-k$, anchor: "west")
  } else {
    draw.bezier(pts.at(0), pts.at(2), (0.35, y1), (1.25, y1), stroke: _stroke())
    draw.bezier(pts.at(1), pts.at(3), (0.85, y1), (1.65, y1), stroke: _stroke(paint: white, thickness: 2.8pt))
    draw.bezier(pts.at(1), pts.at(3), (0.85, y1), (1.65, y1), stroke: _stroke())
    _label((0.38, (y0 + y1) / 2), charge, anchor: "east")
    _label((0.9, (y0 + y1) / 2), $-k$, anchor: "west")
  }
  _label((1, if reflected { -1.65 } else { -0.9 }), [#kind basis])
})

#let multi-quon(n: 3, labels: ($v_1$, $v_2$, $v_3$), length: 8mm) = canvas(length: length, {
  for i in range(n) {
    let x = i * 2.7
    let label = if i < labels.len() { labels.at(i) } else { none }
    _hemisphere(x, 0, label: label)
  }
})

#let quon-transformation(n: 3, label: $T$, length: 8mm) = canvas(length: length, {
  let width = n * 2.4
  draw.rect((0.25, 1.1), (width - 0.25, 2.0), stroke: _stroke(paint: quon-gray, dashed: true))
  _label((width / 2, 1.55), label)
  for i in range(n) {
    let x = i * 2.4
    for j in range(4) {
      let px = x + 0.55 + j * 0.28
      _wire((px, 0), (px, 1.1))
      _wire((px, 2.0), (px, 3.0))
    }
    draw.circle((x + 1, 3.05), radius: (1, 0.28), stroke: _stroke(paint: quon-blue))
    draw.circle((x + 1, -0.05), radius: (1, 0.28), stroke: _stroke(paint: quon-blue, dashed: true))
  }
})

#let joint-relation(length: 7.5mm) = canvas(length: length, {
  draw.rect((0.25, 0.85), (1.35, 2.15), stroke: _stroke(paint: quon-gray, dashed: true))
  _label((0.8, 1.5), $T$)
  for x in (0.45, 1.15) {
    _wire((x, 0.15), (x, 0.85))
    _wire((x, 2.15), (x, 2.85))
  }
  draw.circle((0.8, 2.9), radius: (0.75, 0.2), stroke: _stroke(paint: quon-blue))
  draw.circle((0.8, 0.1), radius: (0.75, 0.2), stroke: _stroke(paint: quon-blue, dashed: true))
  _label((3.0, 1.5), $=$)
  draw.rect((3.7, 0.3), (5.1, 1.0), stroke: _stroke(paint: quon-gray, dashed: true))
  draw.rect((3.7, 1.3), (5.1, 2.0), stroke: _stroke(paint: quon-gray, dashed: true))
  draw.rect((3.7, 2.3), (5.1, 3.0), stroke: _stroke(paint: quon-gray, dashed: true))
  _label((4.4, 0.65), $T$)
  _label((4.4, 1.65), $alpha$)
  _label((4.4, 2.65), $alpha^*$)
  for x in (3.9, 4.9) {
    _wire((x, 0), (x, 0.3))
    _wire((x, 1.0), (x, 1.3))
    _wire((x, 2.0), (x, 2.3))
    _wire((x, 3.0), (x, 3.35))
  }
  _label((5.8, 1.5), $=$)
  draw.rect((6.5, 0.3), (7.9, 1.0), stroke: _stroke(paint: quon-gray, dashed: true))
  draw.rect((6.5, 1.3), (7.9, 2.0), stroke: _stroke(paint: quon-gray, dashed: true))
  draw.rect((6.5, 2.3), (7.9, 3.0), stroke: _stroke(paint: quon-gray, dashed: true))
  _label((7.2, 2.65), $T$)
  _label((7.2, 0.65), $beta$)
  _label((7.2, 1.65), $beta^*$)
})

#let pauli-line(axis: "Z", length: 9mm) = canvas(length: length, {
  for i in range(4) {
    _wire((i * 0.35, 0), (i * 0.35, 1.2))
  }
  if axis == "X" {
    _label((0, 0.55), $1$, anchor: "east")
    _label((1.05, 0.55), $-1$, anchor: "west")
  } else if axis == "Y" {
    _label((0, 0.55), $-1$, anchor: "east")
    _label((0.7, 0.55), $1$, anchor: "west")
  } else {
    _label((0, 0.55), $1$, anchor: "east")
    _label((0.7, 0.55), $-1$, anchor: "west")
  }
  _label((0.55, -0.35), [#axis])
})

#let clifford-f(length: 9mm) = canvas(length: length, {
  _wire((0, 0), (1.2, 1.3))
  _wire((0.4, 0), (0.8, 1.3))
  _wire((0.8, 0), (0.4, 1.3))
  _over-wire((1.2, 0), (0, 1.3))
  _label((0.6, -0.35), $F$)
})

#let clifford-g(length: 9mm) = canvas(length: length, {
  _wire((0, 0), (0, 1.3))
  _wire((0.4, 0), (0.4, 1.3))
  _wire((0.8, 0), (1.2, 1.3))
  _over-wire((1.2, 0), (0.8, 1.3))
  _label((0.6, -0.35), $G$)
})

#let cnot-quon(length: 8mm) = canvas(length: length, {
  _label((1.6, 3.2), [2D projection])
  for x in (0, 0.28, 0.56, 0.84, 2.0, 2.28, 2.56, 2.84) {
    _wire((x, 0), (x, 2.6), paint: quon-blue)
  }
  _wire((0.56, 2.2), (2.0, 1.4), paint: quon-blue)
  _wire((0.84, 2.0), (2.28, 1.4), paint: quon-blue)
  _over-wire((2.0, 1.4), (2.84, 1.0), paint: ink)
  _label((3.7, 1.4), [->])
  _label((5.8, 3.2), [3D CNOT])
  for z in (0, 1.2) {
    draw.circle((5.2, z + 0.7), radius: (0.7, 0.22), stroke: _stroke(paint: quon-blue))
    draw.circle((6.8, z + 0.7), radius: (0.7, 0.22), stroke: _stroke(paint: quon-blue))
  }
  _wire((5.0, 0.7), (6.9, 1.9), paint: quon-purple)
  _over-wire((6.9, 0.7), (5.0, 1.9), paint: quon-purple)
  _wire((5.4, 0.7), (6.5, 1.9), paint: quon-red)
  _over-wire((6.5, 0.7), (5.4, 1.9), paint: quon-red)
})

#let resource-state(kind: "bell-plus", length: 8mm) = canvas(length: length, {
  if kind == "ghz" or kind == "max" {
    let vertical = kind == "ghz"
    for i in range(3) {
      let x = if vertical { 0 } else { i * 1.8 }
      let y = if vertical { i * 1.3 } else { 0 }
      draw.circle((x + 0.8, y + 0.4), radius: (0.7, 0.25), stroke: _stroke(paint: quon-blue))
      _dot((x + 0.45, y + 0.4), radius: 0.04)
      _dot((x + 1.15, y + 0.4), radius: 0.04)
    }
    if vertical {
      _wire((0.45, 0.4), (1.15, 3.0))
      _wire((1.15, 0.4), (0.45, 3.0))
    } else {
      _wire((0.45, 0.4), (4.75, 0.4))
      _wire((1.15, 0.4), (4.05, 0.4))
    }
    _label((0.9, -0.35), if kind == "ghz" { [GHZ] } else { [Max] })
  } else {
    for x in (0, 2.1) {
      draw.circle((x + 0.8, 0.4), radius: (0.7, 0.25), stroke: _stroke(paint: quon-blue))
      for i in range(4) {
        _label((x + 0.28 + i * 0.35, 0.05), [#(i + 1)])
      }
    }
    _wire((0.28, 0.4), (3.58, 0.4), paint: ink)
    _wire((0.63, 0.4), (3.23, 0.4), paint: ink)
    _wire((0.98, 0.4), (2.88, 0.4), paint: ink)
    _wire((1.33, 0.4), (2.53, 0.4), paint: ink)
    _label((1.95, -0.45), if kind == "bell-minus" { $B_-$ } else { $B_+$ })
  }
})

#let teleportation-sketch(length: 8mm) = canvas(length: length, {
  _label((0, 1.8), $psi$)
  _wire((0.4, 1.7), (1.4, 1.7))
  draw.circle((0.75, 0.7), radius: (0.5, 0.18), stroke: _stroke(paint: quon-blue))
  draw.circle((1.45, 0.7), radius: (0.5, 0.18), stroke: _stroke(paint: quon-blue))
  _wire((0.35, 0.7), (1.85, 0.7))
  _wire((0.65, 0.7), (1.55, 0.7))
  _label((1.1, 0.25), $B_+$)
  draw.rect((2.0, 0.7), (3.2, 2.4), stroke: _stroke(paint: quon-gray, dashed: true))
  _label((2.6, 2.65), [Bell measurement])
  _wire((1.4, 1.7), (2.0, 1.7))
  _wire((1.4, 0.7), (2.0, 0.9))
  _wire((3.2, 1.55), (4.3, 1.55))
  draw.rect((4.3, 1.15), (5.1, 1.95), stroke: _stroke())
  _label((4.7, 1.55), $X^a Z^b$)
  _wire((5.1, 1.55), (6.0, 1.55))
  _label((6.2, 1.55), $psi$)
})

#let spider(color: "black", arms: 4, label: none, length: 9mm) = canvas(length: length, {
  let fill = if color == "black" { black } else { white }
  let paint = if color == "black" { ink } else { ink }
  let center = (0, 0)
  let pts = ((0, 1.2), (0, -1.2), (-1.05, -0.65), (1.05, -0.65), (-1.05, 0.65), (1.05, 0.65))
  for i in range(arms) {
    _wire(center, pts.at(i), paint: paint)
  }
  _dot(center, fill: fill, radius: 0.13)
  if color != "black" {
    draw.circle(center, radius: 0.13, fill: white, stroke: _stroke())
  }
  if label != none {
    _label((0, -1.55), label)
  }
})

#let string-genus(length: 9mm) = canvas(length: length, {
  draw.circle((0.8, 0.6), radius: (0.75, 0.3), stroke: _stroke(paint: quon-blue, dashed: true))
  draw.circle((0.8, 1.8), radius: (0.75, 0.3), stroke: _stroke(paint: quon-blue))
  _wire((0.8, 0.9), (0.8, 1.5), paint: quon-blue)
  draw.circle((0.8, 1.2), radius: (1.1, 0.55), stroke: _stroke(paint: quon-purple))
  _label((2.25, 1.2), $=$)
  _label((3.1, 1.2), $delta^-1$)
  draw.circle((4.1, 1.2), radius: (0.5, 0.2), stroke: _stroke(paint: quon-blue, dashed: true))
})

#let hopf-relation(length: 9mm) = canvas(length: length, {
  _wire((0, -1), (0, 1))
  _wire((1, -1), (1, 1))
  _wire((0, 0.35), (1, -0.35))
  _over-wire((1, 0.35), (0, -0.35))
  _dot((0, 0.35), fill: black)
  _dot((1, 0.35), fill: black)
  _dot((0, -0.35), fill: white)
  _dot((1, -0.35), fill: white)
  _label((1.8, 0), $=$)
  _wire((2.5, -1), (3.0, -0.25))
  _wire((3.5, -1), (3.0, -0.25))
  _wire((3.0, -0.25), (3.0, 0.25))
  _wire((3.0, 0.25), (2.5, 1))
  _wire((3.0, 0.25), (3.5, 1))
  _dot((3.0, -0.25), fill: black)
  _dot((3.0, 0.25), fill: white)
})

#let surface-tangle(length: 9mm) = canvas(length: length, {
  draw.circle((0, 0), radius: (0.8, 0.35), stroke: _stroke(paint: quon-blue))
  draw.circle((1.4, 0), radius: (0.8, 0.35), stroke: _stroke(paint: quon-blue))
  draw.circle((0.7, 0.0), radius: (1.8, 0.75), stroke: _stroke(paint: quon-blue, dashed: true))
  draw.rect((-0.45, -1.2), (0.45, -0.55), stroke: _stroke(paint: quon-gray, dashed: true))
  draw.rect((0.95, -1.2), (1.85, -0.55), stroke: _stroke(paint: quon-gray, dashed: true))
  draw.rect((0.25, 0.75), (1.15, 1.4), stroke: _stroke(paint: quon-gray, dashed: true))
  _wire((0, -0.55), (0.7, 0.75), paint: quon-purple)
  _over-wire((1.4, -0.55), (0.7, 0.75), paint: quon-red)
  _label((0.7, -1.55), [genus-2 surface tangle])
})
