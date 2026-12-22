#import "template.typ": *
#import "cover_b2.typ": b2cover-page
#show: book

#b2cover-page()
#title-page()
#license-page()

#set page(numbering: "i", header: none)
#counter(page).update(1)

#include "chapters/frontmatter.typ"

#pagebreak()
#align(center)[
  #set par(first-line-indent: 0pt, justify: false)
  #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 21pt, weight: "bold", fill: accent)[目　录]
]
#v(0.65em)
#outline(title: none, depth: 2, indent: auto)

#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/part1.typ"
#include "chapters/part2.typ"
#include "chapters/part3.typ"
#include "chapters/part4.typ"
#include "chapters/part5.typ"
#include "chapters/part6.typ"
#include "chapters/part7.typ"
#include "chapters/part8.typ"
#include "chapters/part9.typ"
#include "chapters/part10.typ"
#include "chapters/part11.typ"
#include "chapters/backmatter.typ"
