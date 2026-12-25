#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *
#import "cover_b2.typ": b2cover-page
#show: book

#b2cover-page()
#title-page()

#set page(numbering: "i")
#counter(page).update(1)
#align(center)[#text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 21pt, weight: "bold", fill: accent)[目　录]]
#v(0.6em)
#outline(title: none, depth: 2, indent: auto)

#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/preface.typ"
#include "chapters/author.typ"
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
#include "chapters/ch16.typ"
#include "chapters/ch17.typ"
#include "chapters/appendix.typ"
#include "chapters/cite.typ"

#set heading(numbering: none)
#bibliography("refs.bib", title: [参考文献], style: "ieee")
