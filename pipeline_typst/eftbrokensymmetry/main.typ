// 《自发破缺对称性的有效场论》
// 原作者：Tomáš Brauner
// 原书：Effective Field Theory for Spontaneously Broken Symmetry
// Lecture Notes in Physics 1023, Springer, 2024, CC BY-NC 4.0
// 中文翻译：坟头草

#import "template.typ": *
#import "cetz_figs.typ": *

#set document(title: "自发破缺对称性的有效场论（坟头草译）", author: "Tomáš Brauner（坟头草译）")

// ---------- 封面 ----------
#page(numbering: none, header: none, margin: 2.2cm)[
  #v(2.0cm)
  #align(center)[
    #text(size: 9.5pt, fill: luma(110), tracking: 0.2em, font: "Times New Roman")[LECTURE NOTES IN PHYSICS · VOLUME 1023]
    #v(0.6cm)
    #text(size: 27pt, weight: "bold", font: ("Times New Roman", "Noto Serif SC"))[自发破缺对称性的\ 有效场论]
    #v(0.45cm)
    #text(size: 11.8pt, fill: luma(60), font: "Times New Roman")[Effective Field Theory for Spontaneously Broken Symmetry]
    #v(0.65cm)
    #text(size: 12pt, fill: luma(55))[Tomáš Brauner　著]
    #v(0.2cm)
    #text(size: 9.8pt, fill: luma(100), font: "Times New Roman")[Springer · Lecture Notes in Physics 1023 · 2024]
    #v(0.75cm)
    #block(width: 50%)[
      #line(length: 100%, stroke: 0.6pt + luma(160))
    ]
    #v(0.42cm)
    #text(size: 13.5pt, font: ("Times New Roman", "Noto Serif SC"))[坟头草　译]
    #v(0.2cm)
    #text(size: 9.4pt, fill: luma(110))[据英文原版全译，保留全部章节、公式、图、表与参考文献]
  ]
]

// ---------- 版权页 ----------
#page(header: none)[
  #set par(first-line-indent: 0em, leading: 0.85em)
  #v(7.2cm)
  #text(size: 9pt, fill: luma(75))[
    原书：Tomáš Brauner, *Effective Field Theory for Spontaneously Broken Symmetry*, Lecture Notes in Physics 1023, Springer Nature Switzerland AG, 2024. ISBN 978-3-031-48377-6, eBook ISBN 978-3-031-48378-3. DOI: `https://doi.org/10.1007/978-3-031-48378-3`.\
    版权声明：Copyright © The Author(s) 2024（corrected publication 2024）。本书以知识共享署名–非商业性使用 4.0 国际许可协议（CC BY-NC 4.0）开放获取出版，由 SCOAP3 资助。中文译本仅供学习研究之用。\
    更正说明：原书更正见 `https://doi.org/10.1007/978-3-031-48378-3_17`。
  ]
]

// ---------- 前言与约定 ----------
#include "chapters/00_front.typ"

// ---------- 目录 ----------
#page(numbering: "i", header: none)[
  #set par(first-line-indent: 0em)
  #show outline.entry.where(level: 1): it => {
    v(0.52em, weak: true)
    strong(it)
  }
  #show outline.entry.where(level: 2): it => {
    set text(size: 9.9pt)
    it
  }
  #align(center, text(size: 18pt, weight: "bold", font: ("Times New Roman", "Noto Sans SC"), tracking: 0.12em)[目　录])
  #v(0.6em)
  #outline(title: none, depth: 2)
]

// ---------- 正文 ----------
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
#counter(page).update(1)
#show: book

#set heading(numbering: none)

#include "chapters/01_intro.typ"
#include "chapters/02_first_model.typ"
#include "chapters/03_generalizations.typ"
#include "chapters/04_symmetry_conservation.typ"
#include "chapters/05_ssb.typ"
#include "chapters/06_ng_bosons.typ"
#include "chapters/07_nonlinear.typ"
#include "chapters/08_eft.typ"
#include "chapters/09_applications.typ"
#include "chapters/10_scattering.typ"
#include "chapters/11_locally_equivalent.typ"
#include "chapters/12_spacetime_nonlinear.typ"
#include "chapters/13_quantum_matter.typ"
#include "chapters/14_classical_matter.typ"
#include "chapters/15_topics.typ"
#include "chapters/16_open_questions.typ"
#include "chapters/17_correction.typ"
#include "chapters/18_appendix.typ"
#include "chapters/19_references.typ"
