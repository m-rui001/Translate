#show "…": it => text(font: "Noto Serif SC", it)
#import "../coverkit.typ": cover-page-kit
#import "template.typ": *
#show: book

#cover-page-kit((
  layout: "dark", motif: "mesh", seed: 7,
  bg: rgb("#0b1f2a"), deep: rgb("#0b1f2a"), panel: rgb("#12313f"), ink: rgb("#f2f4ee"), subink: rgb("#a9c1cc"), accent: rgb("#6fc3b8"), accent2: rgb("#e6b45e"), m1: rgb("#6fc3b8"), m2: rgb("#e6b45e"), m3: rgb("#12313f"),
  size: 40pt,
  series: "BIRKHÄUSER · NUMERICAL ANALYSIS",
  title: ("稀疏线性系统算法",),
  orig: "Algorithms for Sparse Linear Systems",
  tags: "数值线性代数 · 稀疏矩阵 · 迭代法 · 科学计算",
  authors: "Jennifer Scott　Miroslav Tůma　著",
  authors_orig: "Birkhäuser · 2023",
  pub: "Birkhäuser　·　2023",
  foot: "开放获取 · CC BY 4.0",
))
#title-page()

#set page(numbering: "i")
#counter(page).update(1)
#align(center)[
  #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 22pt, weight: "bold", fill: accent)[目　录]
]
#v(0.6em)
#outline(title: none, depth: 2, indent: auto)

#pagebreak()
#include "chapters/front.typ"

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
#include "chapters/refs.typ"
#include "chapters/index.typ"
