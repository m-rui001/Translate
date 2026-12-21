#import "template.typ": *
#show: book
#cover-page()
#title-page()
#license-page()
#toc-page()
#set page(numbering: "i")
#counter(page).update(3)
#include "chapters/front.typ"
#set page(numbering: "1")
#counter(page).update(1)
#in-body.update(true)
#include "chapters/ch01.typ"
