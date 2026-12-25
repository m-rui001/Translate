#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *

#show: book

// 封面与版权页不编页码
#set page(numbering: none, footer: none)
#cover-page()
#imprint-page()

// 目录：罗马数字页码
#set page(numbering: "i", footer: context [
  #set text(size: 8.8pt, fill: luma(125))
  #align(center)[#counter(page).display()]
])
#counter(page).update(1)
#toc-head
#v(0.55em)
#[
  #set text(size: 8.9pt)
  #set par(leading: 0.55em, spacing: 0.55em, first-line-indent: 0pt)
  #outline(title: none, depth: 2, indent: auto)
]

// 前置部分（继续罗马数字）
#include "chapters/ch00_front.typ"

// 正文：阿拉伯数字页码从 1 开始
#pagebreak()
#set page(numbering: "1", footer: context [
  #set text(size: 8.8pt, fill: luma(125))
  #align(center)[#counter(page).display()]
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
#include "chapters/ch14.typ"
#include "chapters/ch15.typ"
#include "chapters/ch16.typ"
#include "chapters/ch17.typ"
