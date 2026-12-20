// ============================================================
//  《纠缠的大脑：知觉、认知与情绪如何交织》中文译本 —— 主文件
//  Luiz Pessoa, The Entangled Brain: How Perception, Cognition,
//  and Emotion Are Woven Together (MIT Press, 2022, CC BY-NC-ND 4.0)
//  Typst 0.15.1
// ============================================================
#import "template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

#show: book

// ---------- 封面 ----------
#set page(header: none, numbering: none, margin: 0pt)
#block(width: 100%, height: 297mm, fill: rgb("#f3f6fa"), {
  place(top + left, rect(width: 100%, height: 10mm, fill: rgb("#1f4e79"), stroke: none))
  place(bottom + left, rect(width: 100%, height: 5mm, fill: rgb("#b5651d"), stroke: none))
  // 网络脑示意图（CeTZ 绘制）
  place(top + left, dx: 112mm, dy: 112mm, canvas({
    import draw: *
    set-style(stroke: 0.9pt + rgb("#1f4e79").lighten(55%))
    let nodes = (
      (0.0, 1.2), (0.55, 1.75), (1.2, 1.5), (1.75, 1.85), (2.35, 1.45),
      (2.8, 0.95), (2.45, 0.4), (2.85, -0.15), (2.35, -0.7), (1.75, -0.95),
      (1.2, -0.75), (0.6, -1.0), (0.15, -0.55), (-0.25, 0.1), (0.15, 0.65),
      (1.45, 1.05), (1.55, 0.25), (1.0, 0.0), (1.95, 0.55), (0.9, 1.55),
    )
    // 外部椭圆轮廓（模拟脑的外形）
    circle((1.3, 0.42), radius: 1.75, fill: none, stroke: (paint: rgb("#1f4e79").lighten(60%), thickness: 1.2pt))
    let edges = (
      (0,1),(1,2),(2,3),(3,4),(4,5),(5,6),(6,7),(7,8),(8,9),(9,10),
      (10,11),(11,12),(12,13),(13,14),(14,0),(0,15),(1,15),(2,15),(3,19),
      (15,16),(16,17),(17,18),(18,6),(16,19),(19,3),(12,17),(10,16),(5,18),
      (8,18),(13,17),(14,17),(9,16),(7,18),(4,15),(19,1),
    )
    for (a, b) in edges {
      line(nodes.at(a), nodes.at(b), stroke: 0.75pt + rgb("#1f4e79").lighten(78%))
    }
    for (i, p) in nodes.enumerate() {
      let col = if calc.even(i) { rgb("#1f4e79") } else if calc.rem(i, 5) == 0 { rgb("#b5651d") } else { rgb("#4a7ba6") }
      circle(p, radius: 0.085, fill: col, stroke: none)
    }
    // 高亮几条连接
    line(nodes.at(0), nodes.at(15), stroke: 1.4pt + rgb("#b5651d").lighten(10%))
    line(nodes.at(15), nodes.at(18), stroke: 1.4pt + rgb("#b5651d").lighten(10%))
    line(nodes.at(18), nodes.at(8), stroke: 1.4pt + rgb("#b5651d").lighten(10%))
    line(nodes.at(16), nodes.at(17), stroke: 1.4pt + rgb("#1f4e79"))
    line(nodes.at(17), nodes.at(12), stroke: 1.4pt + rgb("#1f4e79"))
  }, length: 1.75cm))
  pad(left: 22mm, right: 20mm, top: 34mm)[
    #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 10pt, tracking: 0.22em, fill: rgb("#2f6497"))[认知神经科学 · 网络与系统]
    #v(8mm)
    #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 42pt, weight: "bold", fill: rgb("#16324f"))[纠缠的大脑]
    #v(5mm)
    #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 17pt, weight: "bold", fill: rgb("#1f4e79"))[知觉、认知与情绪如何交织]
    #v(7mm)
    #box(width: 40mm, height: 1.6pt, fill: rgb("#b5651d"))
    #v(8mm)
    #block(width: 92mm)[
      #set par(leading: 0.8em, first-line-indent: 0pt)
      #text(font: ("Times New Roman", "Noto Serif SC"), size: 14.5pt, fill: luma(55))[The Entangled Brain]
      #v(1.2mm)
      #text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt, fill: luma(65))[How Perception, Cognition, and Emotion Are Woven Together]
    ]
  ]
  place(bottom + left, dx: 22mm, dy: -24mm, block(width: 165mm)[
    #set par(first-line-indent: 0pt, leading: 0.8em)
    #text(size: 11pt, fill: luma(35))[Luiz Pessoa　著]
    #v(1.2mm)
    #text(size: 9pt, fill: luma(55))[MIT Press · 2022]
    #v(7mm)
    #text(size: 11pt, fill: luma(35))[坟头草　译]
  ])
})

