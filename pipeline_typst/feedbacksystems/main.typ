// ============================================================
//  《反馈系统：面向科学家与工程师的导论》中文译本 —— 主文件
//  Karl Johan Åström & Richard M. Murray, Feedback Systems, 2nd ed.
//  Typst 0.15.1
// ============================================================
#import "template.typ": *
#import "@preview/cetz:0.5.3": canvas

#show: book

// ---------- 封面 ----------
#set page(header: none, numbering: none, margin: 0pt)
#block(width: 100%, height: 297mm, fill: rgb("#f2f6fa"), {
  place(top + left, dx: 18mm, dy: 22mm, canvas({
    import "@preview/cetz:0.5.3": canvas, draw
    import draw: *
    // 抽象反馈回路示意图
    set-style(stroke: (paint: rgb("#1a3c6e").lighten(55%), thickness: 0.7pt))
    let col = rgb("#1a3c6e").lighten(30%)
    set-style(stroke: (paint: col, thickness: 0.9pt), fill: white)
    // 求和点
    circle((2.0, 2.2), radius: 0.32)
    // 控制器与被控过程方框
    rect((3.2, 1.55), (5.4, 2.85))
    rect((7.0, 1.55), (9.8, 2.85))
    // 连线
    line((0.2, 2.2), (1.68, 2.2))
    line((2.32, 2.2), (3.2, 2.2))
    line((5.4, 2.2), (7.0, 2.2))
    line((9.8, 2.2), (11.4, 2.2))
    // 反馈支路
    line((10.5, 2.2), (10.5, 0.65), (2.0, 0.65), (2.0, 1.88))
    // 箭头
    line((1.95, 2.25), (2.0, 2.2), (2.05, 2.25))
    line((3.15, 2.25), (3.2, 2.2), (3.25, 2.25))
    line((6.95, 2.25), (7.0, 2.2), (7.05, 2.25))
    line((11.35, 2.25), (11.4, 2.2), (11.45, 2.25))
    // 标签
    set-style(stroke: none, fill: col)
    content((4.3, 2.2), [$C(s)$])
    content((8.4, 2.2), [$P(s)$])
    content((6.2, 2.2), [$−$], stroke: none)
    content((9.9, 2.45), [$u$])
    content((11.0, 2.45), [$y$])
  }))
  pad(left: 24mm, right: 22mm, top: 92mm, bottom: 16mm)[
    #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 10.5pt, tracking: 0.2em, fill: rgb("#2f6497"))[控制科学与工程 · 经典教材译本]
    #v(8mm)
    #text(font: ("Times New Roman", "Noto Serif SC", "SimSun"), size: 40pt, weight: "bold", fill: rgb("#16324f"))[反馈系统]
    #v(4mm)
    #text(font: ("Times New Roman", "Noto Serif SC", "SimSun"), size: 21pt, fill: rgb("#24496f"))[面向科学家与工程师的导论]
    #v(8mm)
    #block(width: 42mm, height: 0.9pt, fill: rgb("#b07a2a"))
    #v(8mm)
    #block(width: 135mm)[
      #set par(leading: 1.55em, first-line-indent: 0pt)
      #text(font: ("Times New Roman", "Noto Serif SC", "SimSun"), size: 13pt, fill: luma(55))[Feedback Systems: An Introduction for Scientists and Engineers]
      #v(1mm)
      #text(size: 10.5pt, fill: luma(65))[Second Edition]
    ]
    #v(1fr)
    #text(size: 13pt, fill: luma(35))[Karl Johan Åström　Richard M. Murray　著]
    #v(2mm)
    #text(size: 9.5pt, fill: luma(60))[Lund University　California Institute of Technology]
    #v(9mm)
    #text(size: 12pt, fill: luma(40))[坟头草　译]
  ]
})

// ---------- 扉页 ----------
#pagebreak()
#set page(header: none, numbering: none, margin: (x: 22mm, y: 26mm))
#align(center)[
  #v(24mm)
  #text(font: ("Times New Roman", "Noto Serif SC", "SimSun"), size: 30pt, weight: "bold", fill: accent)[反馈系统]
  #v(3mm)
  #text(font: ("Times New Roman", "Noto Serif SC", "SimSun"), size: 16pt, fill: luma(50))[面向科学家与工程师的导论]
  #v(7mm)
  #text(size: 12pt, fill: luma(55))[Feedback Systems: An Introduction for Scientists and Engineers]
  #v(24mm)
  #text(size: 15pt)[Karl Johan Åström　Richard M. Murray　著]
  #v(3mm)
  #text(size: 10.5pt, fill: luma(55))[Lund University, Sweden · California Institute of Technology, USA]
  #v(30mm)
  #text(size: 12pt)[坟头草　译]
  #v(18mm)
  #text(size: 10pt, fill: luma(55))[依据 2021 年第二版（Version v3.1.5, 2020-07-24）译出]
]

// ---------- 版权与译注 ----------
#pagebreak()
#v(58mm)
#block(inset: (left: 10mm, right: 10mm))[
  #set par(first-line-indent: 0pt, leading: 1.6em)
  #set text(size: 8.8pt, fill: luma(55))
  *反馈系统：面向科学家与工程师的导论*\
  Karl Johan Åström、Richard M. Murray 著；坟头草 译。\
  #v(4mm)
  原书 *Feedback Systems: An Introduction for Scientists and Engineers*, Second Edition,\
  Version v3.1.5 (2020-07-24)，© 2021 Karl Johan Åström and Richard M. Murray。\
  #v(4mm)
  本书中文译本仅供学习、研究与交流使用；书名、术语与公式尽量遵循国内控制科学与工程领域通行译法。书中公式采用 Typst 数学排版，图、表与习题按原书顺序编排；原书参考文献保留原文并按顺序编号。\
  #v(4mm)
  原书电子版可从 http://fbsbook.org 获取。
]

// ---------- 目录 ----------
#pagebreak()
#set page(
  paper: "a4",
  margin: (inside: 2.05cm, outside: 1.75cm, top: 2.15cm, bottom: 1.95cm),
  header: none,
  numbering: none,
)
#block(above: 0.2em, below: 1.2em)[
  #set par(first-line-indent: 0pt)
  #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 20pt, weight: "bold", fill: accent)[目录]
]
#outline(title: none, depth: 3, indent: auto)
#set page(numbering: "1", number-align: center)

// ---------- 前言 ----------
#include "chapters/front.typ"

// ---------- 正文各章 ----------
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

// ---------- 参考文献 ----------
#include "chapters/references.typ"
