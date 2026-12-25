#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *
#import "figures.typ": *
#import "cover_b2.typ": b2cover-page

#show: book

// ---------------- 封面 / 扉页 / 版权 ----------------
#set page(numbering: none)
#b2cover-page()
#title_page()
#copyright_page()

// ---------------- 前置部分（罗马数字页码） ----------------
#set page(numbering: "i")
#counter(page).update(1)
#include "chapters/00_front.typ"

// ---------------- 目录 ----------------
#toc_page()

// ---------------- 正文（阿拉伯页码） ----------------
#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)

#part_page("I", "水力学基础", "水 · 流体性质 · 流体静力学 · 运动学 · 动力学 · 相似性")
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
#include "chapters/ch12.typ"
#include "chapters/ch13.typ"
#include "chapters/ch14.typ"
#include "chapters/ch15.typ"

#include "chapters/ch16.typ"
#include "chapters/ch17.typ"

#include "chapters/ch18.typ"
#include "chapters/ch19.typ"
#include "chapters/ch20.typ"
#include "chapters/ch21.typ"

#include "chapters/appendixA.typ"
#include "chapters/references.typ"
