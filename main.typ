#import "style.typ": *

#set document(title: title, author: author)
#set page(paper: "a5", margin: 20mm)
#set text(size: 11pt)
#set par(justify: true)
#set heading(numbering: "1.1")

#page(fill: paper)[
  #set text(fill: ink)
  #line(length: 100%, stroke: 0.6pt + gold)
  #v(33mm)
  #align(left)[
    #text(size: 34pt, weight: "bold")[Real Analysis & \ Measure Theory]
  ]
  #text(size: 16pt, style: "italic")[#subtitle]
  #v(1em)
  #smallcaps(author)

  #v(1fr)
  #smallcaps[Ziya Publication]
  #line(length: 100%, stroke: 0.6pt + gold)
]

#outline(title: [Contents], depth: 2)
#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)

#show heading.where(level: 1): it => block(below: 14pt)[
  #text(fill: gold, size: 11pt, tracking: 1.6pt, weight: "bold")[CHAPTER #counter(heading).display("1")]

  #text(fill: ink, size: 26pt, weight: "bold")[#it.body]
]

// One file per chapter, in reading order. Each starts on a new page.
#show heading.where(level: 1): it => { pagebreak(weak: true); it }
#include "chapters/01-first-chapter.typ"
#include "chapters/02-second-chapter.typ"
