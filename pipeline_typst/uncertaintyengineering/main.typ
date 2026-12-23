#import "./coverkit.typ": cover-page-kit
#import "template.typ": *

#show: book

// ---------------- 封面 / 扉页 / 版权 ----------------
#set page(numbering: none)
#cover-page-kit((
  layout: "split", motif: "gears", seed: 4,
  bg: rgb("#f3efe6"), deep: rgb("#1b2530"), ink: rgb("#f7f4ec"), subink: rgb("#6b6b66"), accent: rgb("#e0a45a"), accent2: rgb("#ebd2a6"), accent_ink: rgb("#9a6424"), bodyink: rgb("#1c2732"), m1: rgb("#25384a"), m2: rgb("#b0742e"), m3: rgb("#f3efe6"),
  size: 38pt,
  series: "SPRINGER TRACTS IN MECHANICAL ENGINEERING",
  title: ("驾驭机械工程中的", "不确定性"),
  orig: "Mastering Uncertainty in Mechanical Engineering",
  tags: "机械工程 · 不确定性 · 鲁棒设计 · 优化",
  authors: "Peter F. Pelz 等　编",
  authors_orig: "Pelz · Groche · Pfetsch · Schaeffner · Springer 2021",
  pub: "Springer　·　2021",
  foot: "开放获取 · CC BY 4.0",
))
#title-page()
#copyright-page()

// ---------------- 前置部分（罗马数字页码） ----------------
#set page(numbering: "i")
#counter(page).update(1)
#include "chapters/front.typ"

// ---------------- 目录 ----------------
#pagebreak(weak: true)
#toc-page()

// ---------------- 正文（阿拉伯页码） ----------------
#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch03b.typ"
#include "chapters/ch04.typ"
#include "chapters/ch04b.typ"
#include "chapters/ch04c.typ"
#include "chapters/refs04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"
#include "chapters/ch08_correction.typ"
#include "chapters/ch09_glossary.typ"
