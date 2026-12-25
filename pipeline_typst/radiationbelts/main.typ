#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *
#show: book

#cover-page()
#title-page()

#set page(numbering: "i", header: none)
#counter(page).update(1)

#include "chapters/front_copyright.typ"
#include "chapters/front_foreword.typ"
#include "chapters/front_preface.typ"
#include "chapters/front_ack.typ"
#include "chapters/front_authors.typ"

#pagebreak()
#align(center)[
  #set par(first-line-indent: 0pt, justify: false)
  #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 21pt, weight: "bold", fill: accent)[目　录]
]
#v(0.7em)
#outline(title: none, depth: 3, indent: auto)

#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"
#include "chapters/appendix_a.typ"
#include "chapters/appendix_b.typ"
#include "chapters/references.typ"
#include "chapters/index.typ"
