#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *
#import "figures.typ": *
#import "refs.typ": *

#show: book

// 封面与扉页不编页码
#set page(numbering: none, footer: none)
#cover-page()
#title-page()
#copyright-page()
#dedication-page()

// 前言、致谢、缩写与符号
#include "chapters/front.typ"

// 目录：罗马数字页码
#pagebreak()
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
#include "chapters/ch14.typ"
#include "chapters/ch15.typ"
#include "chapters/ch16.typ"
#include "chapters/appA.typ"
#include "chapters/appB.typ"
#include "chapters/appC.typ"
#include "chapters/appD.typ"
#include "chapters/appE.typ"
#include "chapters/appF.typ"
#include "chapters/appG.typ"
#include "chapters/appH.typ"
#include "chapters/appI.typ"
#include "chapters/appJ.typ"
#include "chapters/appK.typ"
#include "chapters/appL.typ"
#include "chapters/appM.typ"
#include "chapters/index.typ"
