#show "…": it => text(font: "Noto Serif SC", it)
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
