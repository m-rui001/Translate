#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *
#import "cover_b2.typ": b2cover-page
#show: book

#set document(
  title: "大语言模型基础",
  author: ("Tong Xiao", "Jingbo Zhu"),
)

#b2cover-page()

// 版权页
#page(numbering: none)[
  #set par(first-line-indent: 0pt)
  #v(12cm)
  #text(size: 9.5pt, fill: rgb("#555555"))[
    本书原文选自自然语言处理入门资料，原始资源见\
    #link("https://github.com/NiuTrans/NLPBook")[https://github.com/NiuTrans/NLPBook]\

    Copyright © 2021–2026 Tong Xiao and Jingbo Zhu\
    Licensed under the Creative Commons Attribution-NonCommercial 4.0 Unported License.\
    中文译本仅供学习交流使用。
  ]
]

// 前言
#include "chapters/preface.typ"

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
  else { n.map(str).join(".") }
})
#set page(numbering: "1")

// 符号说明
#include "chapters/notation.typ"

// 正文
#include "chapters/Chapter7.typ"
#include "chapters/Chapter8.typ"
#include "chapters/Chapter9.typ"
#include "chapters/Chapter10.typ"
#include "chapters/Chapter11.typ"
#include "chapters/Chapter12.typ"

// 参考文献
#pagebreak(weak: true)
#set heading(numbering: none)
#heading(level: 1, numbering: none)[参考文献]
#bibliography("bibliography.bib", title: none)
