// 《暗物质导论：证据、候选者与实验搜寻》
// 原作者：Laura Baudis
// 原书：Introduction to Dark Matter: Evidence, Candidates, and Experimental Searches
// Lecture Notes in Physics 1052, Springer, 2026, CC BY 4.0
// 中文翻译：坟头草

#import "template.typ": *
#import "cetz_figs.typ": *

#set document(title: "暗物质导论：证据、候选者与实验搜寻（坟头草译）", author: "Laura Baudis（坟头草译）")
#set page(
  paper: "a4",
  margin: (x: 2.15cm, top: 2.25cm, bottom: 2.15cm),
  numbering: "1",
  number-align: center,
  header: context {
    let p = counter(page).get().first()
    if p > 2 {
      set text(size: 8pt, fill: luma(130), font: ("Times New Roman", "Noto Sans SC"))
      let hs = query(heading.where(level: 1))
      let cur = none
      for h in hs {
        if h.location().page() <= here().page() { cur = h }
      }
      if cur != none {
        align(center)[#cur.body #h(0.35em) · #h(0.35em) 坟头草译]
      }
    }
  },
)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt, lang: "zh", region: "cn")
#set par(justify: true, leading: 0.86em, spacing: 0.82em, first-line-indent: (amount: 2em, all: true))
#show heading: set text(font: ("Times New Roman", "Noto Sans SC"), weight: "bold")

#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  block(above: 1.2em, below: 1.35em)[
    #set par(first-line-indent: 0em)
    #align(center)[
      #text(size: 19pt, weight: "bold", it.body)
    ]
  ]
}
#show heading.where(level: 2): it => block(above: 1.2em, below: 0.55em)[
  #set par(first-line-indent: 0em)
  #text(size: 13pt, weight: "bold", fill: c-accent, it.body)
]
#show heading.where(level: 3): it => block(above: 0.95em, below: 0.4em)[
  #set par(first-line-indent: 0em)
  #text(size: 11.3pt, weight: "bold", fill: rgb("#233d5c"), it.body)
]
#show heading.where(level: 1, outlined: false): it => block(above: 1.3em, below: 1.0em, align(center, text(size: 18pt, weight: "bold", it.body)))

#show link: set text(fill: rgb("#1f4e79"))
#set math.equation(numbering: none)
#set list(indent: 0.6em, body-indent: 0.4em)
#set enum(indent: 0.6em, body-indent: 0.4em)
#show list: set par(first-line-indent: 0em, justify: true)
#show enum: set par(first-line-indent: 0em, justify: true)
#show table: set par(first-line-indent: 0em, justify: false, leading: 0.72em)
#show figure: set par(first-line-indent: 0em, justify: false)
#show table.cell: set text(size: 9pt)
#show footnote.entry: set text(size: 8.6pt)

// ---------- 封面 ----------
#page(numbering: none, header: none)[
  #v(2.1cm)
  #align(center)[
    #text(size: 9.5pt, fill: luma(110), tracking: 0.22em, font: "Times New Roman")[LECTURE NOTES IN PHYSICS · VOLUME 1052]
    #v(0.55cm)
    #text(size: 26pt, weight: "bold", font: ("Times New Roman", "Noto Serif SC"))[暗物质导论：\ 证据、候选者与实验搜寻]
    #v(0.4cm)
    #text(size: 12pt, fill: luma(60), font: "Times New Roman")[Introduction to Dark Matter:\ Evidence, Candidates, and Experimental Searches]
    #v(0.55cm)
    #text(size: 11.5pt, fill: luma(60))[Laura Baudis　著]
    #v(0.2cm)
    #text(size: 10pt, fill: luma(100), font: "Times New Roman")[Springer · Lecture Notes in Physics 1052 · 2026]
    #v(0.7cm)
    #block(width: 52%)[
      #line(length: 100%, stroke: 0.6pt + luma(160))
    ]
    #v(0.4cm)
    #text(size: 13pt, font: ("Times New Roman", "Noto Serif SC"))[坟头草　译]
    #v(0.2cm)
    #text(size: 9.5pt, fill: luma(110))[据英文原版译出，全部章节、公式、图题、习题与参考文献均已保留]
  ]
]

// ---------- 版权信息 ----------
#page(header: none)[
  #set par(first-line-indent: 0em, leading: 0.85em)
  #v(8.2cm)
  #text(size: 9pt, fill: luma(75))[
    原书：Laura Baudis, *Introduction to Dark Matter: Evidence, Candidates, and Experimental Searches*, Lecture Notes in Physics 1052, Springer, 2026. ISBN 978-3-032-28880-6, eBook ISBN 978-3-032-28881-3. DOI: `https://doi.org/10.1007/978-3-032-28881-3`.\
    版权声明：Copyright © The Author(s) 2027. 本书采用知识共享署名 4.0 国际许可协议（CC BY 4.0）开放获取出版，由 SCOAP3 资助。中文译本仅供学习研究之用。
  ]
]

// ---------- 前言 ----------
#include "chapters/00_front.typ"

// ---------- 目录 ----------
#page(numbering: "i", header: none)[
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
    set text(size: 9pt, fill: luma(55))
    it
  }
  #align(center, text(size: 18pt, weight: "bold", font: ("Times New Roman", "Noto Sans SC"), tracking: 0.12em)[目　录])
  #v(0.65em)
  #outline(title: none, depth: 3)
]

// ---------- 正文 ----------
#include "chapters/01_intro.typ"
#include "chapters/02_bigbang.typ"
#include "chapters/03_evidence.typ"
#include "chapters/04_candidates.typ"
#include "chapters/05_direct.typ"
#include "chapters/06_axions.typ"
#include "chapters/07_astrophysical.typ"
#include "chapters/08_epilogue.typ"
#include "chapters/09_solutions.typ"
#include "chapters/10_acronyms.typ"
