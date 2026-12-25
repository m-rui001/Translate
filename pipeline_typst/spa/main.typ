#show "…": it => text(font: "Noto Serif SC", it)
#import "../coverkit.typ": cover-page-kit
// 静态程序分析 —— 中文 Typst 书稿主文件
// 原著：Anders Møller、Michael I. Schwartzbach, Static Program Analysis (2026 修订版)
// 翻译：坟头草译
#import "template.typ": *

#set document(title: "静态程序分析", author: "Anders Møller, Michael I. Schwartzbach；坟头草 译")

#show: book-style

#cover-page-kit((
  layout: "dark", motif: "tree", seed: 8,
  bg: rgb("#132a2c"), deep: rgb("#132a2c"), panel: rgb("#1b3a3c"), ink: rgb("#f2f0e8"), subink: rgb("#a8c0be"), accent: rgb("#e0a45a"), accent2: rgb("#7fc2bd"), m1: rgb("#7fc2bd"), m2: rgb("#e0a45a"), m3: rgb("#1b3a3c"),
  size: 44pt,
  series: "AARHUS UNIVERSITY · COMPUTER SCIENCE",
  title: ("静态程序分析",),
  orig: "Static Program Analysis",
  tags: "程序分析 · 编译原理 · 静态验证 · 抽象解释",
  authors: "Anders Møller　Michael I. Schwartzbach　著",
  authors_orig: "Aarhus University · 2008",
  pub: "Aarhus University　·　2008",
  foot: "中文全译本",
))

// ---------- 版权页 ----------
#page(numbering: none)[
  #v(1fr)
  #align(center)[
    #text(size: 10pt)[
      原书名：Static Program Analysis \
      作者：Anders Møller、Michael I. Schwartzbach \
      版本：2026 年 10 月 15 日 \
      原书网站：#link("https://cs.au.dk/~amoeller/spa/")[cs.au.dk/~amoeller/spa/]
    ]
    #v(1.2em)
    #text(size: 9.5pt, fill: luma(90))[
      原著采用 Creative Commons Attribution-NonCommercial-NoDerivatives 4.0 \
      国际许可协议（CC BY-NC-ND 4.0）发布。中文译本仅供学习交流。
    ]
  ]
  #v(1fr)
]

// ---------- 目录 ----------
#set page(numbering: "i")
#counter(page).update(1)
#show outline.entry.where(level: 1): it => {
  v(0.8em, weak: true)
  set block(above: 0.45em, below: 0.2em)
  text(weight: "bold", it)
}
#outline(title: [目　录], depth: 2, indent: auto)

// ---------- 正文 ----------
#pagebreak(weak: true)
#counter(page).update(1)
#set page(numbering: "1")

#include "front.typ"
#include "ch01.typ"
#include "ch02.typ"
#include "ch03.typ"
#include "ch04.typ"
#include "ch05.typ"
#include "ch06.typ"
#include "ch07.typ"
#include "ch08.typ"
#include "ch09.typ"
#include "ch10.typ"
#include "ch11.typ"
#include "ch12.typ"
#include "notation.typ"
#include "bib.typ"
