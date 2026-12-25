#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *
#import "cover_b2.typ": b2cover-page
#show: book

#b2cover-page()
#title-page()
#copyright-page()

// ---------- 前置部分（罗马数字页码）----------
#pagebreak()
#set page(numbering: "i")
#counter(page).update(1)

#align(center)[
  #set par(first-line-indent: 0pt)
  #text(font: ("Noto Sans SC", "Times New Roman"), size: 22pt, weight: "bold", fill: accent)[目　录]
]
#v(0.5em)
#show outline.entry.where(level: 1): set text(weight: "bold", size: 10.8pt)
#show outline.entry.where(level: 2): set text(size: 10.2pt)
#outline(title: none, depth: 2, indent: auto)

#include "chapters/ch00.typ"

// ---------- 正文（阿拉伯数字页码，从 1 开始）----------
#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)

= 第一部分　新兴理论框架
#include "chapters/ch01.typ"
#include "chapters/ch02.typ"

= 第二部分　生命阶段
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"
#include "chapters/ch08.typ"

= 第三部分　若干重大健康状况与问题的生命历程起源及后果
#include "chapters/ch09.typ"
#include "chapters/ch10.typ"
#include "chapters/ch11.typ"
#include "chapters/ch12.typ"
#include "chapters/ch13.typ"
#include "chapters/ch14.typ"
#include "chapters/ch15.typ"
#include "chapters/ch16.typ"

= 第四部分　生命历程健康发育的横向议题
#include "chapters/ch17.typ"
#include "chapters/ch18.typ"
#include "chapters/ch19.typ"
#include "chapters/ch20.typ"

= 第五部分　方法论进路
#include "chapters/ch21.typ"
#include "chapters/ch22.typ"
#include "chapters/ch23.typ"
#include "chapters/ch24.typ"
#include "chapters/ch25.typ"

= 第六部分　未来方向
#include "chapters/ch26.typ"
#include "chapters/ch27.typ"
