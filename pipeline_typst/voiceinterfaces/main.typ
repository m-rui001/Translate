#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *

#show: book
#include "frontmatter.typ"

#set page(numbering: "i", header: none)
#counter(page).update(1)

#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/ch01.typ"
#partpage[第一编　希伯来语论元结构]
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#partpage[第二编　跨语言的推论]
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"

#pagebreak(weak: true)
#heading(level: 1, outlined: true, bookmarked: true)[参考文献]
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt)
#set par(first-line-indent: 0pt, leading: 0.72em, spacing: 0.5em)
#bibliography("refs.bib", style: "chicago-author-date", title: none, full: true)
