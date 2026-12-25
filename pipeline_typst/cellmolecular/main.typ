#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *

#show: book

// ===== 封面 =====
#set page(numbering: none, margin: (x: 2.2cm, y: 2.4cm))
#cover()
#set page(margin: (x: 2.25cm, top: 2.35cm, bottom: 2.2cm))

// ===== 前置部分（罗马数字页码）=====
#set page(numbering: "i")
#counter(page).update(1)
#include "chapters/front.typ"

// ===== 目录 =====
#pagebreak()
#set par(first-line-indent: 0pt)
#show outline.entry: set par(first-line-indent: 0pt, justify: false, leading: 0.65em)
#outline(title: [目　录], depth: 2, indent: auto)
#set par(justify: true, leading: 0.85em, spacing: 0.8em, first-line-indent: (amount: 2em, all: true))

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
#include "chapters/epilogue.typ"
#include "chapters/appendix1.typ"
#include "chapters/appendix2.typ"
