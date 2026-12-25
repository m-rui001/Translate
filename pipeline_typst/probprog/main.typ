#show "…": it => text(font: "Noto Serif SC", it)
#import "../coverkit.typ": cover-page-kit
// 概率编程导论（An Introduction to Probabilistic Programming）中文译本
// Typst 0.15.1
#import "template.typ": *
#show: book

#set document(
  title: "概率编程导论",
  author: ("Jan-Willem van de Meent", "Brooks Paige", "Hongseok Yang", "Frank Wood", "坟头草 译"),
)

#cover-page-kit((
  layout: "dark", motif: "tree", seed: 5,
  bg: rgb("#141a3a"), deep: rgb("#141a3a"), panel: rgb("#1e2750"), ink: rgb("#f4f2fb"), subink: rgb("#b3b8d8"), accent: rgb("#e2aa52"), accent2: rgb("#8f9be8"), m1: rgb("#8f9be8"), m2: rgb("#e2aa52"), m3: rgb("#1e2750"),
  size: 44pt,
  series: "PROBABILISTIC PROGRAMMING · LECTURE NOTES",
  title: ("概率编程导论",),
  orig: "An Introduction to Probabilistic Programming",
  tags: "概率编程 · 贝叶斯推断 · 概率模型 · 机器学习",
  authors: "Jan-Willem van de Meent 等　著",
  authors_orig: "van de Meent · Paige · Yang · Wood (2021)",
  pub: "arXiv:1809.10756　·　2021",
  foot: "中文全译本",
))

// ================= 翻译说明 =================
#page(header: none, footer: none)[
  #set par(first-line-indent: 2em)
  #align(center)[#text(size: 16pt, weight: "bold", font: ("Arial", "Noto Sans SC"))[翻译说明]]
  #v(0.6em)
  本书是 Jan-Willem van de Meent、Brooks Paige、Hongseok Yang 与 Frank Wood 所著 *An Introduction to Probabilistic Programming*（arXiv:1809.10756v2，2021 年 10 月 19 日版）的中文全译本，面向具有概率机器学习或程序设计语言本科基础的读者，既可作为概率编程的研究生入门教材，也可作为设计与实现概率编程系统的参考。

  译文完整保留原书的章节结构、数学公式、伪代码、算法、程序示例、图表与参考文献。术语尽量统一：*probabilistic programming* 译为“概率编程”，*conditioning* 译为“条件化”，*inference* 译为“推断”，*evaluator* 译为“求值器”，*graphical model* 译为“图模型”，*factor graph* 译为“因子图”，*importance sampling* 译为“重要性采样”，*sequential Monte Carlo* 译为“序贯蒙特卡洛”，*variational inference* 译为“变分推断”，*Hamiltonian Monte Carlo* 译为“哈密顿蒙特卡洛”，*automatic differentiation* 译为“自动微分”，*continuation-passing style* 译为“续体传递风格”，*addressing transformation* 译为“地址化变换”，*amortized inference* 译为“摊销推断”，*higher-order* / *first-order* 分别译为“高阶”与“一阶”。程序代码保留原文的 Lisp/Clojure 风格标识符，算法伪代码中的说明文字与注释译为中文。图 3.1 使用 CeTZ 重绘，其余插图沿用原书图示并按原编号编排。公式采用 Typst 数学排版。少量原文笔误（如交叉引用标签拼写）已结合上下文修正。
]

// ================= 目录 =================
#page(header: none, footer: none)[
  #set par(first-line-indent: 0em)
  #align(center)[#text(size: 18pt, weight: "bold", font: ("Arial", "Noto Sans SC"))[目　录]]
  #v(0.5em)
  #outline(title: none, depth: 3, indent: 1.2em)
]

// ================= 摘要与致谢 =================
= 摘要
#include "front_abstract.typ"

= 致谢
#include "front_ack.typ"

= 符号说明
#include "front_notation.typ"

// ================= 正文 =================
#include "ch1.typ"
#include "ch2.typ"
#include "ch3.typ"
#include "ch4.typ"
#include "ch5.typ"
#include "ch6.typ"
#include "ch7.typ"
#include "ch8.typ"
#include "ch9.typ"

// ================= 参考文献 =================
#include "refs.typ"
