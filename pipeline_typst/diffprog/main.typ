#import "template.typ": *
#show: book

#set document(
  title: "可微编程要义",
  author: ("Mathieu Blondel", "Vincent Roulet"),
)

// 封面
#page(numbering: none)[
  #set par(first-line-indent: 0pt)
  #align(center)[
    #v(4.2cm)
    #text(size: 30pt, weight: "bold", fill: rgb("#1a3c6e"), font: ("Arial", "Noto Sans SC"))[可微编程要义]
    #v(0.6cm)
    #text(size: 14pt, fill: rgb("#445566"), font: ("Arial", "Noto Sans SC"))[The Elements of Differentiable Programming]
    #v(2.2cm)
    #text(size: 14pt)[Mathieu Blondel #h(1.2em) Vincent Roulet]
    #v(0.35cm)
    #text(size: 10.5pt, fill: rgb("#555555"))[Google DeepMind]
    #v(2.4cm)
    #text(size: 15pt, weight: "bold", font: ("Arial", "Noto Sans SC"))[坟头草 译]
    #v(3.0cm)
    #text(size: 9.5pt, fill: rgb("#666666"))[
      依据 *The Elements of Differentiable Programming*（arXiv:2403.14606v4，2026 年 8 月 3 日版）译出\
      原文作者：Mathieu Blondel、Vincent Roulet
    ]
  ]
]

// 摘要
#page(numbering: none)[
  #abstract-title
  #include "chapters/abstract.typ"
]

// 目录
#pagebreak(weak: true)
#set page(numbering: none)
#set heading(numbering: none)
#outline(title: [目录], depth: 3, indent: auto)
#set heading(numbering: (..nums) => {
  let n = nums.pos()
  if n.len() == 1 { "第 " + str(n.at(0)) + " 章" }
  else if n.len() == 2 { str(n.at(0)) + "." + str(n.at(1)) }
  else if n.len() == 3 { str(n.at(0)) + "." + str(n.at(1)) + "." + str(n.at(2)) }
  else if n.len() == 4 { str(n.at(0)) + "." + str(n.at(1)) + "." + str(n.at(2)) + "." + str(n.at(3)) }
  else if n.len() == 5 { "" }
  else { n.map(str).join(".") }
})
#set page(numbering: "1")

// 符号说明
#include "chapters/ch00_notation.typ"

// 正文
#include "parts/part0.typ"
#include "parts/part1.typ"
#include "parts/part2.typ"
#include "parts/part3.typ"
#include "parts/part4.typ"
#include "parts/part5.typ"

// 致谢与参考文献
#include "chapters/ack.typ"
#pagebreak(weak: true)
#set heading(numbering: none)
#heading(level: 1, numbering: none)[参考文献]
#bibliography("references.bib", title: none)
