#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *
#show: book

#cover-page()
#title-page()
#copyright-page()

#set page(numbering: "i", header: none)
#counter(page).update(1)
#toc-page()

#pagebreak(weak: true)
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/front00_preface.typ"
#include "chapters/front01_guide.typ"
#include "chapters/front02_contributors.typ"

#include "chapters/part1.typ"
#include "chapters/ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/part2.typ"
#include "chapters/ch07.typ"
#include "chapters/ch08.typ"
#include "chapters/ch09.typ"
#include "chapters/ch10.typ"
#include "chapters/ch11.typ"
#include "chapters/ch12.typ"

#include "chapters/back00_credits.typ"
#include "chapters/back01_glossary.typ"
#include "chapters/back02_references.typ"
#include "chapters/back03_index.typ"
