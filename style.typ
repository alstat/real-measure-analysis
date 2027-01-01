#let title = ""
#let subtitle = "A beautiful exposition of the topic with Lean"
#let author = "Al-Ahmadgaid B. Asaad"
#let ink = rgb("#512A35")
#let paper = rgb("#F5EBE0")
#let gold = rgb("#A7764D")


#let theorem-counter = counter("theorem")

#let theorem(body, title: none) = figure(
  kind: "theorem",
  supplement: [Theorem],
  numbering: "1",
  block(
    width: 100%,
    fill: luma(245),
    inset: 10pt,
    radius: 4pt,
  )[
    #set align(left)
    #context strong[
      Theorem #counter(figure.where(kind: "theorem")).display("1")#if title != none [ (#title)].
    ]
    #parbreak()
    #body
  ],
)

#let lemma(body, title: none) = figure(
  kind: "lemma",
  supplement: [Lemma],
  numbering: "1",
  block(
    width: 100%,
    fill: luma(245),
    inset: 10pt,
    radius: 4pt,
  )[
    #set align(left)
    #context strong[
      Lemma #counter(figure.where(kind: "lemma")).display("1")#if title != none [ (#title)].
    ]
    #parbreak()
    #body
  ],
)

#let proof(body) = block(width: 100%)[
  #emph[Proof.] #body
  #align(right)[□]
]

#let definition-counter = counter("definition")

#let definition(body, title: none) = block(
  fill: luma(245),
  inset: 10pt,
  radius: 4pt,
  width: 100%,
)[
  #definition-counter.step()
  #context strong[
    Definition #definition-counter.display()#if title != none [ (#title)].
  ]
  #body
]

#let example-counter = counter("example")

#let example(body, title: none) = block(
  fill: luma(245),
  inset: 10pt,
  radius: 4pt,
  width: 100%,
)[
  #example-counter.step()
  #context strong[
    Example #example-counter.display("1")#if title != none [ (#title)].
  ]
  #body
]

#let tip-counter = counter("tip")

#let tip(body, title: none) = block(
  width: 100%,
  fill: rgb("#eef6ff"),
  stroke: (left: 3pt + rgb("#3273b8")),
  inset: 10pt,
  radius: 4pt,
)[
  #tip-counter.step()
  #context strong[
    Tip #tip-counter.display()#if title != none [: #title]
  ]
  #parbreak()
  #body
]
