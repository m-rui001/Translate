// ============================================================
//  《量子场论中的散射振幅》中文译本 —— 主文件
//  Scattering Amplitudes in Quantum Field Theory (2024)
//  Typst 0.15.1
// ============================================================
#import "template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

#show: book

// ---------- 封面 ----------
#set page(header: none, numbering: none, margin: 0pt)
#block(width: 100%, height: 297mm, fill: rgb("#f4f7fb"), {
  place(top + left, dx: 18mm, dy: 22mm, canvas({
    import "@preview/cetz:0.5.3": canvas, draw
    import draw: *
    // 抽象散射示意图：两束入射粒子经相互作用区散射为三束出射粒子
    set-style(stroke: (paint: rgb("#1a3c6e").lighten(40%), thickness: 0.9pt))
    line((-1.2, 0.7), (3.0, 0.2))
    line((-1.2, 0.3), (3.0, -0.5))
    line((1.4, 0.4), (4.4, 1.0))
    line((1.4, 0.1), (4.4, 0.0))
    line((1.4, -0.2), (4.4, -0.9))
    circle((1.0, 0.25), radius: 0.32, fill: rgb("#1a3c6e").lighten(65%), stroke: (paint: rgb("#1a3c6e").lighten(25%), thickness: 0.8pt))
    set-style(stroke: (paint: rgb("#1a3c6e").lighten(15%), thickness: 0.7pt))
    line((0.72, 0.45), (0.90, 0.48))
    line((1.10, 0.48), (1.28, 0.45))
    line((0.72, 0.05), (0.90, 0.08))
    line((1.10, 0.08), (1.28, 0.05))
  }))
  pad(left: 22mm, right: 20mm, top: 105mm)[
    #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 11pt, tracking: 0.25em, fill: rgb("#2f6497"))[理论物理 · 译本]
    #v(9mm)
    #text(font: ("Times New Roman", "Noto Serif SC", "SimSun"), size: 44pt, weight: "bold", fill: rgb("#16324f"))[量子场论中的散射振幅]
    #v(6mm)
    #box(width: 38mm, height: 1.6pt, fill: rgb("#b07a2a"))
    #v(7mm)
    #block(width: 140mm)[
      #set par(leading: 0.85em, first-line-indent: 0pt)
      #text(font: ("Times New Roman", "Noto Serif SC", "SimSun"), size: 15pt, fill: luma(55))[Scattering Amplitudes in Quantum Field Theory]
    ]
    #v(1fr)
    #text(size: 13pt, fill: luma(35))[Simon Badger　Johannes Henn　Jan Christoph Plefka　Simone Zoia　著]
    #v(2mm)
    #text(size: 10pt, fill: luma(60))[Lecture Notes in Physics, Volume 1021]
    #v(12mm)
    #text(size: 12pt, fill: luma(40))[坟头草　译]
  ]
})

// ---------- 扉页 ----------
#pagebreak()
#set page(header: none, numbering: none, margin: (x: 22mm, y: 26mm))
#align(center)[
  #v(25mm)
  #text(font: ("Times New Roman", "Noto Serif SC", "SimSun"), size: 30pt, weight: "bold", fill: accent)[量子场论中的散射振幅]
  #v(5mm)
  #text(size: 13pt, fill: luma(55))[Scattering Amplitudes in Quantum Field Theory]
  #v(22mm)
  #text(size: 14pt)[Simon Badger　Johannes Henn　Jan Christoph Plefka　Simone Zoia　著]
  #v(3mm)
  #text(size: 10.5pt, fill: luma(55))[Lecture Notes in Physics 1021]
  #v(28mm)
  #text(size: 12pt)[坟头草　译]
  #v(22mm)
  #text(size: 10pt, fill: luma(55))[依据 Springer 2024 年版（CC BY 4.0）译出]
]

// ---------- 版权与译注 ----------
#pagebreak()
#v(65mm)
#block(inset: (left: 8mm, right: 8mm))[
  #set par(first-line-indent: 0pt, leading: 0.85em)
  #set text(size: 8.8pt, fill: luma(55))
  *量子场论中的散射振幅*\
  Simon Badger、Johannes Henn、Jan Christoph Plefka、Simone Zoia 著；坟头草 译。\
  #v(4mm)
  原书 *Scattering Amplitudes in Quantum Field Theory*，Springer, Lecture Notes in Physics 1021（2024），
  © The Author(s) 2024，以 Creative Commons Attribution 4.0 International License 开放获取出版。\
  #v(4mm)
  本书中文译本依据原书翻译；书中公式采用 Typst 数学排版，插图依据原书图重排并以 CeTZ 重绘部分关键示意图。
]

// ---------- 目录 ----------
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

// ---------- 前言与致谢（不占章编号） ----------
#include "chapters/front.typ"
#counter(heading).update(0)

// ---------- 正文 ----------
#include "chapters/ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/appendix.typ"
