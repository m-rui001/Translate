// 《气象与海洋学中的基本数值方法》
// 原作者：Kristofer Döös, Peter Lundberg, Aitor Aldama Campino
// 原书：Basic Numerical Methods in Meteorology and Oceanography
// Stockholm University Press, 2022, CC BY 4.0
// 中文翻译：坟头草
#import "template.typ": *

#set document(title: "气象与海洋学中的基本数值方法（坟头草译）", author: "Kristofer Döös, Peter Lundberg, Aitor Aldama Campino")
#set page(
  paper: "a4",
  margin: (x: 2.15cm, top: 2.35cm, bottom: 2.2cm),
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
#page(numbering: none)[
  #v(2.2cm)
  #align(center)[
    #text(size: 10pt, fill: luma(110), tracking: 0.25em)[BASIC NUMERICAL METHODS IN METEOROLOGY AND OCEANOGRAPHY]
    #v(0.5cm)
    #text(size: 26pt, weight: "bold", font: ("Times New Roman", "Noto Serif SC"))[气象与海洋学中的\ 基本数值方法]
    #v(0.35cm)
    #text(size: 11.5pt, fill: luma(70))[Kristofer Döös　Peter Lundberg　Aitor Aldama Campino]
    #v(0.25cm)
    #text(size: 10pt, fill: luma(100))[Stockholm University Press，2022（CC BY 4.0）]
    #v(0.7cm)
    #block(width: 55%)[
      #line(length: 100%, stroke: 0.6pt + luma(160))
    ]
    #v(0.4cm)
    #text(size: 13pt, font: ("Noto Serif SC",))[坟头草　译]
    #v(0.2cm)
    #text(size: 9.5pt, fill: luma(110))[据英文原版译出，全部插图、公式与习题均已保留]
  ]
]

// ---------- 版权信息 ----------
#page(header: none)[
  #set par(first-line-indent: 0em)
  #v(8.5cm)
  #text(size: 9pt, fill: luma(80))[
    原书：Kristofer Döös, Peter Lundberg & Aitor Aldama Campino, *Basic Numerical Methods in Meteorology and Oceanography*, Stockholm University Press, 2022. ISBN (PDF): 978-91-7635-172-7. DOI: `https://doi.org/10.16993/bbs`.\
    版权声明：Copyright © The Author(s) 2022，采用知识共享署名 4.0 国际许可协议（CC BY 4.0）。\
    中文译本：坟头草译，仅供学习研究之用。
  ]
]

// ---------- 前言 ----------
#include "chapters/00_preface.typ"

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
  #v(0.7em)
  #outline(title: none, depth: 3)
]

// ---------- 正文 ----------
#include "chapters/01_intro.typ"
#include "chapters/02_pde.typ"
#include "chapters/03_findiff.typ"
#include "chapters/04_stability.typ"
#include "chapters/05_computmode.typ"
#include "chapters/06_phase.typ"
#include "chapters/07_shallowwater.typ"
#include "chapters/08_diffusion.typ"
#include "chapters/09_poisson.typ"
#include "chapters/10_implicit.typ"
#include "chapters/11_semilagrangian.typ"
#include "chapters/12_coords.typ"
#include "chapters/13_3d.typ"
#include "chapters/14_spectral.typ"
#include "chapters/15_exercises.typ"
#include "chapters/16_computer.typ"
#include "chapters/17_references.typ"
