#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *
#show: book

#cover-page()
#title-page()

#set page(numbering: "i", header: none)
#counter(page).update(1)
#align(center)[
  #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 22pt, weight: "bold", fill: accent)[目　录]
]
#v(0.6em)
#outline(title: none, depth: 2, indent: auto)

#pagebreak()
#include "chapters/ch00_series.typ"

#pagebreak()
#include "chapters/ch00_preface.typ"

#pagebreak()
#include "chapters/ch00_contributors.typ"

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

#pagebreak()
#include "chapters/ch99_index.typ"
