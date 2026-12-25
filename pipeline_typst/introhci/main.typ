#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *
#import "cover_b2.typ": b2cover-page

#show: book

// ===== 封面 =====
#b2cover-page()
#pagebreak()

// ===== 前置部分（罗马数字页码）=====
#set page(margin: (x: 2.25cm, top: 2.35cm, bottom: 2.2cm))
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

#partpage([第一部分], [人机交互概览], [Overview of Human–Computer Interaction])
#include "chapters/ch01.typ"

#partpage([第二部分], [理解人], [Understanding People])
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"
#include "chapters/ch08.typ"
#include "chapters/ch09.typ"

#partpage([第三部分], [用户研究], [User Research])
#include "chapters/ch10.typ"
#include "chapters/ch11.typ"
#include "chapters/ch12.typ"
#include "chapters/ch13.typ"
#include "chapters/ch14.typ"
#include "chapters/ch15.typ"

#partpage([第四部分], [理解交互], [Understanding Interaction])
#include "chapters/ch16.typ"
#include "chapters/ch17.typ"
#include "chapters/ch18.typ"
#include "chapters/ch19.typ"
#include "chapters/ch20.typ"
#include "chapters/ch21.typ"
#include "chapters/ch22.typ"

#partpage([第五部分], [用户界面], [User Interfaces])
#include "chapters/ch23.typ"
#include "chapters/ch24.typ"
#include "chapters/ch25.typ"
#include "chapters/ch26.typ"
#include "chapters/ch27.typ"
#include "chapters/ch28.typ"
#include "chapters/ch29.typ"

#partpage([第六部分], [设计], [Design])
#include "chapters/ch30.typ"
#include "chapters/ch31.typ"
#include "chapters/ch32.typ"
#include "chapters/ch33.typ"

#partpage([第七部分], [工程], [Engineering])
#include "chapters/ch34.typ"
#include "chapters/ch35.typ"
#include "chapters/ch36.typ"
#include "chapters/ch37.typ"
#include "chapters/ch38.typ"
#include "chapters/ch39.typ"

#partpage([第八部分], [评估], [Evaluation])
#include "chapters/ch40.typ"
#include "chapters/ch41.typ"
#include "chapters/ch42.typ"
#include "chapters/ch43.typ"
#include "chapters/ch44.typ"

#partpage([第九部分], [结语], [Conclusion])
#include "chapters/ch45.typ"
#include "chapters/ch46.typ"

#include "chapters/refs.typ"
#include "chapters/index.typ"
