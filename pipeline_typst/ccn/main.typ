// ============================================================
//  《计算认知神经科学》（第五版）中文译本 —— 主文件
//  Randall C. O'Reilly, Yuko Munakata, Michael J. Frank,
//  Thomas E. Hazy, and Contributors
//  Computational Cognitive Neuroscience, 5th Edition (2024, CC BY 4.0)
//  Typst 0.15.1
// ============================================================
#import "template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

#show: book

// ---------- 封面 ----------
#set page(header: none, numbering: none, margin: 0pt)
#block(width: 100%, height: 297mm, fill: rgb("#f4f7fb"), {
  // 顶部色带
  place(top + left, rect(width: 100%, height: 9mm, fill: rgb("#1b4a6b"), stroke: none))
  // 神经元网络示意图（CeTZ 绘制）
  place(top + left, dx: 76mm, dy: 116mm, canvas({
    import draw: *
    // 三层网络：输入层—隐藏层—输出层
    let layers = (
      ((0, -1.6), (0, -0.55), (0, 0.55), (0, 1.6)),
      ((2.4, -2.0), (2.4, -1.0), (2.4, 0), (2.4, 1.0), (2.4, 2.0)),
      ((4.8, -1.1), (4.8, 0), (4.8, 1.1)),
    )
    // 全连接：浅色细线
    for a in layers.at(0) {
      for b in layers.at(1) { line(a, b, stroke: 0.45pt + rgb("#1b4a6b").lighten(70%)) }
    }
    for b in layers.at(1) {
      for c in layers.at(2) { line(b, c, stroke: 0.45pt + rgb("#1b4a6b").lighten(70%)) }
    }
    // 节点：输入层蓝、隐藏层橙、输出层青绿
    for p in layers.at(0) { circle(p, radius: 0.20, fill: rgb("#2f6497"), stroke: none) }
    for p in layers.at(1) { circle(p, radius: 0.24, fill: rgb("#b07a2a"), stroke: none) }
    for p in layers.at(2) { circle(p, radius: 0.20, fill: rgb("#2a8a7a"), stroke: none) }
  }))
  pad(left: 22mm, right: 20mm, top: 28mm)[
    #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 10.5pt, tracking: 0.25em, fill: rgb("#2f6497"))[认知神经科学 · 计算模型]
    #v(8mm)
    #text(font: ("Times New Roman", "Noto Serif SC", "SimSun"), size: 42pt, weight: "bold", fill: rgb("#16324f"))[计算认知神经科学]
    #v(6mm)
    #box(width: 38mm, height: 1.6pt, fill: rgb("#b07a2a"))
    #v(7mm)
    #block(width: 150mm)[
      #set par(leading: 0.8em, first-line-indent: 0pt)
      #text(font: ("Times New Roman", "Noto Serif SC", "SimSun"), size: 15pt, fill: luma(55))[Computational Cognitive Neuroscience]
      #v(1.5mm)
      #text(font: ("Times New Roman", "Noto Serif SC", "SimSun"), size: 11.5pt, fill: luma(65))[Fifth Edition]
    ]
  ]
  // 底部作者与译者信息
  place(bottom + left, dx: 22mm, dy: -22mm, block(width: 160mm)[
    #set par(first-line-indent: 0pt, leading: 0.8em)
    #text(size: 10.5pt, fill: luma(35))[Randall C. O'Reilly　Yuko Munakata　Michael J. Frank　Thomas E. Hazy　著]
    #v(1mm)
    #text(size: 9pt, fill: luma(55))[多位贡献者　著]
    #v(6mm)
    #text(size: 10.5pt, fill: luma(35))[坟头草　译]
  ])
})

// ---------- 扉页 ----------
#pagebreak()
#set page(header: none, numbering: none, margin: (x: 22mm, y: 26mm))
#align(center)[
  #v(25mm)
  #text(font: ("Times New Roman", "Noto Serif SC", "SimSun"), size: 30pt, weight: "bold", fill: accent)[计算认知神经科学]
  #v(5mm)
  #text(size: 13pt, fill: luma(55))[Computational Cognitive Neuroscience, Fifth Edition]
  #v(22mm)
  #text(size: 12pt)[Randall C. O'Reilly\
  Yuko Munakata\
  Michael J. Frank\
  Thomas E. Hazy　著]
  #v(3mm)
  #text(size: 10pt, fill: luma(55))[多位贡献者　著]
  #v(28mm)
  #text(size: 12pt)[坟头草　译]
  #v(22mm)
  #text(size: 10pt, fill: luma(55))[据 GitHub compcogneuro/book 第五版源文件译出（2024）]
]

// ---------- 版权页 ----------
#pagebreak()
#v(90mm)
#block(inset: (left: 8mm, right: 8mm))[
  #set par(first-line-indent: 0pt, leading: 0.85em)
  #set text(size: 8.8pt, fill: luma(55))
  *计算认知神经科学*（第五版）\
  Randall C. O'Reilly, Yuko Munakata, Michael J. Frank, Thomas E. Hazy, and Contributors 著；坟头草 译。\
  #v(4mm)
  原书 *Computational Cognitive Neuroscience*, Fifth Edition，\
  © 2024 Randall C. O'Reilly, Yuko Munakata, Michael J. Frank, Thomas E. Hazy, and Contributors。\
  原书以 #link("https://github.com/compcogneuro/book/blob/main/LICENSE")[CC-BY-4.0] 许可协议发布；配套模拟以 BSD 3-Clause 许可发布。\
  #v(4mm)
  本书中文译本依据原书 Markdown 源文件翻译，全部公式以 Typst 数学排版，插图取自原书。
]

// ---------- 目录 ----------
#pagebreak()
#set page(
  paper: "a4",
  margin: (inside: 2.15cm, outside: 1.85cm, top: 2.25cm, bottom: 2.0cm),
  header: none,
  numbering: none,
)
#heading(level: 1, numbering: none, outlined: false)[目录]
#outline(title: none, depth: 3, indent: auto)
#set page(numbering: "1")
#counter(page).update(1)

// 前置与正文
#include "chapters/front.typ"
#counter(heading).update(0)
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
#include "chapters/glossary.typ"
#include "chapters/references.typ"
