// ============================================================
//  《量子计算讲义》中文译本 —— 主文件
//  Ronald de Wolf, Quantum Computing: Lecture Notes (v6, 2026)
//  Typst 0.15.1 + CeTZ 0.5.3
// ============================================================
#import "template.typ": *
#import "figures.typ": *

#show: book

// ---------- 封面 ----------
#set page(header: none, numbering: none, margin: 0pt)
#block(width: 100%, height: 297mm, fill: rgb("#f4f7fb"), {
  place(top + left, dx: 18mm, dy: 22mm, canvas({
    import "@preview/cetz:0.5.3": canvas, draw
    import draw: *
    set-style(stroke: (paint: rgb("#1a3c6e").lighten(55%), thickness: 0.6pt))
    // 抽象的量子线路装饰：几条导线、Hadamard 门与受控非
    for i in range(0, 5) {
      line((0, i * 0.9), (13, i * 0.9))
    }
    set-style(stroke: (paint: rgb("#1a3c6e").lighten(35%), thickness: 0.8pt), fill: white)
    rect((2.2, 2.55), (3.2, 3.15))
    rect((5.4, 0.75), (6.4, 1.35))
    rect((5.4, 2.55), (6.4, 3.15))
    circle((8.4, 2.85), radius: 0.12, fill: rgb("#1a3c6e").lighten(35%), stroke: none)
    line((8.4, 2.85), (8.4, 0.9))
    circle((8.4, 0.9), radius: 0.26, fill: white)
    line((8.14, 0.9), (8.66, 0.9))
    line((8.4, 0.64), (8.4, 1.16))
  }))
  pad(left: 22mm, right: 20mm, top: 105mm, bottom: 14mm)[
    #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 11pt, tracking: 0.25em, fill: rgb("#2f6497"))[理论计算机科学 · 译本]
    #v(9mm)
    #text(font: ("Times New Roman", "Noto Serif SC", "SimSun"), size: 48pt, weight: "bold", fill: rgb("#16324f"))[量子计算讲义]
    #v(6mm)
    #box(width: 38mm, height: 1.6pt, fill: rgb("#b07a2a"))
    #v(7mm)
    #block(width: 130mm)[
      #set par(leading: 0.85em, first-line-indent: 0pt)
      #text(font: ("Times New Roman", "Noto Serif SC", "SimSun"), size: 15pt, fill: luma(55))[Quantum Computing: Lecture Notes]
    ]
    #v(1fr)
    #text(size: 13pt, fill: luma(35))[Ronald de Wolf　著]
    #v(2mm)
    #text(size: 10pt, fill: luma(60))[QuSoft, CWI and University of Amsterdam]
    #v(12mm)
    #text(size: 12pt, fill: luma(40))[坟头草　译]
  ]
})

// ---------- 扉页 ----------
#pagebreak()
#set page(header: none, numbering: none, margin: (x: 22mm, y: 26mm))
#align(center)[
  #v(25mm)
  #text(font: ("Times New Roman", "Noto Serif SC", "SimSun"), size: 30pt, weight: "bold", fill: accent)[量子计算讲义]
  #v(5mm)
  #text(size: 13pt, fill: luma(55))[Quantum Computing: Lecture Notes]
  #v(22mm)
  #text(size: 15pt)[Ronald de Wolf　著]
  #v(3mm)
  #text(size: 11pt, fill: luma(55))[QuSoft, CWI and University of Amsterdam]
  #v(28mm)
  #text(size: 12pt)[坟头草　译]
  #v(22mm)
  #text(size: 10pt, fill: luma(55))[依据 arXiv:1907.09415v6（2026 年 8 月版）译出]
]

// ---------- 献词 ----------
#pagebreak()
#set page(header: none, numbering: none)
#align(center + horizon)[
  #text(size: 11pt, fill: luma(45))[
    谨以此书纪念我的父亲\
    Abraham de Wolf（1942—2019）
  ]
]

// ---------- 版权与译注 ----------
#pagebreak()
#v(65mm)
#block(inset: (left: 8mm, right: 8mm))[
  #set par(first-line-indent: 0pt, leading: 0.85em)
  #set text(size: 8.8pt, fill: luma(55))
  *量子计算讲义*\
  Ronald de Wolf 著；坟头草 译。\
  #v(4mm)
  原书 *Quantum Computing: Lecture Notes*（v6，2026 年 8 月），\
  © 2026 Ronald de Wolf，Amsterdam。\
  原书说明：未经授权将本讲义翻译为其他语言均构成侵权。\
  #v(4mm)
  本书中文译本仅供学习、研究与非商业交流使用；书中公式采用 Typst 数学排版，全部插图均以 CeTZ 重绘。
]

// ---------- 正文：目录、前言与各章 ----------
#pagebreak()
#set page(
  paper: "a4",
  margin: (inside: 2.15cm, outside: 1.85cm, top: 2.2cm, bottom: 2.0cm),
  header: none,
  numbering: none,
)
#heading(level: 1, numbering: none, outlined: false)[目录]
#outline(title: none, depth: 3, indent: auto)
#set page(numbering: "1")

// 前言与致谢（不占用章编号）
#include "chapters/front.typ"
#counter(heading).update(0)

// 正文章节与附录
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
#include "chapters/ch24.typ"

// 参考文献
#include "chapters/references.typ"
