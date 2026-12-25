#show "…": it => text(font: "Noto Serif SC", it)
#import "../coverkit.typ": cover-page-kit
#import "template.typ": *

#show: book

// ===== 封面 =====
#set page(numbering: none, margin: (x: 2.2cm, y: 2.2cm))
#cover-page-kit((
  layout: "split", motif: "helix", seed: 6,
  bg: rgb("#f7f0e8"), deep: rgb("#3a1220"), ink: rgb("#fbf3e6"), subink: rgb("#766a61"), accent: rgb("#ddad62"), accent2: rgb("#edcd9c"), accent_ink: rgb("#9c5a20"), bodyink: rgb("#33131f"), m1: rgb("#4a1a2c"), m2: rgb("#b3702a"), m3: rgb("#f7f0e8"),
  size: 42pt,
  subsize: 17pt,
  series: "SPRINGER · RADIOLOGY",
  title: ("放射生物学教程",),
  zhsub: "从辐射物理到临床与空间应用",
  orig: "Radiobiology Textbook",
  tags: "放射生物学 · 辐射物理 · 临床 · 空间医学",
  authors: "萨拉·巴图特　编",
  authors_orig: "Springer Cham · 2023",
  pub: "Springer　·　2023",
  foot: "开放获取 · CC BY 4.0",
))
#pagebreak()
#set page(margin: (left: 2.15cm, right: 2.32cm, top: 2.3cm, bottom: 2.1cm))

// ===== 前置部分（罗马数字页码）=====
#set page(numbering: "i")
#counter(page).update(1)
#include "chapters/front.typ"

// ===== 目录 =====
#pagebreak()
#set par(first-line-indent: 0pt)
#show outline.entry: set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
#outline(title: [目　录], depth: 2, indent: auto)
#set par(justify: true, leading: 0.85em, spacing: 0.75em, first-line-indent: (amount: 2em, all: true))

// ===== 正文（阿拉伯数字页码从 1 开始）=====
#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/ch01.typ"
#include "chapters/refs_01.typ"
#include "chapters/ch02.typ"
#include "chapters/refs_02.typ"
#include "chapters/ch03.typ"
#include "chapters/refs_03.typ"
#include "chapters/ch04.typ"
#include "chapters/refs_04.typ"
#include "chapters/ch05.typ"
#include "chapters/refs_05.typ"
#include "chapters/ch06.typ"
#include "chapters/refs_06.typ"
#include "chapters/ch07.typ"
#include "chapters/refs_07.typ"
#include "chapters/ch08.typ"
#include "chapters/refs_08.typ"
#include "chapters/ch09.typ"
#include "chapters/refs_09.typ"
#include "chapters/ch10.typ"
#include "chapters/refs_10.typ"
#include "chapters/ch11.typ"
#include "chapters/refs_11.typ"
#include "chapters/ch12.typ"
#include "chapters/refs_12.typ"
#include "chapters/index.typ"
