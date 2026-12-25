#show "…": it => text(font: "Noto Serif SC", it)
// 进化生态学中的模型
// 原作者：Alan R. Rogers
// 中文翻译：坟头草
// 原书：Models in Evolutionary Ecology, November 18, 2022

#import "template.typ": *
#import "figures.typ": *
#import "cover_b2.typ": b2cover-page

#set document(
  title: "进化生态学中的模型",
  author: ("Alan R. Rogers", "坟头草（译）"),
)
#set page(paper: "a4", margin: (x: 2.15cm, top: 2.25cm, bottom: 2.1cm))
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
         lang: "zh", region: "cn", hyphenate: false)
#set par(justify: true, leading: 0.85em, spacing: 0.8em,
        first-line-indent: (amount: 2em, all: true))
#set heading(numbering: none)
#show: book

// ---------- 封面 ----------
#b2cover-page()

// ---------- 版权页 ----------
#page(numbering: none)[
  #v(4.8cm)
  #set par(first-line-indent: 0em, justify: false, leading: 0.85em)
  #align(center)[
    #text(size: 10pt)[
      *进化生态学中的模型*\
      原著：Alan R. Rogers\
      *Models in Evolutionary Ecology*\
      犹他大学人类学系，盐湖城，犹他州 84112\
      2022 年 11 月 18 日\
      原文 © Alan R. Rogers，保留所有权利。\
      中译本由坟头草翻译，仅供学习交流；原文版权归作者所有。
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
    align(center)[进化生态学中的模型]
  }
})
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
#include "chapters/ch13.typ"
#include "chapters/ch14.typ"
#include "chapters/ch15.typ"
#include "chapters/appA.typ"
#include "chapters/appB.typ"
#include "chapters/appC.typ"
#include "chapters/appD.typ"
#include "chapters/appE.typ"
#include "chapters/appF.typ"
#include "chapters/bibliography.typ"
