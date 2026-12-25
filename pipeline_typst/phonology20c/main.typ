#show "…": it => text(font: "Noto Serif SC", it)
#import "../coverkit.typ": cover-page-kit
// 二十世纪音系学（第二版，修订扩充版）
// 原作者：Stephen R. Anderson
// 中文翻译：坟头草
// 原书：Phonology in the Twentieth Century: Second edition, revised and expanded
// Language Science Press, 2021（History and Philosophy of the Language Sciences 5）
// CC BY 4.0

#import "template.typ": *
#import "figures.typ": *

#set document(
  title: "二十世纪音系学（第二版，修订扩充版）",
  author: ("Stephen R. Anderson", "坟头草（译）"),
  keywords: ("音系学", "语言学史", "结构主义", "生成音系学", "区别特征"),
)
#set page(paper: "a4", margin: (x: 2.15cm, top: 2.2cm, bottom: 2.05cm))
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
         lang: "zh", region: "cn", hyphenate: false)
#set par(justify: true, leading: 0.85em, spacing: 0.8em,
        first-line-indent: (amount: 2em, all: true))
#set heading(numbering: none)
#show: book

#cover-page-kit((
  layout: "light", motif: "staff", seed: 2,
  bg: rgb("#f7f0ea"), deep: rgb("#5d1326"), panel: rgb("#6f1b30"), ink: rgb("#3a1420"), subink: rgb("#7a6a66"), accent: rgb("#9c2f3f"), accent2: rgb("#e9c98f"), m1: rgb("#e9c98f"), m2: rgb("#e8a76a"), m3: rgb("#6f1b30"),
  serif: true,
  size: 38pt,
  subsize: 17pt,
  series: "LANGUAGE SCIENCE PRESS · 5",
  title: ("二十世纪音系学",),
  zhsub: "第二版，修订扩充版",
  orig: "Phonology in the Twentieth Century: Second edition, revised and expanded",
  tags: "音系学 · 语言学史 · 结构主义 · 生成音系学",
  authors: "斯蒂芬·R. 安德森　著",
  authors_orig: "Stephen R. Anderson · Language Science Press, 2021",
  pub: "Language Science Press　·　2021",
  foot: "开放获取 · CC BY 4.0",
))

// ---------- 版权页 ----------
#page(numbering: none)[
  #v(4.2cm)
  #set par(first-line-indent: 0em, justify: false, leading: 0.88em)
  #align(center)[
    #text(size: 10pt)[
      *二十世纪音系学（第二版，修订扩充版）*\
      原著：Stephen R. Anderson\
      *Phonology in the Twentieth Century:\
      Second edition, revised and expanded*\
      History and Philosophy of the Language Sciences 5\
      Berlin: Language Science Press, 2021\
      ISBN: 978-3-96110-327-0（电子版） / 978-3-98554-023-5（精装）\
      ISSN: 2629-1711（印刷版） / 2629-172X（电子版）\
      DOI: #link("https://doi.org/10.5281/zenodo.5509618")[10.5281/zenodo.5509618] \
      原文采用知识共享署名 4.0 国际许可协议（CC BY 4.0）。\
      中译本由坟头草翻译，仅供学习交流；原文版权归作者所有。
    ]
  ]
]

// ---------- 丛书页 ----------
#page(numbering: none)[
  #v(3.5cm)
  #set par(first-line-indent: 0em, justify: false, leading: 0.9em)
  #align(center)[
    #text(size: 12pt, weight: "bold")[语言科学的历史与哲学（History and Philosophy of the Language Sciences）]
    #v(0.3cm)
    #text(size: 10pt)[丛书主编：James McElvenny]
    #v(1.2cm)
    #text(size: 9.6pt)[
      本丛书已出书目：\
      1. McElvenny, James (ed.). *Form and formalism in linguistics*. \
      2. Van Rooy, Raf. *Greece’s labyrinth of language: A study in the early modern discovery of dialect diversity*. \
      3. Aussant, Émilie & Jean-Michel Fortis. *Historical journey in a linguistic archipelago: Case studies on concepts, fields, and commitments*. \
      4. McElvenny, James & Ploder, Andrea. *Holisms of communication: The early history of audio-visual sequence analysis*. \
      5. Anderson, Stephen R. *Phonology in the Twentieth Century: Second edition, revised and expanded*.
    ]
  ]
]

// ---------- 目录 ----------
#set page(numbering: "i", header: none)
#show outline.entry.where(level: 1): it => {
  v(0.5em, weak: true)
  strong(it)
}
#show outline.entry.where(level: 2): it => {
  set text(size: 9.8pt)
  it
}
#outline(title: [目　录], depth: 2, indent: auto)

// ---------- 前言（罗马页码） ----------
#set page(numbering: "i", header: none)
#include "chapters/pre2.typ"
#include "chapters/pre1.typ"

// ---------- 正文 ----------
#set page(numbering: "1", header: context {
  if counter(page).get().first() > 1 {
    set text(size: 8pt, fill: luma(125))
    align(center)[二十世纪音系学（第二版，修订扩充版）]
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
#include "chapters/ch16.typ"
#include "chapters/references.typ"
#include "chapters/sources.typ"
#include "chapters/index.typ"
#include "chapters/backcover.typ"
