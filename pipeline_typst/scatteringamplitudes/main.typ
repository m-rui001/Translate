#import "./coverkit.typ": cover-page-kit
// ============================================================
//  《量子场论中的散射振幅》中文译本 —— 主文件
//  Scattering Amplitudes in Quantum Field Theory (2024)
//  Typst 0.15.1
// ============================================================
#import "template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

#show: book

#cover-page-kit((
  layout: "dark", motif: "waves", seed: 12,
  bg: rgb("#1e1733"), deep: rgb("#1e1733"), panel: rgb("#2a2145"), ink: rgb("#f5f0e6"), subink: rgb("#bcb2d6"), accent: rgb("#d3a54b"), accent2: rgb("#a08fd0"), m1: rgb("#a08fd0"), m2: rgb("#d3a54b"), m3: rgb("#2a2145"),
  size: 36pt,
  series: "LECTURE NOTES IN PHYSICS · 1021",
  title: ("量子场论中的散射振幅",),
  orig: "Scattering Amplitudes in Quantum Field Theory",
  tags: "量子场论 · 散射振幅 · 微扰论 · 规范场",
  authors: "Simon Badger 等　著",
  authors_orig: "Badger · Henn · Plefka · Zoia · Springer 2024",
  pub: "Springer　·　2024",
  foot: "开放获取 · CC BY 4.0",
))

// ---------- 扉页 ----------
#pagebreak()
#set page(header: none, numbering: none, margin: (x: 22mm, y: 26mm))
#align(center)[
  #v(25mm)
  #text(font: ("Times New Roman", "Noto Serif SC", "SimSun"), size: 30pt, weight: "bold", fill: accent)[量子场论中的散射振幅]
  #v(5mm)
  #text(size: 13pt, fill: luma(55))[Scattering Amplitudes in Quantum Field Theory]
  #v(22mm)
  #text(size: 14pt)[Simon Badger　Johannes Henn　Jan Christoph Plefka　Simone Zoia　著]
  #v(3mm)
  #text(size: 10.5pt, fill: luma(55))[Lecture Notes in Physics 1021]
  #v(28mm)
  #text(size: 12pt)[坟头草　译]
  #v(22mm)
  #text(size: 10pt, fill: luma(55))[依据 Springer 2024 年版（CC BY 4.0）译出]
]

// ---------- 版权与译注 ----------
#pagebreak()
#v(65mm)
#block(inset: (left: 8mm, right: 8mm))[
  #set par(first-line-indent: 0pt, leading: 0.85em)
  #set text(size: 8.8pt, fill: luma(55))
  *量子场论中的散射振幅*\
  Simon Badger、Johannes Henn、Jan Christoph Plefka、Simone Zoia 著；坟头草 译。\
  #v(4mm)
  原书 *Scattering Amplitudes in Quantum Field Theory*，Springer, Lecture Notes in Physics 1021（2024），
  © The Author(s) 2024，以 Creative Commons Attribution 4.0 International License 开放获取出版。\
  #v(4mm)
  本书中文译本依据原书翻译；书中公式采用 Typst 数学排版，插图依据原书图重排并以 CeTZ 重绘部分关键示意图。
]

// ---------- 目录 ----------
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

// ---------- 前言与致谢（不占章编号） ----------
#include "chapters/front.typ"
#counter(heading).update(0)

// ---------- 正文 ----------
#include "chapters/ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/appendix.typ"
