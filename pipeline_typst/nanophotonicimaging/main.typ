#show "…": it => text(font: "Noto Serif SC", it)
#import "@preview/cetz:0.5.3"
#import "template.typ": *

#show: book

#cover-page()
#title-page()
#copyright-page()

#set page(numbering: "i", number-align: center)
#counter(page).update(1)
#include "chapters/front.typ"
#toc-page()
#include "chapters/contributors.typ"

#set page(numbering: "1", number-align: center)
#counter(page).update(1)
#part-page("I", "基础与教程", "Fundamentals and Tutorials")
#for n in range(1, 7) {
  pagebreak(weak: true)
  include "chapters/ch" + (if n < 10 { "0" } else { "" }) + str(n) + ".typ"
}
#part-page("II", "进展与展望", "Progress and Perspectives")
#for n in range(7, 25) {
  pagebreak(weak: true)
  include "chapters/ch" + (if n < 10 { "0" } else { "" }) + str(n) + ".typ"
}
#pagebreak(weak: true)
#include "chapters/correction.typ"
#pagebreak(weak: true)
#include "chapters/index.typ"
