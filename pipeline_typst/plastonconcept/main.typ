#show "…": it => text(font: "Noto Serif SC", it)
// 《塑变子概念：结构材料的塑性变形》
// 原著：Isao Tanaka, Nobuhiro Tsuji, Haruyuki Inui (eds.)
// The Plaston Concept: Plastic Deformation in Structural Materials, Springer 2022, CC BY 4.0
// 中文翻译：坟头草
#import "template.typ": *
#import "cetz_figs.typ": *

#set document(title: "塑变子概念：结构材料的塑性变形（坟头草译）", author: "Isao Tanaka, Nobuhiro Tsuji, Haruyuki Inui; 坟头草 译")
#set page(
  paper: "a4",
  margin: (x: 2.2cm, top: 2.35cm, bottom: 2.25cm),
  numbering: "1",
  number-align: center,
  header: context {
    let p = counter(page).get().first()
    if p > 2 and here().page() > 1 {
      set text(size: 8pt, fill: luma(130), font: ("Times New Roman", "Noto Serif SC"))
      let hs = query(heading.where(level: 1))
      let cur = none
      for h in hs {
        if h.location().page() <= here().page() { cur = h }
      }
      if cur != none {
        let t = cur.body
        // 章标题若含章号与长标题，页眉取“第 N 章 · 坟头草译”
        let m = t
        let txt = repr(t)
        // 简化：直接显示当前标题前 40 字符 + 译者
        align(center)[#cur.body #h(0.4em) · #h(0.4em) 坟头草译]
      }
    }
  },
)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.5pt, lang: "zh", region: "cn")
#set par(justify: true, leading: 0.86em, spacing: 0.82em, first-line-indent: (amount: 2em, all: true))
#show heading: set text(font: ("Arial", "Noto Sans SC"), weight: "bold")
#show heading: set block(sticky: true)
#show heading.where(level: 1): it => block(above: 1.0em, below: 1.15em)[
  #set par(first-line-indent: 0em, justify: false, linebreaks: "optimized")
  #align(center)[
    #text(size: 18pt, weight: "bold", fill: rgb("#16324f"), it.body)
  ]
]
#show heading.where(level: 2): it => block(above: 1.15em, below: 0.8em)[
  #set par(first-line-indent: 0em)
  #text(size: 13pt, weight: "bold", fill: c-accent, it.body)
]
#show heading.where(level: 3): it => block(above: 0.95em, below: 0.8em)[
  #set par(first-line-indent: 0em)
  #text(size: 11.3pt, weight: "bold", fill: rgb("#233d5c"), it.body)
]
#show link: set text(fill: rgb("#1f4e79"))
#set math.equation(numbering: none)
#show list: set par(first-line-indent: 0em)
#show enum: set par(first-line-indent: 0em)
#show table: set par(first-line-indent: 0em, justify: false)
#show figure: set par(first-line-indent: 0em, justify: false)

#include "frontmatter.typ"

// 正文页码从 1 开始
#counter(page).update(1)

// ---------- 第一部分 ----------
#include "chapters/part1.typ"
#include "chapters/ch01.typ"

// ---------- 第二部分 ----------
#include "chapters/part2.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"

// ---------- 第三部分 ----------
#include "chapters/part3.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"
#include "chapters/ch08.typ"
#include "chapters/ch09.typ"
#include "chapters/ch10.typ"

// ---------- 第四部分 ----------
#include "chapters/part4.typ"
#include "chapters/ch11.typ"
#include "chapters/ch12.typ"
