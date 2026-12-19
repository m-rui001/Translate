// 《非线性声学》（Nonlinear Acoustics，第三版）中译本
#import "template.typ": *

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

// ============================ 封面 ============================
#page(footer: none)[
  #set par(first-line-indent: 0em, justify: false)
  #v(2.4cm)
  #align(center)[
    #text(size: 10.5pt, fill: luma(90))[ASA Press · Springer]
    #v(1.6em)
    #text(size: 36pt, weight: "bold", fill: c-accent)[非线性声学]
    #v(0.45em)
    #text(size: 15pt, fill: luma(70))[Nonlinear Acoustics]
    #v(1.8em)
    #line(length: 44%, stroke: 0.7pt + c-accent)
    #v(1.8em)
    #text(size: 13pt)[Mark F. Hamilton　David T. Blackstock　编]
    #v(0.5em)
    #text(size: 11.5pt, fill: luma(70))[第三版（2024）]
    #v(1.7em)
    #text(size: 12.5pt)[坟头草　译]
    #v(2.8em)
    #text(size: 9pt, fill: luma(100))[
      根据 Springer/ASA Press 2024 年开放获取第三版译出\
      （Creative Commons Attribution 4.0 International License）
    ]
    #v(0.35em)
    #text(size: 9pt, fill: luma(100))[原著 © The Author(s) 2024 · 中译本 © 2026 坟头草]
  ]
  #v(1fr)
  #align(center)[#text(size: 8.5pt, fill: luma(120))[坟头草译 · 2026]]
]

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
