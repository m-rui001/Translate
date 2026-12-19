// 《核与中微子天体物理学中的现代问题》
// 原作者：Arak M. Mathai, Hans J. Haubold
// 原书：Modern Problems in Nuclear and Neutrino Astrophysics, 2nd ed., Springer 2026, CC BY 4.0
// 中文翻译：坟头草
#import "template.typ": *
#import "tables.typ": *
#import "cetz_figs.typ": *

#set document(title: "核与中微子天体物理学中的现代问题（坟头草译）", author: "Arak M. Mathai, Hans J. Haubold")
#set page(
  paper: "a4",
  margin: (x: 2.1cm, top: 2.3cm, bottom: 2.1cm),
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
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.5pt, lang: "zh", region: "cn")
#set par(justify: true, leading: 0.82em, spacing: 0.86em, first-line-indent: (amount: 2em, all: true))
#show heading: set text(font: ("Arial", "Noto Sans SC"), weight: "bold")

#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  block(above: 1.2em, below: 1.4em)[
    #set par(first-line-indent: 0em)
    #align(center)[
      #text(size: 19pt, weight: "bold", it.body)
    ]
  ]
}
#show heading.where(level: 2): it => block(above: 1.25em, below: 0.6em)[
  #set par(first-line-indent: 0em)
  #text(size: 13pt, weight: "bold", fill: c-accent, it.body)
]
#show heading.where(level: 3): it => block(above: 1.0em, below: 0.45em)[
  #set par(first-line-indent: 0em)
  #text(size: 11.3pt, weight: "bold", fill: rgb("#233d5c"), it.body)
]
#show heading.where(level: 1, outlined: false): it => block(above: 1.3em, below: 1.0em, align(center, text(size: 18pt, weight: "bold", it.body)))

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
    #text(size: 9.5pt, fill: luma(110), tracking: 0.18em)[MODERN PROBLEMS IN NUCLEAR AND NEUTRINO ASTROPHYSICS]
    #v(0.35cm)
    #text(size: 9.5pt, fill: luma(110))[Second Edition]
    #v(0.8cm)
    #text(size: 25pt, weight: "bold", font: ("Times New Roman", "Noto Serif SC"))[核与中微子天体物理学中的\ 现代问题]
    #v(0.45cm)
    #text(size: 12pt, fill: luma(70))[Arak M. Mathai　　Hans J. Haubold]
    #v(0.28cm)
    #text(size: 10pt, fill: luma(100))[Springer，2026（CC BY 4.0）]
    #v(0.75cm)
    #block(width: 55%)[
      #line(length: 100%, stroke: 0.6pt + luma(160))
    ]
    #v(0.4cm)
    #text(size: 13pt, font: ("Noto Serif SC",))[坟头草　译]
    #v(0.2cm)
    #text(size: 9.5pt, fill: luma(110))[据英文第二版译出，全部章节、公式、图表与索引均已保留]
  ]
]

// ---------- 版权信息 ----------
#page(header: none)[
  #set par(first-line-indent: 0em)
  #v(8.0cm)
  #text(size: 9pt, fill: luma(80))[
    原书：Arak M. Mathai & Hans J. Haubold, *Modern Problems in Nuclear and Neutrino Astrophysics*, Second Edition. Springer, Cham, 2026. ISBN 978-3-031-83386-1（印刷版），ISBN 978-3-031-83387-8（电子版）. DOI: `https://doi.org/10.1007/978-3-031-83387-8`.\
    版权声明：Copyright © The Author(s) 2026，采用知识共享署名 4.0 国际许可协议（CC BY 4.0）出版。\
    中文译本：坟头草译，仅供学习研究之用。
  ]
]

// ---------- 题献 ----------
#page(header: none)[
  #set par(first-line-indent: 0em)
  #v(7.5cm)
  #align(center)[
    #text(size: 10.5pt, fill: luma(60))[
      本书出版以庆祝\
      A. M. Mathai 教授 2025 年 4 月 28 日九十寿辰
    ]
  ]
]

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
  #align(center, text(size: 18pt, weight: "bold", font: ("Noto Sans SC",), tracking: 0.15em)[目　录])
  #v(0.7em)
  #outline(title: none, depth: 2)
]

// ---------- 正文 ----------
#include "chapters/01_ch1.typ"
#include "chapters/02_ch2.typ"
#include "chapters/03_ch3.typ"
#include "chapters/04_ch4.typ"
#include "chapters/05_ch5.typ"
#include "chapters/06_ch6.typ"
#include "chapters/07_ch7.typ"

// ---------- 索引 ----------
#include "chapters/08_author_index.typ"
#include "chapters/09_subject_index.typ"
