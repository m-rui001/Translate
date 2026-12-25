#show "…": it => text(font: "Noto Serif SC", it)
#import "_b1_cover.typ": b1-cover
#import "template.typ": *
#show: book

#set document(
  title: "可微编程要义",
  author: ("Mathieu Blondel", "Vincent Roulet"),
)

// 封面
#b1-cover(
  layout: "dark",
  motif: "flow",
  bg: rgb("#101a33"),
  bg2: rgb("#1b2c55"),
  accent: rgb("#7cc4e8"),
  paper: rgb("#f1f4f8"),
  ink: rgb("#10162a"),
  light-ink: rgb("#cfd9e6"),
  serif: false,
  tag: "DIFFERENTIABLE PROGRAMMING · 可微编程",
  title: "可微编程要义",
  subtitle: "",
  orig: "The Elements of Differentiable Programming",
  authors: "Mathieu Blondel　Vincent Roulet　著",
  translator: "坟头草　译",
  source: "原著：作者自出版，2026",
  foot-right: "中文全译本 · 坟头草译",
  title-size: 44pt,
  sub-size: 18pt,
  auth-size: 10.8pt,
  en-size: 9pt,
  motif-x: 104mm,
  motif-y: 114mm,
  motif-scale: 0.98,
)

// 摘要
#page(numbering: none)[
  #abstract-title
  #include "chapters/abstract.typ"
]

// 目录
#pagebreak(weak: true)
#set page(numbering: none)
#set heading(numbering: none)
#outline(title: [目录], depth: 3, indent: auto)
#set heading(numbering: (..nums) => {
  let n = nums.pos()
  if n.len() == 1 { "第 " + str(n.at(0)) + " 章" }
  else if n.len() == 2 { str(n.at(0)) + "." + str(n.at(1)) }
  else if n.len() == 3 { str(n.at(0)) + "." + str(n.at(1)) + "." + str(n.at(2)) }
  else if n.len() == 4 { str(n.at(0)) + "." + str(n.at(1)) + "." + str(n.at(2)) + "." + str(n.at(3)) }
  else if n.len() == 5 { "" }
  else { n.map(str).join(".") }
})
#set page(numbering: "1")

// 符号说明
#include "chapters/ch00_notation.typ"

// 正文
#include "parts/part0.typ"
#include "parts/part1.typ"
#include "parts/part2.typ"
#include "parts/part3.typ"
#include "parts/part4.typ"
#include "parts/part5.typ"

// 致谢与参考文献
#include "chapters/ack.typ"
#pagebreak(weak: true)
#set heading(numbering: none)
#heading(level: 1, numbering: none)[参考文献]
#bibliography("references.bib", title: none)
