#show "…": it => text(font: "Noto Serif SC", it)
#import "../coverkit.typ": cover-page-kit
// ============================================================
//  《水与地震》中文译本 —— 主文件
//  原作者：Chi-Yuen Wang、Michael Manga（Springer, 2021, CC BY 4.0）
//  中文翻译：坟头草
//  使用 Typst 0.15.1 与 CeTZ 0.5.3 排版
// ============================================================

#import "style.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

#show: book

#set document(
  title: "水与地震",
  author: ("Chi-Yuen Wang", "Michael Manga", "坟头草（译）"),
  keywords: ("地震水文学", "地下水", "孔隙压力", "液化", "间歇泉", "泥火山", "地震前兆"),
)

#cover-page-kit((
  layout: "dark", motif: "waves", seed: 11,
  bg: rgb("#0a1e30"), deep: rgb("#0a1e30"), panel: rgb("#10304a"), ink: rgb("#f4f6f4"), subink: rgb("#aac4d6"), accent: rgb("#6ec6e0"), accent2: rgb("#e8b45e"), m1: rgb("#6ec6e0"), m2: rgb("#e8b45e"), m3: rgb("#10304a"),
  w: 170mm,
  h: 240mm,
  size: 46pt,
  series: "LECTURE NOTES IN EARTH SYSTEM SCIENCES",
  title: ("水与地震",),
  orig: "Water and Earthquakes",
  tags: "地震水文学 · 地下水 · 孔隙压力 · 液化",
  authors: "Chi-Yuen Wang　Michael Manga　著",
  authors_orig: "Springer · 2021",
  pub: "Springer　·　2021",
  foot: "开放获取 · CC BY 4.0",
))

// ============================================================
//  版权页与译本说明
// ============================================================
#page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, leading: 0.78em, spacing: 0.7em)
  #set text(size: 9pt)
  #v(6mm)
  #text(size: 15pt, weight: "bold", fill: accent)[水与地震]
  #v(0.4em)
  #text(size: 10pt)[Water and Earthquakes]
  #v(1.4em)
  #text(size: 9.4pt)[
    Chi-Yuen Wang（王其允）　Michael Manga（迈克尔·曼加）　著\
    坟头草　译
  ]
  #v(1.8em)
  #line(length: 100%, stroke: 0.4pt + rule-gray)
  #v(1.0em)
  #grid(columns: (7.5em, 1fr), column-gutter: 0.5em, row-gutter: 0.45em,
    [原书名], [Water and Earthquakes],
    [丛书], [Lecture Notes in Earth System Sciences],
    [出版者], [Springer Nature Switzerland AG, 2021],
    [ISSN], [2193-8571（印刷版）\ 2193-858X（电子版）],
    [ISBN], [978-3-030-64307-2（印刷版）\ 978-3-030-64308-9（电子版）],
    [DOI], [10.1007/978-3-030-64308-9],
  )
  #v(1.4em)
  #par(justify: true, leading: 0.82em)[
    版权声明：原书 © 2021 The Editor(s) (if applicable) and The Author(s)，以知识共享署名 4.0 国际许可协议（Creative Commons Attribution 4.0 International License, http://creativecommons.org/licenses/by/4.0/）开放获取出版。原书封面、插图及其他第三方材料的版权依原书声明。本中文译本为独立翻译作品，非 Springer Nature 官方译本；译文依同一 CC BY 4.0 许可发布，允许在注明原作者与译者、并标明改动的前提下复制、传播与改编。
  ]
  #v(1.0em)
  #par(justify: true, leading: 0.82em)[
    译本说明：本书完整译自原书 2021 年版，共 14 章，另含前言、致谢、各章参考文献与索引。原书的 191 幅插图、10 张表格与编号公式均予保留；数据图与照片采用原书图件紧边界裁切，示意图则尽量使用 CeTZ 重绘并配中文标注。
  ]
  #v(1.0em)
  #par(justify: true, leading: 0.82em)[
    说明：原书网址、DOI 与文献题名保持原文；章节中“图”“表”“式”的编号与原书一致；参考文献按原书条目照录，索引中的页码指中文译本正文页码。
  ]
]

// ============================================================
//  献词
// ============================================================
#page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, leading: 0.85em)
  #v(78mm)
  #align(center)[
    #text(size: 10.8pt, fill: luma(45))[谨以此书献给 John Verhoogen——]\
    #v(0.4em)
    #text(size: 10.8pt, fill: luma(45))[一位亲密的同事，一位令人敬仰的科学家。]
  ]
]

// ============================================================
//  丛书简介、前言与致谢（罗马页码）
// ============================================================
#set page(numbering: "i")
#counter(page).update(1)
#include "chapters/front.typ"

// ============================================================
//  目录
// ============================================================
#pagebreak()
#show outline.entry: set block(above: 0.26em, below: 0.26em)
#show outline.entry.where(level: 1): set text(weight: "bold")
#show outline.entry.where(level: 2): set text(size: 9.5pt)
#outline(title: [目　录], depth: 2)

// ============================================================
//  正文
// ============================================================
#set page(numbering: "1")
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
#include "chapters/index.typ"
