#import "@preview/inknertia:0.1.0": feynman
#import feynman: vertex, edge, feynman

// P9_Introduction_to_High_Energy_Physics/pic/7.3.typ and 7.4.typ.
// Keep the direct/exchanged external lines and the annihilation diagram.
#let lepton(id, pos, label, anchor) = vertex(
  id, pos, label: text(8.5pt, label), label-anchor: anchor, label-padding: 0.14,
)
#let fermion-line(from, to, kind) = edge(
  from, to, type: kind, stroke-width: 0.72pt, arrow-size: 0.43,
)
#let virtual-photon(from, to) = edge(
  from, to, type: "photon", stroke-width: 0.72pt, amplitude: 0.13, period: 0.62,
)
#let interaction(id, pos) = vertex(id, pos, shape: "dot", size: 0.11)

#let exchange(top, bottom, top-kind, bottom-kind, crossed: false) = {
  let (top-out, bottom-out) = if crossed { ("br", "tr") } else { ("tr", "br") }
  feynman((
    lepton("tl", (-3.9, 1.9), top, "east"),
    lepton("bl", (-3.9, -1.9), bottom, "east"),
    lepton("tr", (3.9, 1.9), top, "west"),
    lepton("br", (3.9, -1.9), bottom, "west"),
    interaction("t", (0, 1.17)),
    interaction("b", (0, -1.17)),
    fermion-line("tl", "t", top-kind),
    fermion-line("bl", "b", bottom-kind),
    fermion-line("t", top-out, top-kind),
    fermion-line("b", bottom-out, bottom-kind),
    virtual-photon("t", "b"),
  ), length: 0.34cm)
}

#let annihilation(negative, positive) = feynman((
  lepton("tl", (-3.9, 1.9), $e^-$, "east"),
  lepton("bl", (-3.9, -1.9), $e^+$, "east"),
  lepton("tr", (3.9, 1.9), negative, "west"),
  lepton("br", (3.9, -1.9), positive, "west"),
  interaction("l", (-1.48, 0)),
  interaction("r", (1.48, 0)),
  fermion-line("tl", "l", "fermion"),
  fermion-line("bl", "l", "antifermion"),
  fermion-line("r", "tr", "fermion"),
  fermion-line("r", "br", "antifermion"),
  virtual-photon("l", "r"),
), length: 0.34cm)

#let labeled(body, label) = align(center)[
  #body
  #v(2pt, weak: true)
  #text(8.5pt, label)
]

#let lepton-diagrams = {
  let electron = "fermion"
  let positron = "antifermion"
  grid(
    columns: (1fr,) * 4,
    row-gutter: 5pt,
    labeled(exchange($e^-$, $e^-$, electron, electron), [(c) $t$]),
    labeled(exchange($e^-$, $e^-$, electron, electron, crossed: true), [(c) $u$]),
    labeled(exchange($e^+$, $e^+$, positron, positron), [(d) $t$]),
    labeled(exchange($e^+$, $e^+$, positron, positron, crossed: true), [(d) $u$]),
    labeled(exchange($e^-$, $e^+$, electron, positron), [(e) $t$]),
    labeled(annihilation($e^-$, $e^+$), [(e) $s$]),
    labeled(annihilation($mu^-$, $mu^+$), [(f) $s$]),
    labeled(exchange($e^+$, $mu^+$, positron, positron), [(g) $t$]),
  )
}
