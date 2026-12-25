#show "…": it => text(font: "Noto Serif SC", it)
#import "_b1_cover.typ": b1-cover
// ============================================================
//  《计算认知神经科学》（第五版）中文译本 —— 主文件
//  Randall C. O'Reilly, Yuko Munakata, Michael J. Frank,
//  Thomas E. Hazy, and Contributors
//  Computational Cognitive Neuroscience, 5th Edition (2024, CC BY 4.0)
//  Typst 0.15.1
// ============================================================
#import "template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

#show: book

// ---------- 封面 ----------
#set page(header: none, numbering: none, margin: 0pt)
#b1-cover(
  layout: "dark",
  motif: "network",
  bg: rgb("#0d3b4f"),
  bg2: rgb("#14546b"),
  accent: rgb("#f2a65a"),
  paper: rgb("#f4f1ea"),
  ink: rgb("#13232e"),
  light-ink: rgb("#cfd9e6"),
  serif: false,
  tag: "COGNITIVE NEUROSCIENCE · 认知神经科学",
  title: "计算认知神经科学",
  subtitle: "",
  orig: "Computational Cognitive Neuroscience",
  edition-label: "第五版",
  authors: "Randall C. O’Reilly　Yuko Munakata　Michael J. Frank　Thomas E. Hazy　著",
  translator: "坟头草　译",
  source: "原著：作者自出版，2024 · CC BY 4.0",
  foot-right: "中文全译本 · 坟头草译",
  title-size: 40pt,
  sub-size: 18pt,
  auth-size: 10pt,
  en-size: 9pt,
  motif-x: 104mm,
  motif-y: 114mm,
  motif-scale: 0.98,
)
#set page(header: none, numbering: none, margin: (x: 22mm, y: 26mm))
#align(center)[
  #v(25mm)
  #text(font: ("Times New Roman", "Noto Serif SC", "SimSun"), size: 30pt, weight: "bold", fill: accent)[计算认知神经科学]
  #v(5mm)
  #text(size: 13pt, fill: luma(55))[Computational Cognitive Neuroscience, Fifth Edition]
  #v(22mm)
  #text(size: 12pt)[Randall C. O'Reilly\
  Yuko Munakata\
  Michael J. Frank\
  Thomas E. Hazy　著]
  #v(3mm)
  #text(size: 10pt, fill: luma(55))[多位贡献者　著]
  #v(28mm)
  #text(size: 12pt)[坟头草　译]
  #v(22mm)
  #text(size: 10pt, fill: luma(55))[据 GitHub compcogneuro/book 第五版源文件译出（2024）]
]

// ---------- 版权页 ----------
#pagebreak()
#v(90mm)
#block(inset: (left: 8mm, right: 8mm))[
  #set par(first-line-indent: 0pt, leading: 0.85em)
  #set text(size: 8.8pt, fill: luma(55))
  *计算认知神经科学*（第五版）\
  Randall C. O'Reilly, Yuko Munakata, Michael J. Frank, Thomas E. Hazy, and Contributors 著；坟头草 译。\
  #v(4mm)
  原书 *Computational Cognitive Neuroscience*, Fifth Edition，\
  © 2024 Randall C. O'Reilly, Yuko Munakata, Michael J. Frank, Thomas E. Hazy, and Contributors。\
  原书以 #link("https://github.com/compcogneuro/book/blob/main/LICENSE")[CC-BY-4.0] 许可协议发布；配套模拟以 BSD 3-Clause 许可发布。\
  #v(4mm)
  本书中文译本依据原书 Markdown 源文件翻译，全部公式以 Typst 数学排版，插图取自原书。
]

// ---------- 目录 ----------
#pagebreak()
#set page(
  paper: "a4",
  margin: (inside: 2.15cm, outside: 1.85cm, top: 2.25cm, bottom: 2.0cm),
  header: none,
  numbering: none,
)
#heading(level: 1, numbering: none, outlined: false)[目录]
#outline(title: none, depth: 3, indent: auto)
#set page(numbering: "1")
#counter(page).update(1)

// 前置与正文
#include "chapters/front.typ"
#counter(heading).update(0)
#[
  #set par(spacing: 0.88em)
  #include "chapters/ch01.typ"
]
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#[
  #set par(spacing: 0.7em)
  #include "chapters/ch04.typ"
]
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"
#include "chapters/ch08.typ"
#include "chapters/ch09.typ"
#[
  #set par(spacing: 0.7em)
  #include "chapters/ch10.typ"
]
#include "chapters/glossary.typ"
#include "chapters/references.typ"
