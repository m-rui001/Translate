#show "…": it => text(font: "Noto Serif SC", it)
#import "../coverkit.typ": cover-page-kit
// ============================================================
//  《量子算法讲义》中文译本 —— 主文件
//  Andrew M. Childs, Lecture Notes on Quantum Algorithms (2025-04-17)
//  Typst 0.15.1 + CeTZ 0.5.3
// ============================================================
#import "template.typ": *
#import "figures.typ": *
#import "@preview/cetz:0.5.3": canvas

#show: book

#cover-page-kit((
  layout: "split", motif: "circuit", seed: 2,
  bg: rgb("#f4f1e8"), deep: rgb("#152b45"), ink: rgb("#f8f4e8"), subink: rgb("#6c6b63"), accent: rgb("#ddb060"), accent2: rgb("#ecd09c"), accent_ink: rgb("#9a6a22"), bodyink: rgb("#16283c"), m1: rgb("#1e3c5e"), m2: rgb("#b57b2e"), m3: rgb("#f4f1e8"),
  size: 44pt,
  series: "LECTURE NOTES · QUANTUM ALGORITHMS",
  title: ("量子算法讲义",),
  orig: "Lecture Notes on Quantum Algorithms",
  tags: "量子算法 · 量子查询 · 量子模拟",
  authors: "Andrew M. Childs　著",
  authors_orig: "University of Maryland · 2025",
  pub: "2025",
  foot: "中文全译本",
))

// ---------- 扉页 ----------
#pagebreak()
#set page(header: none, numbering: none, margin: (x: 22mm, y: 26mm))
#align(center)[
  #v(25mm)
  #text(font: ("Times New Roman", "Noto Serif SC", "SimSun"), size: 30pt, weight: "bold", fill: accent)[量子算法讲义]
  #v(5mm)
  #text(size: 13pt, fill: luma(55))[Lecture Notes on Quantum Algorithms]
  #v(22mm)
  #text(size: 15pt)[Andrew M. Childs　著]
  #v(3mm)
  #text(size: 11pt, fill: luma(55))[Department of Computer Science, University of Maryland]
  #v(28mm)
  #text(size: 12pt)[坟头草　译]
  #v(22mm)
  #text(size: 10pt, fill: luma(55))[依据 2025 年 4 月 17 日版译出]
]

// ---------- 版权与译注 ----------
#pagebreak()
#v(65mm)
#block(inset: (left: 8mm, right: 8mm))[
  #set par(first-line-indent: 0pt, leading: 0.85em)
  #set text(size: 8.8pt, fill: luma(55))
  *量子算法讲义*\
  Andrew M. Childs 著；坟头草 译。\
  #v(4mm)
  原书 *Lecture Notes on Quantum Algorithms*（2025 年 4 月 17 日版），\
  © 2025 Andrew M. Childs，University of Maryland。\
  #v(4mm)
  本书中文译本仅供学习、研究与非商业交流使用；书中公式采用 Typst 数学排版，全部插图均以 CeTZ 重绘。
]

// ---------- 目录 ----------
#pagebreak()
#set page(
  paper: "a4",
  margin: (inside: 2.15cm, outside: 1.85cm, top: 2.2cm, bottom: 2.0cm),
  header: none,
  numbering: none,
)
#block(above: 0.2em, below: 1.2em)[
  #set par(first-line-indent: 0pt)
  #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 20pt, weight: "bold", fill: accent)[目录]
]
#outline(title: none, depth: 4, indent: auto)
#set page(numbering: "1")

// ---------- 前言 ----------
#include "chapters/front.typ"

// ---------- 第 1 章 ----------
#include "chapters/ch01.typ"

// ---------- 第一部分 ----------
#heading(level: 1)[第一部分　量子电路]
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"

// ---------- 第二部分 ----------
#heading(level: 1)[第二部分　代数问题的量子算法]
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

// ---------- 第三部分 ----------
#heading(level: 1)[第三部分　量子游走]
#include "chapters/ch17.typ"
#include "chapters/ch18.typ"
#include "chapters/ch19.typ"
#include "chapters/ch20.typ"

// ---------- 第四部分 ----------
#heading(level: 1)[第四部分　量子查询复杂度]
#include "chapters/ch21.typ"
#include "chapters/ch22.typ"
#include "chapters/ch23.typ"
#include "chapters/ch24.typ"
#include "chapters/ch25.typ"
#include "chapters/ch26.typ"

// ---------- 第五部分 ----------
#heading(level: 1)[第五部分　量子模拟]
#include "chapters/ch27.typ"
#include "chapters/ch28.typ"
#include "chapters/ch29.typ"

// ---------- 第六部分 ----------
#heading(level: 1)[第六部分　绝热量子计算]
#include "chapters/ch30.typ"
#include "chapters/ch31.typ"
#include "chapters/ch32.typ"
#include "chapters/ch33.typ"

// ---------- 参考文献 ----------
#include "chapters/references.typ"
