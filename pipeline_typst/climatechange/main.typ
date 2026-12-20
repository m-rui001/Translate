// 《气候变化：地球科学视角》
// 原作者：Kristen St. John, Lawrence Krissek（编）
// 原书：Climate Change: A Geoscience Perspective, Springer, 2025, CC BY 4.0
// 中文翻译：坟头草
#import "template.typ": *

#set document(title: "气候变化：地球科学视角（坟头草译）", author: "Kristen St. John, Lawrence Krissek 编；坟头草 译")
#set page(
  paper: "a4",
  margin: (x: 2.1cm, top: 2.3cm, bottom: 2.15cm),
  numbering: "1",
  number-align: center,
  header: context {
    let p = counter(page).get().first()
    if p > 1 {
      set text(size: 8pt, fill: luma(130), font: ("Arial", "Noto Sans SC"))
      let hs = query(heading.where(level: 1))
      let cur = none
      for h in hs {
        if h.location().page() <= here().page() { cur = h }
      }
      if cur != none {
        align(center)[#cur.body #h(0.35em) · #h(0.35em) 气候变化：地球科学视角]
      }
    }
  },
)
#show: book

// ---------- 标题样式 ----------
#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  block(above: 0.9em, below: 1.25em)[
    #set par(first-line-indent: 0pt, justify: false)
    #align(center, text(size: 18.5pt, weight: "bold", fill: luma(20), it.body))
  ]
}
#show heading.where(level: 2): it => block(above: 1.15em, below: 0.55em)[
  #set par(first-line-indent: 0pt)
  #text(size: 13pt, weight: "bold", fill: c-accent, it.body)
]
#show heading.where(level: 3): it => block(above: 0.95em, below: 0.4em)[
  #set par(first-line-indent: 0pt)
  #text(size: 11.2pt, weight: "bold", fill: rgb("#264b6b"), it.body)
]
#show heading.where(level: 4): it => block(above: 0.8em, below: 0.3em)[
  #set par(first-line-indent: 0pt)
  #text(size: 10.4pt, weight: "bold", fill: luma(40), it.body)
]
#show link: set text(fill: rgb("#1f4e79"))

// ---------- 封面 ----------
#page(numbering: none, header: none)[
  #v(1.7cm)
  #align(center)[
    #text(size: 9.5pt, fill: luma(110), tracking: 0.22em)[CLIMATE CHANGE: A GEOSCIENCE PERSPECTIVE]
    #v(0.55cm)
    #text(size: 25pt, weight: "bold", font: ("Times New Roman", "Noto Serif SC"))[气候变化：\ 地球科学视角]
    #v(0.4cm)
    #text(size: 11.5pt, fill: luma(70))[克里斯滕·圣约翰　劳伦斯·克里塞克　编]
    #v(0.2cm)
    #text(size: 10pt, fill: luma(100))[Springer，2025（CC BY 4.0）]
    #v(0.65cm)
    #block(width: 52%)[#line(length: 100%, stroke: 0.6pt + luma(160))]
    #v(0.4cm)
    #text(size: 13pt)[坟头草　译]
    #v(0.18cm)
    #text(size: 9.2pt, fill: luma(110))[据英文原版译出，保留全部章节、专栏、插图、表格、公式与参考文献]
  ]
]

// ---------- 版权页 ----------
#page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt)
  #v(8.2cm)
  #text(size: 9pt, fill: luma(80))[
    原书：Kristen St. John & Lawrence Krissek (Eds.), *Climate Change: A Geoscience Perspective*. Springer, 2025.\
    ISBN 978-3-031-82868-3（印刷版）；ISBN 978-3-031-82869-0（电子版）；DOI: `https://doi.org/10.1007/978-3-031-82869-0`.\
    版权声明：© The Editor(s) (if applicable) and The Author(s) 2025，采用知识共享署名 4.0 国际许可协议（CC BY 4.0）开放获取出版。\
    中文译本：坟头草译，仅供学习研究之用。
  ]
]

// ---------- 前言与致谢 ----------
#include "chapters/00_frontmatter.typ"

// ---------- 目录 ----------
#page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt)
  #show outline.entry.where(level: 1): it => {
    v(0.45em, weak: true)
    strong(it)
  }
  #show outline.entry.where(level: 2): it => {
    set text(size: 9.8pt)
    it
  }
  #align(center, text(size: 18pt, weight: "bold", font: ("Noto Sans SC", "Times New Roman"), tracking: 0.12em)[目　录])
  #v(0.65em)
  #outline(title: none, depth: 2)
]

// ---------- 正文：阿拉伯数字页码从 1 开始 ----------
#pagebreak()
#set page(numbering: "1")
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
