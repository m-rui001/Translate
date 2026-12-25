#show "…": it => text(font: "Noto Serif SC", it)
#import "../coverkit.typ": cover-page-kit
// 《理解声学：实验主义者视角的声音与振动》中译本
#import "template.typ": *

#show: book

#set document(
  title: "理解声学：实验主义者视角的声音与振动",
  author: "Steven L. Garrett 著；坟头草 译",
  keywords: ("声学", "振动", "流体力学", "声波", "实验物理", "中文译本"),
)

#set page(paper: "a4", margin: (x: 2.15cm, top: 2.15cm, bottom: 2.05cm))

#cover-page-kit((
  layout: "dark", motif: "waves", seed: 7,
  bg: rgb("#0f2238"), deep: rgb("#0f2238"), panel: rgb("#16304b"), ink: rgb("#ffffff"), subink: rgb("#b9c9da"), accent: rgb("#e2aa52"), accent2: rgb("#7fb3d5"), m1: rgb("#7fb3d5"), m2: rgb("#e2aa52"), m3: rgb("#16304b"),
  size: 46pt,
  subsize: 17pt,
  series: "GRADUATE TEXTS IN PHYSICS · ASA PRESS",
  title: ("理解声学",),
  zhsub: "实验主义者视角的声音与振动",
  orig: "Understanding Acoustics: An Experimentalist’s View of Sound and Vibration",
  tags: "声学 · 振动 · 声波 · 流体力学",
  authors: "Steven L. Garrett　著",
  authors_orig: "Springer Nature · 2020 (2nd ed.)",
  pub: "Springer　·　2020",
  foot: "开放获取 · CC BY 4.0",
))

// ============================ 扉页 ============================
#page(numbering: none, footer: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(3.0cm)
  #align(center)[
    #text(font: sans, size: 11pt, fill: luma(95))[Graduate Texts in Physics]
    #v(1.6em)
    #text(font: sans, size: 28pt, weight: "bold", fill: accent)[理解声学]
    #v(0.3em)
    #text(size: 14pt)[实验主义者视角的声音与振动]
    #v(1.8em)
    #text(size: 13pt)[Understanding Acoustics]
    #v(0.25em)
    #text(size: 10.5pt, fill: luma(75))[An Experimentalist’s View of Sound and Vibration]
    #v(1.8em)
    #text(size: 12.5pt)[Steven L. Garrett　著]
    #v(0.4em)
    #text(size: 12pt)[坟头草　译]
    #v(2.6em)
    #text(size: 10pt, fill: luma(80))[Springer Nature · ASA Press]
    #v(0.25em)
    #text(size: 9pt, fill: luma(100))[DOI: 10.1007/978-3-030-44787-8]
  ]
]

// ============================ 目录（罗马数字） ============================
#set page(
  numbering: "i",
  footer: context align(center, text(size: 9pt, fill: luma(115), counter(page).display("i"))),
)
#counter(page).update(1)
#align(center)[
  #set par(first-line-indent: 0pt)
  #text(font: sans, size: 20pt, weight: "bold", fill: accent)[目　录]
]
#v(0.45em)
#outline(title: none, depth: 2, indent: auto)

// ============================ 前置部分（罗马数字续） ============================
#include "chapters/front.typ"

// ============================ 正文（阿拉伯数字从 1 开始） ============================
#pagebreak(weak: true)
#set page(
  numbering: "1",
  footer: context align(center, text(size: 9pt, fill: luma(115), counter(page).display("1"))),
)
#counter(page).update(1)

#include "chapters/ch01.typ"
#pagebreak(weak: true)
#include "chapters/part1.typ"
#pagebreak(weak: true)
#include "chapters/ch02.typ"
#pagebreak(weak: true)
#include "chapters/ch03.typ"
#pagebreak(weak: true)
#include "chapters/ch04.typ"
#pagebreak(weak: true)
#include "chapters/ch05.typ"
#pagebreak(weak: true)
#include "chapters/ch06.typ"
#pagebreak(weak: true)
#include "chapters/part2.typ"
#pagebreak(weak: true)
#include "chapters/ch07.typ"
#pagebreak(weak: true)
#include "chapters/ch08.typ"
#pagebreak(weak: true)
#include "chapters/ch09.typ"
#pagebreak(weak: true)
#include "chapters/ch10.typ"
#pagebreak(weak: true)
#include "chapters/ch11.typ"
#pagebreak(weak: true)
#include "chapters/ch12.typ"
#pagebreak(weak: true)
#include "chapters/ch13.typ"
#pagebreak(weak: true)
#include "chapters/ch14.typ"
#pagebreak(weak: true)
#include "chapters/part3.typ"
#pagebreak(weak: true)
#include "chapters/ch15.typ"
#pagebreak(weak: true)
#include "chapters/appx.typ"
#pagebreak(weak: true)
#include "chapters/index.typ"
