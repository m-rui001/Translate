#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *
#show: book

#cover-page()
#title-page()
#copyright-page()
#toc-page()

#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/00_front.typ"
#include "chapters/01_sum.typ"
#include "chapters/02_measuring.typ"
#include "chapters/03_designs.typ"
#include "chapters/04_diagnostics.typ"
#include "chapters/05_wrecking.typ"
#include "chapters/06_sg_measuring.typ"
#include "chapters/07_sg_designs.typ"
#include "chapters/08_sg_diagnostics.typ"
