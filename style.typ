#let title = ""
#let subtitle = "A beautiful exposition of the topic with Lean"
#let author = "Al-Ahmadgaid B. Asaad"
#let ink = rgb("#512A35")
#let paper = rgb("#F5EBE0")
#let gold = rgb("#A7764D")


#let theorem-counter = counter("theorem")

#let theorem(body, title: none) = block(
  fill: luma(245),
  inset: 10pt,
  radius: 4pt,
  width: 100%,
)[
  #theorem-counter.step()
  #context strong[
    Theorem #theorem-counter.display()#if title != none [ (#title)].
  ]
  #body
]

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