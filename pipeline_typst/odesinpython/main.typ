#show "…": it => text(font: "Noto Serif SC", it)
// ============================================================
//  《用 Python 求解常微分方程》中文译本 —— 主文件
//  原作者：Joakim Sundnes（Springer, 2024, CC BY 4.0）
//  中文翻译：坟头草
//  使用 Typst 0.15.1 与 CeTZ 0.5.3 排版
// ============================================================

#import "style.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#import "cover_b2.typ": b2cover-page

#show: book

#set document(
  title: "用 Python 求解常微分方程",
  author: ("Joakim Sundnes", "坟头草（译）"),
  keywords: ("常微分方程", "Python", "数值方法", "Runge-Kutta", "ODE"),
)

// ============================================================
#b2cover-page()

// ============================================================
//  版权页与译本说明
// ============================================================
#page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, leading: 0.78em, spacing: 0.7em)
  #set text(size: 9pt)
  #v(6mm)
  #text(size: 15pt, weight: "bold", fill: accent)[用 Python 求解常微分方程]
  #v(0.4em)
  #text(size: 10pt)[Solving Ordinary Differential Equations in Python]
  #v(1.4em)
  #text(size: 9.4pt)[
    Joakim Sundnes　著\
    坟头草　译
  ]
  #v(1.8em)
  #line(length: 100%, stroke: 0.4pt + rule-gray)
  #v(1.0em)
  #grid(columns: (7.5em, 1fr), column-gutter: 0.5em, row-gutter: 0.45em,
    [原书名], [Solving Ordinary Differential Equations in Python],
    [丛书], [Simula SpringerBriefs on Computing, Volume 15],
    [出版者], [Springer Nature Switzerland AG, 2024],
    [ISBN], [978-3-031-46767-7（印刷版）\ 978-3-031-46768-4（电子版）],
    [DOI], [10.1007/978-3-031-46768-4],
  )
  #v(1.4em)
  #par(justify: true, leading: 0.82em)[
    版权声明：原书 © 2024 The Author(s)，以知识共享署名 4.0 国际许可协议（Creative Commons Attribution 4.0 International License, http://creativecommons.org/licenses/by/4.0/）开放获取出版。原书封面、插图及其他第三方材料的版权依原书声明。本中文译本为独立翻译作品，非 Springer Nature 官方译本；译文依同一 CC BY 4.0 许可发布，允许在注明原作者与译者、并标明改动的前提下复制、传播与改编。
  ]
  #v(1.0em)
  #par(justify: true, leading: 0.82em)[
    译本说明：本书完整译自原书 2024 年版，共 5 章及附录 A，保留全部插图、表格、Python 代码、公式、参考文献与索引。代码中的注释与文档字符串已译为中文，变量名、函数名及代码逻辑保持原样。书中所有数据图均紧边界取自原书，示意图则使用 CeTZ 重绘并以中文标注。
  ]
  #v(1.0em)
  #par(justify: true, leading: 0.82em)[
    随书资源：原书作者提供的全部示例源码与各章 Jupyter 笔记本见 #link("https://sundnes.github.io/solving_odes_in_python/")[https://sundnes.github.io/solving_odes_in_python/]。
  ]
]

// ============================================================
//  丛书前言与前言（罗马页码）
// ============================================================
#set page(numbering: "i")
#counter(page).update(0)
#include "chapters/front.typ"

// ============================================================
//  目录
// ============================================================
#pagebreak()
#show outline.entry: set block(above: 0.28em, below: 0.28em)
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
#include "chapters/appA.typ"
#include "chapters/refs.typ"
#include "chapters/index.typ"
