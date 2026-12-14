#import "@preview/inknertia:0.1.0": feynman
#import feynman: vertex, edge, feynman

#let pion-decay(first, second) = feynman((
  vertex("pi", (-3.7, 2.2), label: $pi^0$, label-anchor: "east"),
  vertex("a", (-1.35, 0), shape: "dot"),
  vertex("b", (1.3, 0), shape: "dot"),
  vertex("c", (0, -1.9), shape: "dot"),
  vertex("g1", (3.6, 2.2), label: first, label-anchor: "west"),
  vertex("g2", (0, -4.1), label: second, label-anchor: "north"),
  edge("pi", "a", type: "scalar"),
  edge("a", "c", type: "fermion", label: $q$, label-anchor: "west"),
  edge("c", "b", type: "fermion"),
  edge("b", "a", type: "fermion"),
  edge("b", "g1", type: "photon", amplitude: 0.16, period: 0.62),
  edge("c", "g2", type: "photon", amplitude: 0.16, period: 0.62),
), length: 0.43cm)

#let sigma-decay = feynman((
  vertex("sigma", (-3.2, 0), label: $Sigma^0$, label-anchor: "east"),
  vertex("a", (0, 0), shape: "dot"),
  vertex("lambda", (3.2, 0), label: $Lambda$, label-anchor: "west"),
  vertex("gamma", (2.6, 2.4), label: $gamma$, label-anchor: "west"),
  edge("sigma", "a", type: "fermion"),
  edge("a", "lambda", type: "fermion"),
  edge("a", "gamma", type: "photon", amplitude: 0.16, period: 0.62),
), length: 0.43cm)

#let hadron-diagrams = grid(
  columns: (1fr, 1fr, 1fr),
  align: center + horizon,
  column-gutter: 8pt,
  pion-decay($gamma_1$, $gamma_2$),
  pion-decay($gamma_2$, $gamma_1$),
  sigma-decay,
)
