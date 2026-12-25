#show "…": it => text(font: "Noto Serif SC", it)
// ============================================================
//  《技术科学的大陆哲学》中文译本 —— 主文件
//  Hub Zwart, Continental Philosophy of Technoscience
//  Springer, Philosophy of Engineering and Technology 38, 2022
//  Typst 0.15.1
// ============================================================
#import "template.typ": *

#show: book

#include "front.typ"

// ---------- 目录 ----------
#pagebreak()
#set page(numbering: "i", number-align: center, header: none)
#block(above: 0.2em, below: 1.2em)[
  #set par(first-line-indent: 0pt)
  #text(font: ("Noto Sans SC", "Times New Roman"), size: 20pt, weight: "bold", fill: accent)[目录]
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
