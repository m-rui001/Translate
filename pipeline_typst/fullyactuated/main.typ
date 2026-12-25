#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *
#import "cover_b2.typ": b2cover-page
#show: book
#set document(title: "全驱系统方法（第一卷）：全局全驱系统", author: "Guang-Ren Duan")
#b2cover-page()
#set page(numbering: "i")
#counter(page).update(1)
#include "frontmatter.typ"
#set page(numbering: "1")
#counter(page).update(1)
#include "ch01.typ"
#include "part1.typ"
#include "ch02.typ"
#include "ch03.typ"
#include "part2.typ"
#include "ch04.typ"
#include "ch05.typ"
#include "part3.typ"
#include "ch06.typ"
#include "ch07.typ"
#include "ch08.typ"
#include "ch09.typ"
#include "ch10.typ"
#include "part4.typ"
#include "ch11.typ"
#include "ch12.typ"
#include "appA.typ"
#include "appB.typ"
#pagebreak()
#counter(page).update(1)
#include "refs.typ"
#include "index.typ"
