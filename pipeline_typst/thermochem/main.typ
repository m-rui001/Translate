#show "…": it => text(font: "Noto Serif SC", it)
#import "../coverkit.typ": cover-page-kit
#import "template.typ": *
#import "figures.typ": *

#show: book

// 封面与扉页不编页码
#set page(numbering: none, footer: none)
#cover-page-kit((
  layout: "light", motif: "crystal", seed: 9,
  bg: rgb("#f4f1e8"), deep: rgb("#3a2430"), panel: rgb("#4a2c3a"), ink: rgb("#33202a"), subink: rgb("#6f6468"), accent: rgb("#9c3b48"), accent2: rgb("#e6c79a"), m1: rgb("#e3c59c"), m2: rgb("#e09a6a"), m3: rgb("#4a2c3a"),
  size: 44pt,
  subsize: 18pt,
  series: "OPEN TEXTBOOK · PHYSICAL CHEMISTRY",
  title: ("热力学与化学",),
  zhsub: "第二版",
  orig: "Thermodynamics and Chemistry",
  tags: "热力学 · 化学 · 相平衡 · 化学势",
  authors: "Howard DeVoe　著",
  authors_orig: "University of Maryland · 2020",
  pub: "2020",
  foot: "开放获取 · 中文全译本",
))
#title-page()

// 目录：罗马数字页码
#set page(numbering: "i", footer: context [#set text(size: 9pt, fill: luma(120)); #align(center)[#counter(page).display()]])
#counter(page).update(1)
#align(center)[
  #set par(first-line-indent: 0pt)
  #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 20pt, weight: "bold", fill: accent)[目　录]
]
#v(0.55em)
#outline(title: none, depth: 2, indent: auto)

// 正文：阿拉伯数字页码从 1 开始
#pagebreak()
#set page(numbering: "1", footer: context [#set text(size: 9pt, fill: luma(120)); #align(center)[#counter(page).display()]])
#counter(page).update(1)

#include "chapters/ch00.typ"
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
#include "chapters/appA.typ"
#include "chapters/appB.typ"
#include "chapters/appC.typ"
#include "chapters/appD.typ"
#include "chapters/appE.typ"
#include "chapters/appF.typ"
#include "chapters/appG.typ"
#include "chapters/appH.typ"
#include "chapters/references.typ"
