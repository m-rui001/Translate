// 分布式算法 2020（Distributed Algorithms 2020）
// 作者：Juho Hirvonen、Jukka Suomela（Aalto 大学）
// 中文翻译：坟头草
#import "figsizes.typ": figw
#import "style.typ": *

#set document(title: "分布式算法 2020", author: "Juho Hirvonen, Jukka Suomela；坟头草 译")
#set page(paper: "a4", margin: (x: 2.2cm, top: 2.3cm, bottom: 2.2cm), numbering: "1")
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.5pt, lang: "zh", region: "cn")
#set par(justify: true, leading: 0.85em, first-line-indent: (amount: 2em, all: true))
#set heading(numbering: "1.1")
#show heading.where(level: 1): it => context {
  if it.numbering == none {
    block(above: 1.2em, below: 1.4em, align(center, text(size: 20pt, weight: "bold", fill: rgb("#1f5f8b"), it.body)))
  } else {
    pagebreak(weak: true)
    block(above: 1.2em, below: 1.7em, {
      align(center, text(size: 10.5pt, fill: luma(110), tracking: 0.25em)[第 #counter(heading).display() 章])
      v(0.35em)
      align(center, text(size: 20pt, weight: "bold", it.body))
    })
  }
}
#show heading.where(level: 2): it => block(above: 1.15em, below: 0.65em, text(size: 13.5pt, weight: "bold", fill: rgb("#1f5f8b"), it))
#show heading.where(level: 3): it => block(above: 0.95em, below: 0.5em, text(size: 11.5pt, weight: "bold", fill: rgb("#1f5f8b"), it))
#show link: set text(fill: rgb("#1f4e79"))

// ---------- 封面 ----------
#page(numbering: none)[
  #v(3.6cm)
  #align(center)[
    #text(size: 10.5pt, fill: luma(110), tracking: 0.32em)[DISTRIBUTED ALGORITHMS 2020]
    #v(1cm)
    #text(size: 32pt, weight: "bold")[分布式算法]
    #v(0.5cm)
    #text(size: 18pt, fill: luma(70))[2020]
    #v(2.4cm)
    #text(size: 15pt)[Juho Hirvonen　Jukka Suomela　著]
    #v(0.5cm)
    #text(size: 11.5pt, fill: luma(90))[Aalto 大学，芬兰]
    #v(2.6cm)
    #text(size: 14pt)[坟头草　译]
  ]
  #v(1fr)
  #align(center, text(size: 9pt, fill: luma(130))[原文采用 CC BY 4.0 许可协议；本译本仅供学习交流。])
]

// ---------- 目录 ----------
#set page(numbering: "i")
#show outline.entry.where(level: 1): it => {
  v(0.9em, weak: true)
  set block(above: 0.5em, below: 0.25em)
  text(weight: "bold", it)
}
#outline(title: [目　录], depth: 2, indent: auto)

// ---------- 正文 ----------
#counter(page).update(1)
#set page(numbering: "1")

#include "foreword.typ"
#counter(heading).update(0)
#partpage("第一部分", "非正式导论")
#include "ch01.typ"
#partpage("第二部分", "图论")
#include "ch02.typ"
#partpage("第三部分", "计算模型")
#include "ch03.typ"
#include "ch04.typ"
#include "ch05.typ"
#include "ch06.typ"
#partpage("第四部分", "不可能性证明")
#include "ch07.typ"
#include "ch08.typ"
#include "ch09.typ"
#include "ch10.typ"
#include "ch11.typ"
#partpage("第五部分", "结语")
#include "ch12.typ"

#pagebreak(weak: true)
#heading(level: 1, numbering: none, outlined: true)[参考文献]
#show ref: set text(fill: luma(60))
#let bibitem(k, body) = block(above: 0.35em, below: 0.35em, text(size: 9pt)[#text(weight: "bold")[#k]　#body])
#include "bib.typ"
