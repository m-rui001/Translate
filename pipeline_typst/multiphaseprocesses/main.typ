#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *
#import "cover_b2.typ": b2cover-page

#show: book

// ===== 封面 =====
#set page(numbering: none, margin: (x: 2.2cm, y: 2.4cm))
#b2cover-page()
#pagebreak()
#set page(margin: (x: 2.25cm, top: 2.35cm, bottom: 2.2cm))

// ===== 前置部分（罗马数字页码）=====
#set page(numbering: "i")
#counter(page).update(1)
#include "chapters/front.typ"

// ===== 目录（由 front.typ 中的 outline 生成）=====

// ===== 正文（阿拉伯数字页码从 1 开始）=====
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
#include "chapters/index.typ"
