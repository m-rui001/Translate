#show "…": it => text(font: "Noto Serif SC", it)
#import "../coverkit.typ": cover-page-kit
#import "template.typ": *
#import "figures.typ": *
#import "chapters/ch01.typ": *

#show: book

#set page(numbering: none, footer: none)
#cover-page-kit((
  layout: "light", motif: "crystal", seed: 8,
  bg: rgb("#f4efe6"), deep: rgb("#2a2420"), panel: rgb("#3a302a"), ink: rgb("#2a221c"), subink: rgb("#6f655c"), accent: rgb("#a64b24"), accent2: rgb("#e6c08a"), m1: rgb("#d9b28a"), m2: rgb("#cf6a34"), m3: rgb("#3a302a"),
  size: 36pt,
  series: "SPRINGER · CIVIL ENGINEERING",
  title: ("预应力混凝土结构中的", "钢绞线腐蚀"),
  orig: "Strand Corrosion in Prestressed Concrete Structures",
  tags: "预应力混凝土 · 钢绞线 · 腐蚀 · 结构耐久性",
  authors: "王磊　著",
  authors_orig: "Springer Nature Singapore · 2023",
  pub: "Springer　·　2023",
  foot: "开放获取 · CC BY 4.0",
))
#title-page()

#set page(numbering: "i", footer: context [
  #set text(size: 9pt, fill: luma(120))
  #align(center)[#counter(page).display()]
])
#counter(page).update(1)
#include "chapters/front.typ"

#pagebreak()
#set par(first-line-indent: 0pt)
#show outline.entry: set par(first-line-indent: 0pt, justify: false, leading: 0.66em)
#align(center)[
  #text(font: ("Noto Sans SC", "Times New Roman"), size: 20pt, weight: "bold", fill: accent)[目　录]
]
#v(0.55em)
#outline(title: none, depth: 2, indent: auto)
#set par(justify: true, leading: 0.85em, spacing: 0.8em, first-line-indent: (amount: 2em, all: true))

#pagebreak()
#set page(numbering: "1", footer: context [
  #set text(size: 9pt, fill: luma(120))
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
