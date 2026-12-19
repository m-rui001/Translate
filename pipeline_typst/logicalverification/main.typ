#import "style.typ": *

#show: book

#set document(title: "逻辑验证指南（2026 桌面版）", author: "Anne Baanen 等")
#set heading(numbering: none)
#page(numbering: none)[
  #set par(first-line-indent: 0em)
  #align(center + horizon)[
    #text(size: 26pt, weight: "bold", fill: c-main)[逻辑验证指南]
    #v(0.8em)
    #text(size: 14pt, fill: luma(70))[The Hitchhiker's Guide to #linebreak() Logical Verification]
    #v(1.6em)
    #text(size: 12pt)[2026 桌面版 · 2026 年 1 月 30 日]
    #v(1.5em)
    #text(size: 11pt)[
      Anne Baanen　Alexander Bentkamp　Jasmin Blanchette#linebreak()
      Xavier Généreux　Johannes Hölzl　Jannis Limperg
    ]
    #v(2em)
    #text(size: 10pt, fill: luma(100))[Lean 4 交互式定理证明教程]
    #v(0.4em)
    #text(size: 9pt, fill: luma(120))[坟头草 译]
  ]
]
#pagebreak()
#set heading(numbering: (..nums) => {
  let n = nums.pos()
  if n.len() == 1 { "第 " + str(n.at(0)) + " 章" }
  else { n.map(str).join(".") }
})
#align(center)[#text(size: 20pt, weight: "bold", fill: c-main)[目录]]
#v(1em)
#outline(depth: 2, indent: auto, title: none)
#pagebreak()

#include "preface.typ"

#part-page(1, "基础", "类型、项、程序与证明")

#pagebreak(weak: true)
#include "ch01.typ"
#pagebreak(weak: true)
#include "ch02.typ"
#pagebreak(weak: true)
#include "ch03.typ"
#pagebreak(weak: true)
#include "ch04.typ"

#part-page(2, "函数—逻辑编程", "函数式编程、归纳谓词与副作用编程")

#pagebreak(weak: true)
#include "ch05.typ"
#pagebreak(weak: true)
#include "ch06.typ"
#pagebreak(weak: true)
#include "ch07.typ"
#pagebreak(weak: true)
#include "ch08.typ"

#part-page(3, "程序语义", "操作语义、霍尔逻辑与指称语义")

#pagebreak(weak: true)
#include "ch09.typ"
#pagebreak(weak: true)
#include "ch10.typ"
#pagebreak(weak: true)
#include "ch11.typ"

#part-page(4, "数学", "逻辑基础、数学结构与实数")

#pagebreak(weak: true)
#include "ch12.typ"
#pagebreak(weak: true)
#include "ch13.typ"
#pagebreak(weak: true)
#include "ch14.typ"

#include "bib.typ"
