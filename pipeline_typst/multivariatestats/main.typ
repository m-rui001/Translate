// 《实域与复域中的多元统计分析》
// 原书：Arak M. Mathai, Serge B. Provost, Hans J. Haubold,
//       Multivariate Statistical Analysis in the Real and Complex Domains,
//       Springer 2022（CC BY 4.0）
// 中文翻译：坟头草
#import "template.typ": *
#import "figures.typ": *

// ---------- 封面 ----------
#page(numbering: none, header: none, margin: 0pt)[
  #block(width: 100%, height: 297mm, fill: rgb("#f3f6fa"), {
    // 顶部色带
    place(top + left, rect(width: 210mm, height: 64mm, fill: rgb("#1f3d5c"), stroke: none))
    place(top + left, dx: 0mm, dy: 64mm, rect(width: 210mm, height: 2.2mm, fill: rgb("#b2894a"), stroke: none))
    place(top + left, dx: 20mm, dy: 14mm, [
      #set par(first-line-indent: 0pt, leading: 0.75em)
      #text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, fill: rgb("#d7e2ee"), tracking: 0.12em)[
        SPRINGER · 2022 · OPEN ACCESS（CC BY 4.0）
      ]
    ])
    // 封面主体
    place(top + left, dx: 20mm, dy: 84mm, [
      #set par(first-line-indent: 0pt, leading: 0.82em)
      #text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, fill: rgb("#4f6a85"), tracking: 0.18em)[
        MULTIVARIATE STATISTICAL ANALYSIS
      ]
      #v(2mm)
      #text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, fill: rgb("#4f6a85"), tracking: 0.14em)[
        IN THE REAL AND COMPLEX DOMAINS
      ]
      #v(10mm)
      #block(width: 150mm)[
        #text(font: ("Noto Serif SC", "Times New Roman"), size: 33pt, weight: "bold", fill: rgb("#18324c"))[
          实域与复域中的
          #v(2.5mm)
          多元统计分析
        ]
      ]
      #v(8mm)
      #rect(width: 46mm, height: 1.6pt, fill: rgb("#b2894a"), stroke: none)
      #v(7mm)
      #text(font: ("Times New Roman", "Noto Serif SC"), size: 13pt, fill: rgb("#2c3e50"))[
        Arak M. Mathai　·　Serge B. Provost　·　Hans J. Haubold　著
      ]
      #v(4mm)
      #text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, fill: rgb("#46596c"))[
        数学、统计与矩阵变量分布理论的系统著作
      ]
    ])
    // 右下角装饰矩阵
    place(bottom + right, dx: -20mm, dy: -24mm, {
      set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, fill: rgb("#7b90a5"))
      [#text(size: 11pt, weight: "bold")[坟头草　译]]
    })
    place(bottom + left, dx: 20mm, dy: -24mm, [
      #set par(first-line-indent: 0pt)
      #text(font: ("Times New Roman", "Noto Serif SC"), size: 8.8pt, fill: rgb("#71869b"))[
        全书十五章 · 实域与复域平行理论 · 完整公式、定理与证明
      ]
    ])
    // 淡色矩阵方阵装饰
    place(top + right, dx: -18mm, dy: 20mm, {
      set text(font: ("Times New Roman",), size: 9.5pt, fill: rgb("#8ba4bc"))
      grid(columns: (auto, auto, auto, auto), column-gutter: 7mm, row-gutter: 4mm,
        [$a_(11)$], [$a_(12)$], [$dots.c$], [$a_(1,n)$],
        [$a_(21)$], [$a_(22)$], [$dots.c$], [$a_(2,n)$],
        [$dots.v$], [$dots.v$], [$dots.down$], [$dots.v$],
        [$a_(m,1)$], [$a_(m,2)$], [$dots.c$], [$a_(m,n)$],
      )
    })
  })
]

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
