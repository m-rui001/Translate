#show "…": it => text(font: "Noto Serif SC", it)
// 超越媒介边界（第一卷）：多模态媒介间的跨媒介关系
// Lars Elleström 编，坟头草 译
#import "template.typ": *
#import "figures.typ": *

#show: book

#include "frontmatter.typ"

// 第一页正文页码重置
#set page(numbering: "1")
#counter(page).update(1)

#part("I", [模型])

#include "chapters/ch01.typ"

#part("II", [媒介整合])

#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"
#include "backmatter_index.typ"
