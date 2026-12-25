#show "…": it => text(font: "Noto Serif SC", it)
#import "../coverkit.typ": cover-page-kit
#import "template.typ": *
#show: book

#cover-page-kit((
  layout: "light", motif: "contours", seed: 4,
  bg: rgb("#f3efe6"), deep: rgb("#0e3b3e"), panel: rgb("#125457"), ink: rgb("#14343a"), subink: rgb("#64706c"), accent: rgb("#1f7a74"), accent2: rgb("#e8c78f"), m1: rgb("#d9c58f"), m2: rgb("#f0b06a"), m3: rgb("#125457"),
  size: 44pt,
  subsize: 19pt,
  series: "ROUTLEDGE · DATA SCIENCE",
  title: ("空间数据科学",),
  zhsub: "基于 R 的应用",
  orig: "Spatial Data Science: With Applications in R",
  tags: "空间数据 · R · 地理信息 · 空间统计",
  authors: "埃德泽·佩贝斯马　罗杰·比万德　著",
  authors_orig: "Edzer Pebesma · Roger Bivand · Routledge · 2023",
  pub: "Routledge　·　2023",
  foot: "中文全译本",
))
#title-page()

#set page(numbering: "i")
#counter(page).update(1)
#toc-page()

#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/00_front.typ"
#include "chapters/part1.typ"
#include "chapters/ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/part2.typ"
#include "chapters/ch07.typ"
#include "chapters/ch08.typ"
#include "chapters/ch09.typ"
#include "chapters/part3.typ"
#include "chapters/ch10.typ"
#include "chapters/ch11.typ"
#include "chapters/ch12.typ"
#include "chapters/ch13.typ"
#include "chapters/ch14.typ"
#include "chapters/ch15.typ"
#include "chapters/ch16.typ"
#include "chapters/ch17.typ"
#include "chapters/appA.typ"
#include "chapters/appB.typ"
#include "chapters/appC.typ"
#include "chapters/references.typ"
