// 分子生态学与进化：导论
// 原作者：Drew Davinack（Wheaton College OpenPress，2024）
// 中文翻译：坟头草
// 原书：Molecular Ecology & Evolution: An Introduction

#import "template.typ": *
#import "figures.typ": *

#set document(
  title: "分子生态学与进化：导论",
  author: ("Drew Davinack", "坟头草（译）"),
)
#set page(paper: "a4", margin: (x: 2.15cm, top: 2.2cm, bottom: 2.1cm))
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
         lang: "zh", region: "cn", hyphenate: false)
#set par(justify: true, leading: 0.85em, spacing: 0.8em,
        first-line-indent: (amount: 2em, all: true))
#set heading(numbering: none)
#show: book

// ---------- 封面 ----------
#page(numbering: none, margin: (x: 2.0cm, top: 2.2cm, bottom: 2.0cm))[
  #v(1.1cm)
  #align(center)[
    #text(size: 10pt, fill: luma(110), tracking: 0.14em)[MOLECULAR ECOLOGY & EVOLUTION: AN INTRODUCTION]
    #v(1.0cm)
    #line(length: 52%, stroke: 1.2pt + c-accent)
    #v(0.8cm)
    #text(size: 34pt, weight: "bold", fill: c-accent)[分子生态学与进化]
    #v(0.35cm)
    #text(size: 22pt, weight: "bold", fill: luma(45))[导　论]
    #v(0.55cm)
    #text(size: 12.5pt, fill: luma(75))[为惠顿学院 BIO 317 课程设计]
    #v(0.9cm)
    #line(length: 52%, stroke: 0.6pt + luma(150))
    #v(1.1cm)
    #text(size: 15pt)[德鲁·达维纳克　著]
    #v(0.25cm)
    #text(size: 11pt, fill: luma(85))[Drew Davinack]
    #v(0.45cm)
    #text(size: 11pt, fill: luma(85))[惠顿学院 OpenPress　·　2024]
    #v(2.0cm)
    #text(size: 14pt)[坟头草　译]
    #v(0.35cm)
    #text(size: 9.5pt, fill: luma(110))[CC BY-NC 4.0　知识共享·署名—非商业性使用]
  ]
]

// ---------- 版权页 ----------
#page(numbering: none)[
  #v(4.2cm)
  #set par(first-line-indent: 0pt, justify: false, leading: 0.85em, spacing: 0.55em)
  #align(center)[
    #text(size: 10pt)[
      *分子生态学与进化：导论*\
      原著：Drew Davinack\
      *Molecular Ecology & Evolution: An Introduction*\
      Designed for BIO 317 at Wheaton College, Massachusetts\
      Wheaton College OpenPress，2024 年\
      \
      原文 © 2024 Drew Davinack，依 CC BY-NC 4.0 许可发布。\
      原书由惠顿学院图书馆、技术与学习委员会（LTLC）资助出版。\
      \
      中译本由坟头草翻译，仅供学习交流；\
      译文依 CC BY-NC 4.0 许可发布，原文版权归原作者所有。\
      \
      译者说明：原书图号存在跳号（缺图 2）与重号（两幅图 27），\
      中译本按图出现顺序统一重排为图 1—40；各章“媒体署名”\
      保留原著许可信息，英文文献题名一仍其旧。\
      原书正文中的“Think/Pair/Share”“Group Reflection Questions”\
      等课堂活动，均按原意译出，保留其教学功能。
    ]
  ]
]

// ---------- 目录 ----------
#set page(numbering: "i", header: none)
#show outline.entry.where(level: 1): it => {
  v(0.45em, weak: true)
  strong(it)
}
#outline(title: [目　录], depth: 2, indent: auto)

// ---------- 正文 ----------
#set page(numbering: "1", header: context {
  if counter(page).get().first() > 1 {
    set text(size: 8pt, fill: luma(125))
    align(center)[分子生态学与进化：导论]
  }
})
#counter(page).update(1)

#include "chapters/preface.typ"
#include "chapters/ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"
#include "chapters/ch08.typ"
#include "chapters/ch09.typ"
#include "chapters/refs.typ"
#include "chapters/appA.typ"
#include "chapters/appB.typ"
