// 《分布强化学习》中文译本
// Marc G. Bellemare, Will Dabney, Mark Rowland 著；坟头草 译
// Typst 0.15+
#import "/template.typ": book, chp, heading-numbering

#show: book

// ================= 封面 =================
#page(header: none, footer: none)[
  #v(2.6cm)
  #align(center)[
    #text(size: 29pt, weight: "bold", fill: rgb("#1a3c6e"))[分布强化学习]
    #v(0.7cm)
    #text(size: 14pt, fill: rgb("#233d5c"))[Distributional Reinforcement Learning]
    #v(1.8cm)
    #line(length: 55%, stroke: 0.7pt + rgb("#1a3c6e"))
    #v(1.2cm)
    #text(size: 13.5pt)[Marc G. Bellemare　Will Dabney　Mark Rowland]
    #v(0.4cm)
    #text(size: 10.5pt, fill: luma(90))[The MIT Press · 2023]
    #v(2.0cm)
    #text(size: 12.5pt)[坟头草　译]
    #v(0.4cm)
    #text(size: 9.5pt, fill: luma(115))[中文学术译本 · 依据 MIT Press 2023 年版]
  ]
]

// ================= 目录 =================
#pagebreak()
#set text(size: 10pt)
#outline(
  title: [#text(size: 19pt, weight: "bold", fill: rgb("#1a3c6e"))[目录]],
  depth: 2,
)

// ================= 前言（不编号） =================
#set heading(numbering: none)
#include "/chapters/preface.typ"

// ================= 正文各章 =================
#set heading(numbering: heading-numbering)
#counter(heading).update(0)
#include "/chapters/ch01.typ"

#counter(heading).update(1)
#include "/chapters/ch02.typ"

#counter(heading).update(2)
#include "/chapters/ch03.typ"

#counter(heading).update(3)
#include "/chapters/ch04.typ"

#counter(heading).update(4)
#include "/chapters/ch05.typ"

#counter(heading).update(5)
#include "/chapters/ch06.typ"

#counter(heading).update(6)
#include "/chapters/ch07.typ"

#counter(heading).update(7)
#include "/chapters/ch08.typ"

#counter(heading).update(8)
#include "/chapters/ch09.typ"

#counter(heading).update(9)
#include "/chapters/ch10.typ"

#counter(heading).update(10)
#include "/chapters/ch11.typ"

// ================= 记号表与参考文献 =================
#set heading(numbering: none)
#counter(heading).update(0)
#include "/chapters/notation.typ"

#include "/chapters/references.typ"
