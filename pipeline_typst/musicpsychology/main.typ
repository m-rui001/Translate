#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *
#import "cover_b2.typ": b2cover-page
#show: book

#b2cover-page()
#title-page()

#set page(numbering: "i")
#counter(page).update(1)
#align(center)[#text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 21pt, weight: "bold", fill: accent)[目　录]]
#v(0.6em)
#outline(title: none, depth: 2, indent: auto)

#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/front.typ"
#include "chapters/ch01.typ"
#part-heading("一", [音乐审美与情感体验])
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#part-heading("二", [音乐语境中的聆听])
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"
#part-heading("三", [表演与实践中的音乐认知])
#include "chapters/ch08.typ"
#include "chapters/ch09.typ"
#include "chapters/ch10.typ"
#include "chapters/ch11.typ"
#part-heading("四", [音乐家的心理学：从动机与人格到应对挑战与焦虑])
#include "chapters/ch12.typ"
#include "chapters/ch13.typ"
#include "chapters/ch14.typ"
#include "chapters/ch15.typ"
#include "chapters/ch16.typ"
#include "chapters/ch17.typ"
#include "chapters/index.typ"
