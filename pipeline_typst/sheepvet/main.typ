#import "./coverkit.typ": cover-page-kit
#import "template.typ": *
#import "figures.typ": *

#show: book

#set page(numbering: none, footer: none)
#cover-page-kit((
  layout: "split", motif: "contours", seed: 5,
  bg: rgb("#f5efe2"), deep: rgb("#132e2b"), ink: rgb("#fbf5e8"), subink: rgb("#6f6a5e"), accent: rgb("#d9a45a"), accent2: rgb("#e6c78f"), accent_ink: rgb("#a06a25"), bodyink: rgb("#142a28"), m1: rgb("#1b4a44"), m2: rgb("#b06a2c"), m3: rgb("#f5efe2"),
  size: 44pt,
  series: "UNIVERSITY OF ADELAIDE PRESS",
  title: ("绵羊兽医实践",),
  orig: "The Practice of Sheep Veterinary Medicine",
  tags: "兽医 · 绵羊 · 群体健康 · 临床实践",
  authors: "Kym Abbott　著",
  authors_orig: "University of Adelaide Press · 2018",
  pub: "University of Adelaide Press　·　2018",
  foot: "开放获取 · 中文全译本",
))
#title-page()
#copyright-page()

// 目录：罗马数字页码
#set page(numbering: "i", footer: context [
  #set text(size: 9pt, fill: luma(120))
  #align(center)[#counter(page).display()]
])
#counter(page).update(1)
#align(center)[
  #set par(first-line-indent: 0pt)
  #text(font: ("Noto Sans SC", "Times New Roman"), size: 20pt, weight: "bold", fill: accent)[目　录]
]
#v(0.55em)
#outline(title: none, depth: 1, indent: auto)

// 正文
#pagebreak()
#set page(numbering: "1", footer: context [
  #set text(size: 9pt, fill: luma(120))
  #align(center)[#counter(page).display()]
])
#counter(page).update(1)

#include "chapters/front.typ"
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
