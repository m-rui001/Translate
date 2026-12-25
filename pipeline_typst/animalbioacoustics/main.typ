#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *

#show: book

// 封面与扉页、版权页不编页码
#set page(numbering: none, footer: none)
#cover-page()
#title-page()
#imprint-page()

// 目录：罗马数字页码
#set page(numbering: "i", footer: context [
  #set text(size: 9pt, fill: luma(120))
  #align(center)[#counter(page).display("i")]
])
#counter(page).update(1)
#align(center)[
  #set par(first-line-indent: 0pt)
  #text(font: ("Noto Sans SC", "Times New Roman"), size: 20pt, weight: "bold", fill: accent)[目　录]
]
#v(0.55em)
#outline(title: none, depth: 2, indent: auto)

// 前置部分（继续罗马数字）
#include "chapters/ch00_front.typ"

// 正文：阿拉伯数字页码从 1 开始
#pagebreak()
#set page(numbering: "1", footer: context [
  #set text(size: 9pt, fill: luma(120))
  #align(center)[#counter(page).display("1")]
])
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
#include "chapters/index.typ"
