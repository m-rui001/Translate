#import "template.typ": *

#show: book

// 封面与扉页不编页码
#set page(numbering: none, footer: none)
#cover-page()
#title-page()
#page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1fr)
  #align(center)[
    #set text(size: 13pt)
    #set par(leading: 1.0em)
    4　我的家人与朋友们，满怀爱意；\
    2　亚历克斯，那最重要的 1 个。
  ]
  #v(1fr)
]

// 目录：罗马数字页码
#set page(numbering: "i", footer: context [
  #set text(size: 8.8pt, fill: luma(120))
  #align(center)[#counter(page).display("i")]
])
#counter(page).update(1)
#align(center)[
  #set par(first-line-indent: 0pt)
  #text(font: ("Noto Sans SC", "Times New Roman"), size: 20pt, weight: "bold", fill: accent)[目　录]
]
#v(0.55em)
#outline(title: none, depth: 3, indent: auto)

// 正文：阿拉伯数字页码从 1 开始
#pagebreak()
#set page(numbering: "1", footer: context [
  #set text(size: 8.8pt, fill: luma(120))
  #align(center)[#counter(page).display("1")]
])
#counter(page).update(1)

#include "chapters/ch00_front.typ"
#include "chapters/ch01_ack.typ"
#include "chapters/ch02_intro.typ"
#include "chapters/ch03_part1.typ"
#include "chapters/ch04_ch1.typ"
#include "chapters/ch05_ch2.typ"
#include "chapters/ch06_part2.typ"
#include "chapters/ch07_ch3.typ"
#include "chapters/ch08_ch4.typ"
#include "chapters/ch09_concl.typ"
#include "chapters/ch10_biblio.typ"
#include "chapters/ch11_index.typ"
