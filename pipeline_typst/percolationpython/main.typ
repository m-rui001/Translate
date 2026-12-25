#show "…": it => text(font: "Noto Serif SC", it)
#import "../coverkit.typ": cover-page-kit
// ============================================================
//  《用 Python 学渗流理论》中文译本 —— 主文件
//  原作者：Anders Malthe-Sørenssen（Springer, 2024, CC BY 4.0）
//  中文翻译：坟头草
//  使用 Typst 0.15.1 与 CeTZ 0.5.3 排版
// ============================================================

#import "style.typ": *
#import "chapters/cetz_figs.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

#set document(
  title: "用 Python 学渗流理论",
  author: ("Anders Malthe-Sørenssen", "坟头草（译）"),
  keywords: ("渗流理论", "Percolation Theory", "统计物理", "无序介质", "Python", "分形"),
)

// ---------- 页面与全局版式 ----------
#set page(
  width: 170mm,
  height: 240mm,
  margin: (inside: 21mm, outside: 17mm, top: 20mm, bottom: 19mm),
  numbering: "1",
  header: none,
  footer: none,
)

#set heading(numbering: none)

#show link: set text(fill: accent)

// 全部正文样式由 style.typ 中的 book 包装统一提供
#show: book

#cover-page-kit((
  layout: "light", motif: "network", seed: 11,
  bg: rgb("#f5efe4"), deep: rgb("#1d2a33"), panel: rgb("#1d3b44"), ink: rgb("#1d2a33"), subink: rgb("#6b6a64"), accent: rgb("#b3502f"), accent2: rgb("#e8c07a"), m1: rgb("#e8c07a"), m2: rgb("#e08a5a"), m3: rgb("#1d3b44"),
  w: 170mm,
  h: 240mm,
  size: 36pt,
  series: "LECTURE NOTES IN PHYSICS · 1029",
  title: ("用 Python 学", "渗流理论"),
  orig: "Percolation Theory Using Python",
  tags: "统计物理 · 渗流理论 · Python · 无序介质",
  authors: "Anders Malthe-Sørenssen　著",
  authors_orig: "University of Oslo · Springer 2024",
  pub: "Springer　·　2024",
  foot: "开放获取 · CC BY 4.0",
))

// ============================================================
//  前言（罗马数字页码）
// ============================================================
#set page(numbering: "i", header: none)
#counter(page).update(1)
#page[
  #include "chapters/front.typ"
]

// ============================================================
//  目录
// ============================================================
#page(numbering: "i", header: none)[
  #show outline.entry.where(level: 1): set text(weight: "bold", fill: accent)
  #set text(size: 10pt)
  #outline(title: [目　录], depth: 2)
]

// ============================================================
//  正文（阿拉伯数字页码，从 1 开始）
// ============================================================
#set page(numbering: "1", header: running-header())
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

// ============================================================
//  参考文献
// ============================================================
#pagebreak(weak: true)
#heading(level: 1, outlined: true, bookmarked: true)[参考文献]
#set par(first-line-indent: 0pt)
#include "chapters/refs.typ"

// ---------- 版权与许可 ----------
#v(1.2em)
#block(width: 100%, inset: (left: 10pt, right: 8pt, y: 7pt), stroke: (left: 1.2pt + rgb("#9fb4c9")), fill: rgb("#f6f7f9"), {
  set par(first-line-indent: 0pt, leading: 0.76em, spacing: 0.45em)
  set text(size: 8.7pt, fill: luma(55))
  [*版权与许可*　原书 © The Editor(s) and The Author(s) 2024，以 CC BY 4.0 国际许可协议开放获取出版。本中文译本依据同一许可协议发布；译文与排版由译者完成，如有疏漏欢迎指正。原书 DOI: 10.1007/978-3-031-59900-2。]
})
