// Editable native diagram module for Bettini 5.10(4).
// Adapted from P9_Introduction_to_High_Energy_Physics/pic/2.4.typ.
// The P9 source contains one attachment; the second below exchanges gamma_1,gamma_2.
// All positions are fixed for stable layout; there are no document/page settings.
#import "@preview/inknertia:0.1.0": feynman
#import feynman: feynman, vertex, edge

#let pair-production(top, bottom) = feynman(
  length: 0.5cm,
  (
    vertex("g1", (-4, 1.9), label: top, label-anchor: "east"),
    vertex("g2", (-4, -1.9), label: bottom, label-anchor: "east"),
    vertex("v1", (-0.3, 1.15), shape: "dot"),
    vertex("v2", (0.3, -1.15), shape: "dot"),
    vertex("ep", (4, 1.9), label: $e^+$, label-anchor: "west"),
    vertex("em", (4, -1.9), label: $e^-$, label-anchor: "west"),
    edge("g1", "v1", type: "photon"),
    edge("g2", "v2", type: "photon"),
    edge("v1", "v2", type: "fermion", label: $e^-$, label-dist: 0.45),
    edge("v1", "ep", type: "antifermion"),
    edge("v2", "em", type: "fermion"),
  ),
)

#let pair-diagrams = grid(
  columns: (1fr, 1fr),
  align: center,
  [
    #pair-production($gamma_2$, $gamma_1$)
    #v(2pt, weak: true)
    #text(8.5pt)[$t$ 道]
  ],
  [
    #pair-production($gamma_1$, $gamma_2$)
    #v(2pt, weak: true)
    #text(8.5pt)[$u$ 道]
  ],
)
