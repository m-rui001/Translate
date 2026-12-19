// 《新兴电池技术助力清洁能源转型：成本、可持续性与性能分析》
// 原书：Stefano Passerini, Linda Barelli, Manuel Baumann, Jens F. Peters, Marcel Weil (eds.)
// Emerging Battery Technologies to Boost the Clean Energy Transition: Cost, Sustainability, and Performance Analysis
// The Materials Research Society Series, Springer, 2024, CC BY 4.0
// 中文翻译：坟头草
#import "template.typ": *

#set document(
  title: "新兴电池技术助力清洁能源转型：成本、可持续性与性能分析（坟头草译）",
  author: "Stefano Passerini, Linda Barelli, Manuel Baumann, Jens F. Peters, Marcel Weil（编）；坟头草 译",
)
#set page(
  paper: "a4",
  margin: (x: 2.1cm, top: 2.35cm, bottom: 2.15cm),
  numbering: "1",
  number-align: center,
  header: context {
    let p = counter(page).get().first()
    if p > 2 {
      set text(size: 8pt, fill: luma(130), font: ("Arial", "Noto Sans SC"))
      let hs = query(heading.where(level: 1))
      let cur = none
      for h in hs {
        if h.location().page() <= here().page() { cur = h }
      }
      if cur != none {
        align(center)[#cur.body #h(0.3em) · #h(0.3em) 坟头草译]
      }
    }
  },
)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt, lang: "zh", region: "cn")
#set par(justify: true, leading: 0.86em, spacing: 0.88em, first-line-indent: (amount: 2em, all: true))
#show heading: set text(font: ("Arial", "Noto Sans SC"), weight: "bold")

#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  block(above: 1.2em, below: 1.35em)[
    #set par(first-line-indent: 0em)
    #align(center)[
      #text(size: 18.5pt, weight: "bold", it.body)
    ]
  ]
}
#show heading.where(level: 2): it => block(above: 1.25em, below: 0.58em)[
  #set par(first-line-indent: 0em)
  #text(size: 13pt, weight: "bold", fill: c-accent, it.body)
]
#show heading.where(level: 3): it => block(above: 1.0em, below: 0.42em)[
  #set par(first-line-indent: 0em)
  #text(size: 11.3pt, weight: "bold", fill: rgb("#233d5c"), it.body)
]
#show heading.where(level: 4): it => block(above: 0.85em, below: 0.35em)[
  #set par(first-line-indent: 0em)
  #text(size: 10.5pt, weight: "bold", fill: rgb("#1f4e79"), it.body)
]
#show link: set text(fill: rgb("#1f4e79"))
#set math.equation(numbering: none)
#show raw.where(block: true): it => block(
  width: 100%, inset: 8pt, fill: luma(248), stroke: 0.5pt + luma(220), radius: 2pt,
  breakable: true, text(size: 8.6pt, it),
)
#set list(indent: 1.4em, body-indent: 0.5em)
#set enum(indent: 1.4em, body-indent: 0.5em)
#show list: set par(first-line-indent: 0em)
#show enum: set par(first-line-indent: 0em)
#show table: set par(first-line-indent: 0em, justify: false)
#show figure: set par(first-line-indent: 0em, justify: false)

// ---------- 封面 ----------
#page(numbering: none, header: none)[
  #v(2.0cm)
  #align(center)[
    #text(size: 9.5pt, fill: luma(110), tracking: 0.18em)[EMERGING BATTERY TECHNOLOGIES TO BOOST THE CLEAN ENERGY TRANSITION]
    #v(0.45cm)
    #text(size: 25pt, weight: "bold", font: ("Noto Serif SC", "Times New Roman"))[新兴电池技术 \ 助力清洁能源转型]
    #v(0.4cm)
    #text(size: 13pt, fill: luma(60), font: ("Noto Serif SC", "Times New Roman"))[成本、可持续性与性能分析]
    #v(0.75cm)
    #block(width: 55%)[
      #line(length: 100%, stroke: 0.6pt + luma(160))
    ]
    #v(0.5cm)
    #text(size: 11pt, fill: luma(50))[Stefano Passerini　Linda Barelli　Manuel Baumann \ Jens F. Peters　Marcel Weil　编]
    #v(0.3cm)
    #text(size: 10pt, fill: luma(90))[The Materials Research Society Series \ Springer，2024（CC BY 4.0）]
    #v(0.8cm)
    #text(size: 13pt, font: ("Noto Serif SC",))[坟头草　译]
    #v(0.25cm)
    #text(size: 9.2pt, fill: luma(110))[据英文原版译出，全部章节、公式、图表与参考文献均已保留]
  ]
]

// ---------- 版权信息 ----------
#page(numbering: none, header: none)[
  #set par(first-line-indent: 0em)
  #v(7.8cm)
  #text(size: 9pt, fill: luma(80))[
    原书：Stefano Passerini, Linda Barelli, Manuel Baumann, Jens F. Peters & Marcel Weil (eds.), *Emerging Battery Technologies to Boost the Clean Energy Transition: Cost, Sustainability, and Performance Analysis*. The Materials Research Society Series. Cham: Springer, 2024. DOI: `https://doi.org/10.1007/978-3-031-48359-2`. ISBN 978-3-031-48358-5（精装）；ISBN 978-3-031-48359-2（电子版）。\
    版权声明：Copyright © The Author(s) 2024，采用知识共享署名 4.0 国际许可协议（CC BY 4.0）出版。\
    中文译本：坟头草译，仅供学习研究之用。
  ]
]

// ---------- 前言、概览、致谢与撰稿人 ----------
#include "chapters/front.typ"

// ---------- 目录 ----------
#page(numbering: none, header: none)[
  #set par(first-line-indent: 0em)
  #show outline.entry.where(level: 1): it => {
    v(0.55em, weak: true)
    strong(it)
  }
  #show outline.entry.where(level: 2): it => {
    set text(size: 9.8pt)
    it
  }
  #show outline.entry.where(level: 3): it => {
    set text(size: 9pt, fill: luma(60))
    it
  }
  #align(center, text(size: 18pt, weight: "bold", font: ("Noto Sans SC",), tracking: 0.15em)[目　录])
  #v(0.6em)
  #outline(title: none, depth: 3)
]

// ---------- 正文：六大部分与十八章 ----------
#include "chapters/part1.typ"
#include "chapters/ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/part2.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/part3.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"
#include "chapters/part4.typ"
#include "chapters/ch08.typ"
#include "chapters/ch09.typ"
#include "chapters/part5.typ"
#include "chapters/ch10.typ"
#include "chapters/ch11.typ"
#include "chapters/part6.typ"
#include "chapters/ch12.typ"
#include "chapters/ch13.typ"
#include "chapters/ch14.typ"
#include "chapters/ch15.typ"
#include "chapters/ch16.typ"
#include "chapters/ch17.typ"
#include "chapters/ch18.typ"

// ---------- 索引 ----------
#include "chapters/index.typ"
