#show "…": it => text(font: "Noto Serif SC", it)
// ============================================================
//  《代尔夫特计算基础（第二版）》中文译本 —— 主文件
//  Stefan Hugtenburg & Neil Yorke-Smith
//  Delftse Foundations of Computation, 2nd ed. (TUD-2.0.1, 2022)
//  TU Delft OPEN Publishing, CC BY-NC-SA 4.0
//  Typst 0.15.1
// ============================================================
#import "template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

#show: book

// ==================== 封面 ====================
#set page(header: none, numbering: none, margin: 0pt)
#block(width: 100%, height: 297mm, fill: white, {
  // 左侧蓝色书脊
  place(top + left, rect(width: 67mm, height: 297mm, fill: accent, stroke: none))
  // 书脊上部：中文书名
  place(top + left, dx: 10mm, dy: 26mm, block(width: 47mm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.9em)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 29pt, weight: "bold", fill: white)[代尔夫特]
    #v(0.12em)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 29pt, weight: "bold", fill: white)[计算基础]
    #v(0.9em)
    #line(length: 22mm, stroke: 1.2pt + rgb("#e6b566"))
    #v(0.9em)
    #text(font: ("Times New Roman", "Noto Serif SC"), size: 13.5pt, fill: rgb("#dbeeff"))[第二版]
  ])
  // 书脊下部：作者与译者
  place(bottom + left, dx: 10mm, dy: -24mm, block(width: 47mm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.9em)
    #text(size: 10pt, fill: rgb("#dcefff"))[斯特凡·胡赫滕堡]
    #v(0.2em)
    #text(size: 10pt, fill: rgb("#dcefff"))[尼尔·约克-史密斯]
    #v(0.5em)
    #text(size: 9pt, fill: rgb("#b9d8f2"))[著]
    #v(1.2em)
    #text(size: 10pt, fill: white)[坟头草　译]
    #v(0.4em)
    #text(font: "Times New Roman", size: 8.5pt, fill: rgb("#b9d8f2"))[translated by Fentoucao]
  ])
  // 右侧：数理逻辑面板
  place(top + right, dx: -18mm, dy: 22mm, block(width: 122mm)[
    #align(center)[
      #text(font: ("Times New Roman", "Noto Serif SC"), size: 12.5pt, fill: luma(75))[Delftse Foundations of Computation]
      #v(0.3em)
      #text(font: ("Times New Roman", "Noto Serif SC"), size: 10.5pt, fill: luma(95))[Second TU Delft Edition · TUD-2.0.1]
    ]
  ])
  place(top + right, dx: -38mm, dy: 67mm, rotate(0deg, canvas({
    import draw: *
    // 圆角外框
    rect((0, 0), (8.2, 8.6), radius: 0.14, fill: rgb("#f7fbff"), stroke: (paint: accent.lighten(20%), thickness: 1.2pt))
    // 推理式 p → q, p ⊢ q
    content((2.15, 7.35), text(size: 30pt, weight: "bold", fill: accent, {[p]}))
    content((4.1, 7.35), text(size: 26pt, {text(size: 26pt, fill: accent)[→]}))
    content((6.05, 7.35), text(size: 30pt, weight: "bold", fill: accent, {[q]}))
    content((4.1, 5.75), text(size: 30pt, weight: "bold", fill: accent, {[p]}))
    line((1.65, 4.75), (6.55, 4.75), stroke: 1.5pt + accent)
    content((4.1, 3.65), text(size: 30pt, weight: "bold", fill: accent, {[q]}))
    content((4.1, 1.75), text(size: 10pt, {text(size: 10pt, fill: luma(95))[逻辑推理 · 证明 · 集合 · 关系]}))
  })))
  // 底部出版社信息
  place(bottom + right, dx: -18mm, dy: -20mm, block(width: 122mm)[
    #set par(first-line-indent: 0pt, leading: 0.8em)
    #align(right)[
      #text(size: 10pt, fill: luma(70))[TU Delft OPEN Publishing · 2022]
      #v(0.25em)
      #text(font: "Times New Roman", size: 8.5pt, fill: luma(105))[CC BY-NC-SA 4.0]
    ]
  ])
})

// ==================== 扉页 ====================
#pagebreak()
#set page(header: none, numbering: none, margin: (x: 22mm, y: 26mm))
#align(center)[
  #v(24mm)
  #text(font: ("Noto Sans SC", "Times New Roman"), size: 30pt, weight: "bold", fill: accent)[代尔夫特计算基础]
  #v(0.5em)
  #text(font: ("Noto Sans SC", "Times New Roman"), size: 16pt, fill: luma(52))[第二版]
  #v(0.9em)
  #text(font: "Times New Roman", size: 13pt, fill: luma(68))[Delftse Foundations of Computation]
  #v(0.25em)
  #text(font: "Times New Roman", size: 10.5pt, fill: luma(85))[Second TU Delft Edition (TUD-2.0.1, August 2022)]
  #v(28mm)
  #text(size: 13.5pt)[斯特凡·胡赫滕堡　尼尔·约克-史密斯　著]
  #v(0.6em)
  #text(font: "Times New Roman", size: 10pt, fill: luma(80))[Stefan Hugtenburg and Neil Yorke-Smith]
  #v(26mm)
  #text(size: 12pt, fill: luma(45))[坟头草　译]
  #v(1fr)
  #text(size: 9pt, fill: luma(100))[本译本依据 TU Delft OPEN Publishing 开放获取版本译出]
]