// ---------- 扉页 ----------
#pagebreak()
#set page(header: none, numbering: none, margin: (x: 24mm, y: 26mm))
#align(center)[
  #v(28mm)
  #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 32pt, weight: "bold", fill: accent)[纠缠的大脑]
  #v(5mm)
  #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 14pt, fill: luma(50))[知觉、认知与情绪如何交织]
  #v(7mm)
  #text(font: ("Times New Roman", "Noto Serif SC"), size: 12.5pt, fill: luma(55))[The Entangled Brain: How Perception, Cognition, and Emotion Are Woven Together]
  #v(28mm)
  #text(size: 12.5pt)[Luiz Pessoa　著]
  #v(6mm)
  #text(size: 12pt)[坟头草　译]
  #v(34mm)
  #text(size: 10pt, fill: luma(60))[MIT Press　Cambridge, Massachusetts　2022]
]

// ---------- 版权页 ----------
#pagebreak()
#set page(header: none, numbering: none, margin: (x: 23mm, y: 24mm))
#set par(first-line-indent: 0pt, leading: 0.8em)
#block(width: 100%, inset: (top: 12mm))[
  #text(size: 9.6pt, fill: luma(50))[
    原书：Luiz Pessoa, *The Entangled Brain: How Perception, Cognition, and Emotion Are Woven Together*. Cambridge, MA: The MIT Press, 2022.\
    © 2022 Massachusetts Institute of Technology.\
    本作品依知识共享署名—非商业性使用—禁止演绎 4.0 国际许可协议（CC BY-NC-ND 4.0）授权。\
    原书 ISBN：9780262544603（平装）／9780262372107（PDF）／9780262372114（EPUB）。\
    原书美国国会图书馆控制号：2021061878。\
    \
    中文翻译由坟头草完成，仅供学习交流；译文中的一切疏漏由译者负责。
  ]
]

// ---------- 献词 ----------
#pagebreak()
#align(center + horizon)[
  #text(font: ("Times New Roman", "Noto Serif SC"), size: 13pt, fill: luma(45))[献给阿梅莉与梅格]
]

// ---------- 目录 ----------
#pagebreak()
#set page(header: none, numbering: "i", margin: (inside: 2.15cm, outside: 1.85cm, top: 2.25cm, bottom: 2.0cm))
#counter(page).update(1)
#block(above: 0.3em, below: 1.3em)[
  #set par(first-line-indent: 0pt)
  #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 20pt, weight: "bold", fill: accent)[目录]
  #v(0.3em)
  #line(length: 100%, stroke: 1.1pt + accent)
]
#show outline.entry.where(level: 1): it => block(above: 1.0em, below: 0.42em, it)
#show outline.entry.where(level: 2): it => block(above: 0.18em, below: 0.18em, text(size: 9.8pt, it))
#outline(title: none, depth: 2, indent: 0em)

// ---------- 正文 ----------
#pagebreak(weak: true)
#set page(header: running-header, numbering: "1", margin: (inside: 2.15cm, outside: 1.85cm, top: 2.25cm, bottom: 2.0cm))
#counter(page).update(1)

#include "chapters/preface.typ"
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
#include "chapters/glossary.typ"
#include "chapters/notes.typ"
#include "chapters/refs.typ"
#include "chapters/index.typ"
