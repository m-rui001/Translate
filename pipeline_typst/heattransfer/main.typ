#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *
#import "figures.typ": *
#import "cover_b2.typ": b2cover-page

#show: book

// ---------------- 封面 / 扉页 / 版权 ----------------
#set page(numbering: none)
#b2cover-page()
#title-page()
#copyright-page()

// ---------------- 前置部分（罗马数字页码） ----------------
#set page(numbering: "i")
#counter(page).update(1)
#include "chapters/ch00.typ"

// ---------------- 目录 ----------------
#toc-page()

// ---------------- 正文（阿拉伯页码） ----------------
#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)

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
#include "chapters/appA.typ"
#include "chapters/appB.typ"
#include "chapters/appC.typ"
#include "chapters/citation.typ"
#include "chapters/subject.typ"