// ==================== 版权与版本说明 ====================
#pagebreak()
#set page(header: none, numbering: "i", margin: (x: 22mm, y: 24mm))
#counter(page).update(1)
#set par(first-line-indent: 0pt)
#v(16mm)
#text(font: ("Noto Sans SC", "Times New Roman"), size: 14pt, weight: "bold", fill: accent)[图书信息与版权说明]
#v(3mm)
#line(length: 100%, stroke: 0.6pt + rule-gray)
#v(6mm)
#set text(size: 9.7pt)
#grid(columns: (auto, 1fr), column-gutter: 1.2em, row-gutter: 0.55em,
  [原书名], [Delftse Foundations of Computation, 2nd edition],
  [作者], [Stefan Hugtenburg、Neil Yorke-Smith],
  [版本], [Second TU Delft Edition, TUD-2.0.1, August 2022],
  [出版], [Delft University of Technology, Delft, The Netherlands / TU Delft OPEN Publishing],
  [DOI], [https://doi.org/10.5074/t.2022.005],
  [ISBN], [电子版 978-94-6366-598-8；平装版 978-94-6366-597-1],
  [许可], [Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International（CC BY-NC-SA 4.0）],
  [中译书名], [代尔夫特计算基础（第二版）],
  [译者], [坟头草],
)
#v(8mm)
#set par(first-line-indent: (amount: 2em, all: true), leading: 0.84em, justify: true)
#text(size: 9.5pt)[
  本书原著 *Delftse Foundations of Computation*（第 2 版，TUD-2.0.1，2022 年 8 月）由 Stefan Hugtenburg 与 Neil Yorke-Smith 编写，©2011 Carol Critchlow and David Eck，©2018–22 Stefan Hugtenburg and Neil Yorke-Smith，©2018–22 TU Delft Open。原著以 CC BY-NC-SA 4.0 许可协议发布，可在保留署名、非商业用途并以相同许可协议共享的条件下自由复制、分发与改编。中译本依据该许可协议译出并重新排版；原著作者与 TU Delft 与中译本中的任何错误无关。
]
#v(3mm)
#text(size: 9.5pt)[
  原著改编自 Carol Critchlow 与 David Eck 的 *Foundations of Computation*（2.3 版，2011 年夏，CC BY-NC-SA 4.0），并使用了部分来自英文维基百科（CC BY-SA 3.0）的材料。TU Delft 版作者对原著中的错误负责。原著致谢 M. de Jong、T. Klos、I. van Kreveld、F. Mulder、H. Tonino、E. Walraven，以及所有报告错误或提供习题解答的学生。习题解答贡献者见书末“解答贡献者”名单。
]
#v(3mm)
#text(size: 9.5pt)[
  原著的最新版本可从 TU Delft Open Textbook 仓库（textbooks.open.tudelft.nl）在线使用或免费下载；非 TU Delft 版本（含额外材料）见 math.hws.edu/FoundationsOfComputation/。中译本保留原著章节结构、定义/定理编号、图号与习题编号，所有图示、表格与公式均依据原著整理、重绘或转写为 Typst 数学公式；位图照片沿用原著图片并配中文图注。原著中图片与第三方材料的版权归各原权利人所有。中译本中的翻译错误与疏漏由译者负责。
]
#v(5mm)
#align(right)[
  #image(figroot + "tudelft-open.png", width: 42mm)
  #v(1mm)
  #text(font: "Times New Roman", size: 8.5pt, fill: luma(80))[TU Delft OPEN Publishing]
]
#v(1fr)
#align(center)[#text(size: 8.5pt, fill: luma(110))[Typst 0.15.1 排版　·　坟头草 译]]

// ==================== 献词 ====================
#pagebreak()
#set page(header: none, numbering: "i")
#set par(first-line-indent: 0pt)
#align(center + horizon)[
  #text(font: ("Noto Serif SC", "Times New Roman"), size: 15pt, fill: luma(38))[献给 CSE1300 的学生们]
]

// ==================== 目录 ====================
#pagebreak()
#set page(header: none, numbering: "i", margin: (inside: 2.0cm, outside: 1.8cm, top: 2.0cm, bottom: 1.9cm))
#set par(first-line-indent: 0pt, justify: false)
#align(center)[
  #text(font: ("Noto Sans SC", "Times New Roman"), size: 20pt, weight: "bold", fill: accent)[目　录]
]
#v(0.9em)
#show outline.entry: set text(size: 9.7pt)
#outline(title: none, depth: 2, indent: auto)

// ==================== 正文 ====================
#pagebreak()
#set page(numbering: "1", header: body-header, margin: (inside: 2.1cm, outside: 1.85cm, top: 2.15cm, bottom: 1.95cm))
#set par(first-line-indent: (amount: 2em, all: true), leading: 0.85em, spacing: 0.8em, justify: true)
#counter(page).update(1)

#include "chapters/ch1.typ"
#include "chapters/ch2.typ"
#include "chapters/ch3.typ"
#include "chapters/ch4.typ"
#include "chapters/ch5.typ"
#include "chapters/solutions.typ"
#include "chapters/backmatter.typ"
