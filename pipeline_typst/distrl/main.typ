#show "…": it => text(font: "Noto Serif SC", it)
#import "_b1_cover.typ": b1-cover
// 《分布强化学习》中文译本
// Marc G. Bellemare, Will Dabney, Mark Rowland 著；坟头草 译
// Typst 0.15+
#import "/template.typ": book, chp, heading-numbering

#show: book

// ================= 封面 =================
#b1-cover(
  layout: "dark",
  motif: "curve",
  bg: rgb("#2e1a3e"),
  bg2: rgb("#4a2b5e"),
  accent: rgb("#f0a35e"),
  paper: rgb("#f6f1ec"),
  ink: rgb("#1e1628"),
  light-ink: rgb("#cfd9e6"),
  serif: false,
  tag: "REINFORCEMENT LEARNING · 强化学习",
  title: "分布强化学习",
  subtitle: "",
  orig: "Distributional Reinforcement Learning",
  authors: "Marc G. Bellemare　Will Dabney　Mark Rowland　著",
  translator: "坟头草　译",
  source: "原著：The MIT Press，2023",
  foot-right: "中文全译本 · 坟头草译",
  title-size: 44pt,
  sub-size: 18pt,
  auth-size: 10pt,
  en-size: 9pt,
  motif-x: 104mm,
  motif-y: 114mm,
  motif-scale: 0.98,
)
#set text(size: 10pt)
#outline(
  title: [#text(size: 19pt, weight: "bold", fill: rgb("#1a3c6e"))[目录]],
  depth: 2,
)

// ================= 前言（不编号） =================
#set heading(numbering: none)
#include "/chapters/preface.typ"

// ================= 正文各章 =================
#set heading(numbering: heading-numbering)
#counter(heading).update(0)
#include "/chapters/ch01.typ"

#counter(heading).update(1)
#include "/chapters/ch02.typ"

#counter(heading).update(2)
#include "/chapters/ch03.typ"

#counter(heading).update(3)
#include "/chapters/ch04.typ"

#counter(heading).update(4)
#include "/chapters/ch05.typ"

#counter(heading).update(5)
#include "/chapters/ch06.typ"

#counter(heading).update(6)
#include "/chapters/ch07.typ"

#counter(heading).update(7)
#include "/chapters/ch08.typ"

#counter(heading).update(8)
#include "/chapters/ch09.typ"

#counter(heading).update(9)
#include "/chapters/ch10.typ"

#counter(heading).update(10)
#include "/chapters/ch11.typ"

// ================= 记号表与参考文献 =================
#set heading(numbering: none)
#counter(heading).update(0)
#include "/chapters/notation.typ"

#include "/chapters/references.typ"
