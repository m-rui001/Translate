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
#include "chapters/ch00_author.typ"

#pagebreak()
#align(center)[
  #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 18pt, weight: "bold", fill: accent)[插图与表格目录]
]
#v(0.5em)
#show outline.entry: set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.25em)
#outline(title: none, target: figure.where(kind: image), depth: 1, indent: 0pt)
#v(1.0em)
#outline(title: [*表格*], target: figure.where(kind: table), depth: 1, indent: 0pt)

#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/ch00_preface.typ"
#include "chapters/ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06_afterword.typ"
#include "chapters/ch07_bibliography.typ"
#include "chapters/ch08_index.typ"
