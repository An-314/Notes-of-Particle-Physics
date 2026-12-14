#import "@preview/inknertia:0.1.0": feynman
#import feynman: *

// P9_Introduction_to_High_Energy_Physics/HW/3.typ, exercise 2.3.
// Reuse its two tree diagrams and 17 fourth-order topologies.
#let dot-node(id, pos) = vertex(id, pos, shape: "dot", size: 0.11)
#let external(id, pos, label, anchor) = vertex(
  id, pos, label: text(8.5pt, label), label-anchor: anchor, label-padding: 0.16,
)
#let electron(from, to, ..args) = edge(
  from, to, type: "fermion", arrow-size: 0.45, stroke-width: 0.72pt, ..args,
)
#let photon(from, to, ..args) = edge(
  from, to, type: "photon", amplitude: 0.13, period: 0.65, stroke-width: 0.72pt, ..args,
)
#let diagram(parts, unit: 0.34cm) = feynman(parts, length: unit)

#let photon-leg(id, outer, inner, label, bubble) = {
  let (x, y) = outer
  let (u, v) = inner
  let line = (external(id, outer, label, "south"),)
  let inner-id = if id == "g1" { "A" } else { "B" }
  if bubble {
    let center = ((x + u) / 2, (y + v) / 2)
    let distance = calc.sqrt((u - x) * (u - x) + (v - y) * (v - y))
    let offset = ((u - x) / distance * 0.46, (v - y) / distance * 0.46)
    let p = id + "-outer"
    let q = id + "-inner"
    line += (
      dot-node(p, (center.at(0) - offset.at(0), center.at(1) - offset.at(1))),
      dot-node(q, (center.at(0) + offset.at(0), center.at(1) + offset.at(1))),
      photon(id, p),
      electron(p, q, origin: center, arrow-size: 0.34),
      electron(q, p, origin: center, arrow-size: 0.34),
      photon(q, inner-id),
    )
  } else {
    line += (photon(id, inner-id),)
  }
  line
}

#let compton(order, channel, internal-photon: false, bubble: none, unit: 0.34cm) = {
  let x-positions = if order.len() == 2 { (-1.15, 1.15) } else { (-2.55, -0.85, 0.85, 2.55) }
  let xy = order.zip(x-positions).map(((id, x)) => (id, x)).to-dict()
  let e-in = "e-in"
  let e-out = "e-out"
  let parts = (
    external(e-in, (-4.05, 0), $e^-$, "east"),
    external(e-out, (4.05, 0), $e^-$, "west"),
    ..order.map(id => dot-node(id, (xy.at(id), 0))),
  )
  let path = (e-in, ..order, e-out)
  for (left, right) in path.slice(0, -1).zip(path.slice(1)) {
    let electron-arc = if left == "X" and right == "Y" {
      (origin: ((xy.at("X") + xy.at("Y")) / 2, 0))
    } else { (:) }
    parts.push(electron(left, right, ..electron-arc))
  }
  let (first, second) = if channel == "s" { ($gamma_i$, $gamma_f$) } else { ($gamma_f$, $gamma_i$) }
  let a = xy.at("A")
  let b = xy.at("B")
  parts += photon-leg("g1", (a - 1.05, 2.48), (a, 0), first, bubble == "A")
  parts += photon-leg("g2", (b + 1.05, 2.48), (b, 0), second, bubble == "B")

  if internal-photon {
    let x = xy.at("X")
    let y = xy.at("Y")
    let adjacent = order.position(id => id == "Y") - order.position(id => id == "X") == 1
    let center = ((x + y) / 2, if adjacent { 0 } else { 0.35 * (y - x) })
    // Adjacent X,Y give the two semicircles of one self-energy insertion.
    let ends = if adjacent { ("Y", "X") } else { ("X", "Y") }
    parts.push(photon(..ends, origin: center))
  }
  diagram(parts, unit: unit)
}

#let label-diagram(body, label) = align(center)[
  #body
  #v(2pt, weak: true)
  #text(size: 8.5pt)[#label]
]

#let compton-tree = grid(
  columns: (1fr, 1fr),
  label-diagram(compton(("A", "B"), "s", unit: 0.49cm), [$s$ 道]),
  label-diagram(compton(("A", "B"), "u", unit: 0.49cm), [$u$ 道]),
)

#let compton-corrections(channel) = {
  // A,B follow the order on the open electron line. X,Y are the extra photon vertices.
  let orders = (
    ("X", "Y", "A", "B"),
    ("A", "B", "X", "Y"),
    ("A", "X", "Y", "B"),
    ("X", "A", "Y", "B"),
    ("A", "X", "B", "Y"),
    ("X", "A", "B", "Y"),
  )
  let labels = (
    [1 入射电子外腿], [2 出射电子外腿], [3 内部电子自能],
    [4 第一顶点], [5 第二顶点], [6 箱图], [7 入射光子外腿], [8 出射光子外腿],
  )
  let bubbles = if channel == "s" { ("A", "B") } else { ("B", "A") }
  let diagrams = orders.map(order => compton(order, channel, internal-photon: true))
  diagrams += bubbles.map(bubble => compton(("A", "B"), channel, bubble: bubble))
  grid(
    columns: (1fr,) * 4,
    column-gutter: 1pt,
    row-gutter: 5pt,
    align: top,
    ..diagrams.zip(labels).map(((body, label)) => label-diagram(body, label)),
  )
}

#let three-photon-ring(reverse: false) = {
  let edges = (("a", "b"), ("b", "c"), ("c", "a"))
  diagram((
    external("g-in", (-3.45, 3.75), $gamma_i$, "south"),
    external("g-out", (3.45, 3.75), $gamma_f$, "south"),
    external("e-in", (-3.9, -0.75), $e^-$, "east"),
    external("e-out", (3.9, -0.75), $e^-$, "west"),
    dot-node("a", (-1.6, 2.78)),
    dot-node("b", (1.6, 2.78)),
    dot-node("c", (0, 1.13)),
    dot-node("d", (0, 0)),
    photon("g-in", "a"),
    photon("b", "g-out"),
    photon("c", "d"),
    electron("e-in", "d"),
    electron("d", "e-out"),
    ..edges.map(((a, b)) => if reverse { electron(b, a) } else { electron(a, b) }),
  ), unit: 0.47cm)
}

#let compton-triangle = grid(
  columns: (1fr, 1fr),
  label-diagram(three-photon-ring(), [环取向 1]),
  label-diagram(three-photon-ring(reverse: true), [环取向 2]),
)
