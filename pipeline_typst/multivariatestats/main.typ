#show "…": it => text(font: "Noto Serif SC", it)
// 《实域与复域中的多元统计分析》
// 原书：Arak M. Mathai, Serge B. Provost, Hans J. Haubold,
//       Multivariate Statistical Analysis in the Real and Complex Domains,
//       Springer 2022（CC BY 4.0）
// 中文翻译：坟头草
#import "template.typ": *
#import "figures.typ": *
#import "cover_b2.typ": b2cover-page

#show: book
#b2cover-page()

// ---------- 前置部分（罗马页码） ----------
#set page(numbering: "i")
#counter(page).update(1)
#include "chapters/00_front.typ"

// ---------- 目录 ----------
#page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt)
  #show outline.entry.where(level: 1): it => {
    v(0.45em, weak: true)
    strong(it)
  }
  #show outline.entry.where(level: 2): it => {
    set text(size: 9.8pt)
    it
  }
  #align(center, text(size: 20pt, weight: "bold", font: ("Noto Sans SC",), fill: accent, tracking: 0.15em)[目　录])
  #v(0.65em)
  #outline(title: none, depth: 2)
]

// ---------- 正文（阿拉伯页码，从 1 开始） ----------
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/01_ch1.typ"
#include "chapters/02_ch2.typ"
#include "chapters/03_ch3.typ"
#include "chapters/04_ch4.typ"
#include "chapters/05_ch5.typ"
#include "chapters/06_ch6.typ"
#include "chapters/07_ch7.typ"
#include "chapters/08_ch8.typ"
#include "chapters/09_ch9.typ"
#include "chapters/10_ch10.typ"
#include "chapters/11_ch11.typ"
#include "chapters/12_ch12.typ"
#include "chapters/13_ch13.typ"
#include "chapters/14_ch14.typ"
#include "chapters/15_ch15.typ"
#include "chapters/16_back.typ"
