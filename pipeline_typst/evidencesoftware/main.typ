#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *
#import "cover_b2.typ": b2cover-page

#show: book

#set page(numbering: none, margin: (x: 2.2cm, y: 2.4cm))
#b2cover-page()
#pagebreak()

#set page(margin: (x: 2.2cm, top: 2.3cm, bottom: 2.2cm))

#set page(numbering: "i")
#counter(page).update(1)
#include "chapters/front.typ"

#pagebreak()
#set par(first-line-indent: 0pt)
#show outline.entry: set par(first-line-indent: 0pt, justify: false, leading: 0.65em)
#outline(title: [目　录], depth: 2, indent: auto)

#set par(justify: true, leading: 0.85em, spacing: 0.78em, first-line-indent: (amount: 2em, all: true))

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

#include "chapters/ch08.typ"

#include "chapters/ch09.typ"

#include "chapters/ch10.typ"

#include "chapters/ch11.typ"

#include "chapters/ch12.typ"

#include "chapters/ch13.typ"

#include "chapters/ch14.typ"

#include "chapters/ch15.typ"

#include "chapters/references.typ"
