#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *

#show: book

#set page(numbering: none, header: none)
#include "cover.typ"

#set page(numbering: "i", number-align: center, header: none)
#pagebreak()
#include "front.typ"

#pagebreak()
#block(above: 0.2em, below: 1.1em)[
  #set par(first-line-indent: 0pt)
  #text(font: ("Noto Sans SC", "Times New Roman"), size: 20pt, weight: "bold", fill: accent)[目录]
]
#outline(title: none, depth: 2, indent: auto)

#pagebreak()
#set page(numbering: "1", number-align: center, header: header-line)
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

#include "appendix_index.typ"
