#show "…": it => text(font: "Noto Serif SC", it)
#import "../coverkit.typ": cover-page-kit
// ============================================================
//  《量子计算讲义》中文译本 —— 主文件
//  Ronald de Wolf, Quantum Computing: Lecture Notes (v6, 2026)
//  Typst 0.15.1 + CeTZ 0.5.3
// ============================================================
#import "template.typ": *
#import "figures.typ": *

#show: book

#cover-page-kit((
  layout: "dark", motif: "circuit", seed: 1,
  bg: rgb("#0f2238"), deep: rgb("#0f2238"), panel: rgb("#16304b"), ink: rgb("#ffffff"), subink: rgb("#b9c9da"), accent: rgb("#e2aa52"), accent2: rgb("#7fb3d5"), m1: rgb("#7fb3d5"), m2: rgb("#e2aa52"), m3: rgb("#16304b"),
  size: 44pt,
  series: "LECTURE NOTES · QUANTUM COMPUTING",
  title: ("量子计算讲义",),
  orig: "Quantum Computing: Lecture Notes",
  tags: "量子计算 · 量子算法 · 理论计算机科学",
  authors: "Ronald de Wolf　著",
  authors_orig: "QuSoft, CWI and University of Amsterdam",
  pub: "arXiv　·　2026",
  foot: "中文全译本",
))

// ---------- 扉页 ----------
#pagebreak()
#set page(header: none, numbering: none, margin: (x: 22mm, y: 26mm))
#align(center)[
  #v(25mm)
  #text(font: ("Times New Roman", "Noto Serif SC", "SimSun"), size: 30pt, weight: "bold", fill: accent)[量子计算讲义]
  #v(5mm)
  #text(size: 13pt, fill: luma(55))[Quantum Computing: Lecture Notes]
  #v(22mm)
  #text(size: 15pt)[Ronald de Wolf　著]
  #v(3mm)
  #text(size: 11pt, fill: luma(55))[QuSoft, CWI and University of Amsterdam]
  #v(28mm)
  #text(size: 12pt)[坟头草　译]
  #v(22mm)
  #text(size: 10pt, fill: luma(55))[依据 arXiv:1907.09415v6（2026 年 8 月版）译出]
]

// ---------- 献词 ----------
#pagebreak()
#set page(header: none, numbering: none)
#align(center + horizon)[
  #text(size: 11pt, fill: luma(45))[
    谨以此书纪念我的父亲\
    Abraham de Wolf（1942—2019）
  ]
]

// ---------- 版权与译注 ----------
#pagebreak()
#v(65mm)
#block(inset: (left: 8mm, right: 8mm))[
  #set par(first-line-indent: 0pt, leading: 0.85em)
  #set text(size: 8.8pt, fill: luma(55))
  *量子计算讲义*\
  Ronald de Wolf 著；坟头草 译。\
  #v(4mm)
  原书 *Quantum Computing: Lecture Notes*（v6，2026 年 8 月），\
  © 2026 Ronald de Wolf，Amsterdam。\
  原书说明：未经授权将本讲义翻译为其他语言均构成侵权。\
  #v(4mm)
  本书中文译本仅供学习、研究与非商业交流使用；书中公式采用 Typst 数学排版，全部插图均以 CeTZ 重绘。
]

// ---------- 正文：目录、前言与各章 ----------
#pagebreak()
#set page(
  paper: "a4",
  margin: (inside: 2.15cm, outside: 1.85cm, top: 2.2cm, bottom: 2.0cm),
  header: none,
  numbering: none,
)
#heading(level: 1, numbering: none, outlined: false)[目录]
#outline(title: none, depth: 3, indent: auto)
#set page(numbering: "1")

// 前言与致谢（不占用章编号）
#include "chapters/front.typ"
#counter(heading).update(0)

// 正文章节与附录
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
#include "chapters/ch17.typ"
#include "chapters/ch18.typ"
#include "chapters/ch19.typ"
#include "chapters/ch20.typ"
#include "chapters/ch21.typ"
#include "chapters/ch22.typ"
#include "chapters/ch23.typ"
#include "chapters/ch24.typ"

// 参考文献
#include "chapters/references.typ"
