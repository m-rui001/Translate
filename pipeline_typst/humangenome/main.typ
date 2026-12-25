#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *
#import "cover_b2.typ": b2cover-page
#show: book

#b2cover-page()
#title-page()

#set page(numbering: "i")
#counter(page).update(1)
#align(center)[
  #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 22pt, weight: "bold", fill: accent)[目　录]
]
#v(0.6em)
#outline(title: none, depth: 2, indent: auto)

#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/ch00-preface.typ"
#include "chapters/ch01.1.typ"
#include "chapters/ch01.2.typ"
#include "chapters/ch01.3.typ"
#include "chapters/ch01.4.typ"
#include "chapters/ch01.5.typ"
#include "chapters/ch02.1.typ"
#include "chapters/ch02.2.typ"
#include "chapters/ch02.3.typ"
#include "chapters/ch02.4.typ"
#include "chapters/ch02.5.typ"
#include "chapters/ch02.6.typ"
#include "chapters/ch02.7.typ"
#include "chapters/ch03.1.typ"
#include "chapters/ch03.2.typ"
#include "chapters/ch03.3.typ"
#include "chapters/ch03.4.typ"
#include "chapters/ch04.1.typ"
