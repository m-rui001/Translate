#show "…": it => text(font: "Noto Serif SC", it)
// ============================================================
//  《森林昆虫学与病理学：第一卷：昆虫学》中文译本 —— 主文件
//  原著编者：Jeremy D. Allison, Timothy D. Paine, Bernard Slippers, Michael J. Wingfield
//  原书：Forest Entomology and Pathology, Volume 1: Entomology
//        Springer Cham, 2023, CC BY 4.0
//  中文翻译：坟头草
//  使用 Typst 0.15.1 与 CeTZ 0.5.3 排版
// ============================================================

#import "style.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#import "cover_b2.typ": b2cover-page

#show: book

#set document(
  title: "森林昆虫学与病理学：第一卷：昆虫学",
  author: ("Jeremy D. Allison", "Timothy D. Paine", "Bernard Slippers", "Michael J. Wingfield", "坟头草（译）"),
  keywords: ("森林昆虫学", "森林病理学", "昆虫生态学", "森林害虫", "有害生物综合治理", "小蠹虫"),
)

#b2cover-page()

// ============================================================
//  版权页与译本说明
// ============================================================
#page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, leading: 0.78em, spacing: 0.7em)
  #set text(size: 9pt)
  #v(6mm)
  #text(size: 15pt, weight: "bold", fill: accent)[森林昆虫学与病理学：第一卷：昆虫学]
  #v(0.4em)
  #text(size: 10pt)[Forest Entomology and Pathology, Volume 1: Entomology]
  #v(1.4em)
  #text(size: 9.4pt)[
    Jeremy D. Allison, Timothy D. Paine, Bernard Slippers, Michael J. Wingfield　编\
    坟头草　译
  ]
  #v(1.8em)
  #line(length: 100%, stroke: 0.4pt + rule-gray)
  #v(1.0em)
  #grid(columns: (7.5em, 1fr), column-gutter: 0.5em, row-gutter: 0.45em,
    [原书名], [Forest Entomology and Pathology, Volume 1: Entomology],
    [出版者], [Springer Nature Switzerland AG, Cham, 2023],
    [ISBN], [978-3-031-11552-3（印刷版）\ 978-3-031-11553-0（电子版）],
    [DOI], [10.1007/978-3-031-11553-0],
  )
  #v(1.4em)
  #par(justify: true, leading: 0.82em)[
    版权声明：原书 © 2023 The Author(s)，以知识共享署名 4.0 国际许可协议（Creative Commons Attribution 4.0 International License, #link("https://creativecommons.org/licenses/by/4.0/")[https://creativecommons.org/licenses/by/4.0/]）开放获取出版。原书封面、插图及其他第三方材料的版权依原书声明。本中文译本为独立翻译作品，非 Springer Nature 官方译本；译文依同一 CC BY 4.0 许可发布，允许在注明原作者与译者、并标明改动的前提下复制、传播与改编。
  ]
  #v(1.0em)
  #par(justify: true, leading: 0.82em)[
    译本说明：本书完整译自原书 2023 年版，共 23 章，涵盖昆虫形态与功能、森林节肢动物多样性、昆虫生态学、种群动态、天敌与植物相互作用、演替，以及各主要取食类群害虫、综合治理、空间动态、监测、育林学、森林健康、气候变化与生物安全等主题。全书保留原书全部插图、表格、图注、表注、参考文献与索引；正文中的学名保持拉丁文并采用斜体，数据图与照片取自原书，图内原有英文标注均按原位置以中文重排。
  ]
  #v(1.0em)
  #par(justify: true, leading: 0.82em)[
    关于本卷：原书分为两卷出版。本卷为第一卷“昆虫学”（Entomology），第二卷为“病理学”（Pathology），中文译本另行出版。各章开放获取声明系原书各章随附声明之译文，随各章正文一并排入。
  ]
  #v(1.6em)
  #align(center, text(size: 8.6pt, fill: luma(110))[坟头草译 · 2026 年 12 月])
]

// ============================================================
//  前言与撰稿人（罗马页码）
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
#include "chapters/ch15.typ"
#include "chapters/ch16.typ"
#include "chapters/ch17.typ"
#include "chapters/ch18.typ"
#include "chapters/ch19.typ"
#include "chapters/ch20.typ"
#include "chapters/ch21.typ"
#include "chapters/ch22.typ"
#include "chapters/ch23.typ"
