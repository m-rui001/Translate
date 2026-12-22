#import "./coverkit.typ": cover-page-kit
// 四元数代数
// Quaternion Algebras
// John Voight
// Graduate Texts in Mathematics 288, Springer, 2021 (CC BY 4.0)
// 中文翻译：坟头草
#import "style.typ": *

#set document(
  title: "四元数代数",
  author: ("John Voight", "坟头草（译）"),
)

#show: book

#cover-page-kit((
  layout: "light", motif: "spiral", seed: 6,
  bg: rgb("#f3f1e9"), deep: rgb("#16213e"), panel: rgb("#1d2b4f"), ink: rgb("#17213a"), subink: rgb("#676b76"), accent: rgb("#9c6b22"), accent2: rgb("#e5c47f"), m1: rgb("#9fb3d9"), m2: rgb("#e5c47f"), m3: rgb("#1d2b4f"),
  serif: true,
  size: 44pt,
  series: "GRADUATE TEXTS IN MATHEMATICS · 288",
  title: ("四元数代数",),
  orig: "Quaternion Algebras",
  tags: "代数 · 数论 · 算术几何 · 拓扑",
  authors: "John Voight　著",
  authors_orig: "Springer Nature · 2021",
  pub: "Springer　·　2021",
  foot: "开放获取 · CC BY 4.0",
))

// ---------- 版权页 ----------
#page(numbering: none)[
  #v(1fr)
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #text(size: 9.1pt)[
    *书名*　四元数代数

    *原书名*　Quaternion Algebras

    *作者*　John Voight

    *丛书*　Graduate Texts in Mathematics, Vol. 288

    *出版*　Springer Nature Switzerland AG, 2021

    *原著 DOI*　10.1007/978-3-030-56694-4

    *原著 ISBN*　978-3-030-56692-0（精装）　978-3-030-56694-4（电子版）

    *中文翻译*　坟头草

    #v(0.5em)
    原著 © The Author(s) 2021，以 Creative Commons Attribution 4.0 International (CC BY 4.0) 许可开放获取。
    本中文译本基于同一许可发布，供学习与研究使用。

    #v(0.5em)
    中文版书名、术语与版式由译者拟定；书中数学记号、定理与公式编号均与原书保持一致。
    封面与全书版式由译者重排。
  ]
  #v(1fr)
  #align(center, text(size: 8.4pt, fill: luma(120))[译本排版：Typst 0.15.1])
]

// ---------- 前置部分（罗马数字页码） ----------
#set page(numbering: "i")
#counter(page).update(1)

#include "chapters/preface.typ"
#include "chapters/ack.typ"

// ---------- 目录 ----------
#pagebreak()
#align(center, text(size: 18pt, weight: "bold")[目录])
#v(0.5em)
#outline(title: none, depth: 2, indent: auto)

// ---------- 正文（阿拉伯数字页码，从 1 开始） ----------
#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/ch01.typ"
#include "chapters/part1.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"
#include "chapters/ch08.typ"
#include "chapters/part2.typ"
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
#include "chapters/ch24.typ"
#include "chapters/part3.typ"
#include "chapters/ch25.typ"
#include "chapters/ch26.typ"
#include "chapters/ch27.typ"
#include "chapters/ch28.typ"
#include "chapters/ch29.typ"
#include "chapters/ch30.typ"
#include "chapters/ch31.typ"
#include "chapters/part4.typ"
#include "chapters/ch32.typ"
#include "chapters/ch33.typ"
#include "chapters/ch34.typ"
#include "chapters/ch35.typ"
#include "chapters/ch36.typ"
#include "chapters/ch37.typ"
#include "chapters/ch38.typ"
#include "chapters/ch39.typ"
#include "chapters/part5.typ"
#include "chapters/ch40.typ"
#include "chapters/ch41.typ"
#include "chapters/ch42.typ"
#include "chapters/ch43.typ"
#include "chapters/symbols.typ"
#include "chapters/bib.typ"
#include "chapters/index.typ"
