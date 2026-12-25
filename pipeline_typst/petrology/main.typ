#show "…": it => text(font: "Noto Serif SC", it)
#import "../coverkit.typ": cover-page-kit
#import "template.typ": *

#show: book

// ===== 封面 =====
#set page(numbering: none, margin: (x: 2.2cm, y: 2.4cm))
#cover-page-kit((
  layout: "dark", motif: "crystal", seed: 3,
  bg: rgb("#1a1d21"), deep: rgb("#1a1d21"), panel: rgb("#24282d"), ink: rgb("#f5f1ea"), subink: rgb("#a9b3bf"), accent: rgb("#e88b3a"), accent2: rgb("#9fb3c8"), m1: rgb("#c9d3de"), m2: rgb("#e88b3a"), m3: rgb("#24282d"),
  size: 44pt,
  subsize: 17pt,
  series: "OPEN TEXTBOOK · PETROLOGY",
  title: ("开放岩石学",),
  zhsub: "火成岩与变质岩及其过程导论",
  orig: "Petrology: An Introduction to Igneous and Metamorphic Rocks and Processes",
  tags: "岩石学 · 火成岩 · 变质岩 · 矿物 · 地质过程",
  authors: "德克斯特·珀金斯　著",
  authors_orig: "Dexter Perkins · University of North Dakota · 2022",
  pub: "2022",
  foot: "开放获取 · 中文全译本",
))
#pagebreak()
#set page(margin: (x: 2.25cm, top: 2.35cm, bottom: 2.2cm))

// ===== 前置部分（罗马数字页码）=====
#set page(numbering: "i")
#counter(page).update(1)
#include "chapters/front.typ"

// ===== 目录 =====
#set par(first-line-indent: 0pt)
#show outline.entry: set par(first-line-indent: 0pt, justify: false, leading: 0.65em)
#outline(title: [目　录], depth: 2, indent: auto)
#set par(justify: true, leading: 0.85em, spacing: 0.8em, first-line-indent: (amount: 2em, all: true))

// ===== 正文（阿拉伯数字页码从 1 开始）=====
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
#include "chapters/ch13.typ"
#include "chapters/ch14.typ"
#include "chapters/ch15.typ"
#include "chapters/ch16.typ"

#ch-title[参考文献]

原书各章在线版本（Open Petrology，opengeology.org）：
#nlist(
  [Open Petrology – Free Textbook for College-Level Petrology Courses],
  [1 Introduction to Petrology – Open Petrology],
  [2 Igneous Rocks – Open Petrology],
  [3 Magma, Melting, and Crystallization – Open Petrology],
  [4 Volcanoes and Volcanic Rocks – Open Petrology],
  [5 Explosive Volcanic Eruptions and Related Hazards – Open Petrology],
  [6 Volcanic Landforms – Open Petrology],
  [7 Plutons and Plutonic Rocks – Open Petrology],
  [8 Phase Equilibria and Phase Diagrams – Open Petrology],
  [9 Introduction to Metamorphism – Open Petrology],
  [10 Different Kinds of Metamorphic Rocks – Open Petrology],
  [11 Metamorphic Equilibria – Open Petrology],
  [12 Metamorphic Thermodynamics – Open Petrology],
  [13 Metamorphism of Mafic and Ultramafic Rocks – Open Petrology],
  [14 Metamorphism of Pelitic Rocks – Open Petrology],
  [15 Metamorphism of Calcareous Rocks – Open Petrology],
  [16 Photo Gallery of Rocks in Hand Specimen and Thin Section – Open Petrology],
)
