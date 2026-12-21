#import "template.typ": *
#show: book
#set page(numbering: none, footer: none)
#cover-page()
#imprint-page()
#set page(numbering: "i")
#counter(page).update(1)
#toc-head
#outline(title: none, depth: 2, indent: auto)
#include "chapters/ch00_front.typ"
#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)
#include "chapters/ch01.typ"
