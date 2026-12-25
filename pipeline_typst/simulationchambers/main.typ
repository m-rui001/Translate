#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *

#let toc_page() = page(margin: (x: 2.2cm, top: 2.2cm, bottom: 2.1cm))[
  #set par(first-line-indent: 0pt)
  #align(center)[
    #text(font: sans, size: 20pt, weight: "bold", fill: accent)[目　录]
  ]
  #v(0.7em)
  #show outline.entry: set par(first-line-indent: 0pt, leading: 0.70em, spacing: 0.28em)
  #show outline.entry: set text(size: 10.0pt)
  #show outline.entry.where(level: 1): set text(size: 10.4pt, weight: "bold")
  #outline(title: none, depth: 2, indent: auto)
]

#show: book

// ---------------- 封面 / 扉页 / 版权 ----------------
#set page(numbering: none)
#cover_page()
#title_page()
#copyright_page()

// ---------------- 前置部分（罗马数字页码） ----------------
#set page(numbering: "i")
#counter(page).update(1)
#include "chapters/00_front.typ"

// ---------------- 目录 ----------------
#pagebreak()
#toc_page()

// ---------------- 正文（阿拉伯页码） ----------------
#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/ch01.typ"
#include "chapters/refs_ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/refs_ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/refs_ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/refs_ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/refs_ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/refs_ch06.typ"
#include "chapters/ch07.typ"
#include "chapters/refs_ch07.typ"
#include "chapters/ch08.typ"
#include "chapters/refs_ch08.typ"
#include "chapters/ch09.typ"
#include "chapters/refs_ch09.typ"
