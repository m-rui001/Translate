#show "…": it => text(font: "Noto Serif SC", it)
// ============================================================
//  《静态分析导论：抽象解释视角》中文译本 —— 主文件
//  Xavier Rival, Kwangkeun Yi · MIT Press, 2020
//  Typst 0.15.1
// ============================================================
#import "template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

#show: book

#include "chapters/front.typ"

// ---------- 目录（罗马数字页码） ----------
#pagebreak()
#set page(numbering: "i", number-align: center)
#block(above: 0.3em, below: 1.0em)[
  #set par(first-line-indent: 0pt)
  #text(font: ("Noto Sans SC", "Times New Roman"), size: 19pt, weight: "bold", fill: accent)[目录]
]
#outline(title: none, depth: 2, indent: auto)

// ---------- 正文 ----------
#pagebreak()
#set page(numbering: "1", number-align: center)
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
#include "chapters/appA.typ"
#include "chapters/appB.typ"
#include "chapters/refs.typ"
#include "chapters/index.typ"
