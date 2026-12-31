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

#theorem(title: "Divisibility of sums")[
  If $b divides a$ and $b divides c$, then $b divides (a + c)$.
] <thm-divisibility>

As shown in @thm-divisibility, divisibility is preserved under addition.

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
