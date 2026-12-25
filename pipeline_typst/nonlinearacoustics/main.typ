#show "…": it => text(font: "Noto Serif SC", it)
// 《非线性声学》（Nonlinear Acoustics，第三版）中译本
#import "template.typ": *
#import "cover_b2.typ": b2cover-page

#set document(
  title: "非线性声学（Nonlinear Acoustics，第三版）",
  author: "Mark F. Hamilton, David T. Blackstock 编；坟头草 译",
  keywords: ("非线性声学", "声学", "Typst", "中文译本"),
)

#set page(paper: "a4", margin: (x: 2.15cm, top: 2.25cm, bottom: 2.15cm), numbering: "1")
#set text(
  font: ("Times New Roman", "Noto Serif SC"),
  size: 10.5pt,
  weight: 400,
  lang: "zh",
  region: "cn",
)
#set par(
  first-line-indent: (amount: 2em, all: true),
  justify: true,
  leading: 0.88em,
  spacing: 0.85em,
)
#set bibliography(style: "ieee") // 预留

#b2cover-page()

// ============================ 目录 ============================
#page(footer: context align(center, text(size: 9pt, counter(page).display("1"))))[
  #set par(first-line-indent: 0em)
  #outline(title: [目　录], depth: 3)
]

// ============================ 前言与前置 ============================
#include "chapters/front.typ"

// ============================ 正文各章 ============================
#for n in range(1, 16) {
  pagebreak(weak: true)
  include "chapters/ch" + (if n < 10 { "0" } else { "" }) + str(n) + ".typ"
}

// ============================ 索引说明 ============================
#pagebreak(weak: true)
#include "chapters/index.typ"
