#show "…": it => text(font: "Noto Serif SC", it)
#import "_b1_cover.typ": b1-cover
// 大规模凸优化：基于单调算子的算法与分析
// 原作者：Ernest K. Ryu & Wotao Yin（Large-Scale Convex Optimization: Algorithms and Analyses via Monotone Operators, 2023）
// 中文翻译：坟头草
#import "style.typ": *

#set document(
  title: "大规模凸优化：基于单调算子的算法与分析",
  author: ("Ernest K. Ryu", "Wotao Yin", "坟头草（译）"),
)
#set page(
  paper: "a4",
  margin: (x: 2.15cm, top: 2.35cm, bottom: 2.2cm),
  numbering: "1",
  header: context {
    if counter(page).get().first() > 1 {
      set text(size: 8pt, fill: luma(130))
      align(center)[大规模凸优化：基于单调算子的算法与分析]
    }
  },
)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.5pt, lang: "zh", region: "cn")
// 本书行内公式极密，使用左对齐避免整行被长公式拉伸产生大空隙。
#set par(justify: false, leading: 0.82em, first-line-indent: (amount: 2em, all: true))
#set heading(numbering: "1.1")
#set math.equation(numbering: n => context { "(" + str(counter(heading).get().first()) + "." + str(n) + ")" })

// 章标题样式
#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  block(above: 1.5em, below: 1.6em, {
    align(center, text(size: 10.5pt, fill: luma(110), tracking: 0.25em)[第 #counter(heading).display() 章])
    v(0.35em)
    align(center, text(size: 19pt, weight: "bold", it.body))
  })
}
#show heading.where(level: 2): it => block(above: 1.15em, below: 0.8em, text(size: 13.5pt, weight: "bold")[#counter(heading).display()　#it.body])
#show heading.where(level: 3): it => block(above: 0.95em, below: 0.8em, text(size: 11.5pt, weight: "bold")[#counter(heading).display()　#it.body])

// 不带编号的一级标题（前言、附录、参考文献等）
#show heading.where(level: 1, outlined: true, numbering: none): it => block(
  above: 1.5em, below: 1.4em,
  align(center, text(size: 18pt, weight: "bold", it.body)),
)

#show link: set text(fill: rgb("#1f4e79"))

// 过宽的块级公式自动按可用宽度等比缩放，避免溢出页面
#show math.equation.where(block: true): it => layout(size => {
  let w = measure(box(it)).width
  if w > size.width {
    scale(x: size.width / w * 100%, reflow: true, it)
  } else {
    it
  }
})


// 行内公式整体不拆行：避免关系符（≠、⇒、∈ 等）留在行尾、后半段掉到下一行。
#show math.equation.where(block: false): it => box(it)

// 公式中的中文说明

// ---------- 封面 ----------
#b1-cover(
  layout: "dark",
  motif: "curve",
  bg: rgb("#12294a"),
  bg2: rgb("#1d3d6b"),
  accent: rgb("#e3a857"),
  paper: rgb("#f4f0e7"),
  ink: rgb("#16202e"),
  light-ink: rgb("#cfd9e6"),
  serif: false,
  tag: "OPTIMIZATION · 最优化",
  title: "大规模凸优化",
  subtitle: "基于单调算子的算法与分析",
  orig: "Large-Scale Convex Optimization: Algorithms and Analyses via Monotone Operators",
  authors: "Ernest K. Ryu　Wotao Yin　著",
  translator: "坟头草　译",
  source: "原著：Cambridge University Press，2023",
  foot-right: "中文全译本 · 坟头草译",
  title-size: 44pt,
  sub-size: 24pt,
  auth-size: 10.8pt,
  en-size: 9pt,
  motif-x: 104mm,
  motif-y: 114mm,
  motif-scale: 0.98,
)

// ---------- 献词 ----------
#page(numbering: none)[
  #v(7cm)
  #align(center)[
    #text(size: 12pt, style: "italic")[
      谨以此书献给我们的妻子 \
      Bora 与 Rui
    ]
  ]
]

// ---------- 前言 ----------
#page(numbering: none)[
  #counter(heading).update(0)
  #heading(level: 1, numbering: none)[前言]
  #include "preface.typ"
]

// ---------- 目录 ----------
#page(numbering: "i")[
  #counter(heading).update(0)
  #show heading.where(level: 1): it => block(above: 0pt, below: 1.4em, width: 100%)[
    #align(center)[#text(size: 20pt, weight: "bold")[#it.body]]
  ]
  #outline(title: [目录], depth: 2, indent: 1.2em)
]
#set page(numbering: "1")
#counter(heading).update(0)

// ---------- 第一部分 ----------
#page(numbering: none)[
  #v(6cm)
  #align(center)[
    #text(size: 13pt, fill: luma(110), tracking: 0.3em)[PART I]
    #v(0.6cm)
    #text(size: 24pt, weight: "bold")[单调算子方法]
  ]
]

#include "ch01.typ"
#include "ch02.typ"
#include "ch03.typ"
#include "ch04.typ"
#include "ch05.typ"
#include "ch06.typ"

// ---------- 第二部分 ----------
#page(numbering: none)[
  #v(6cm)
  #align(center)[
    #text(size: 13pt, fill: luma(110), tracking: 0.3em)[PART II]
    #v(0.6cm)
    #text(size: 24pt, weight: "bold")[附加专题]
  ]
]

#include "ch07.typ"
#include "ch08.typ"
#include "ch09.typ"
#include "ch10.typ"
#include "ch11.typ"
#include "ch12.typ"
#include "ch13.typ"

// ---------- 附录 ----------
#include "appA.typ"

// ---------- 参考文献 ----------
#page(numbering: "1")[
  #counter(heading).update(0)
  #heading(level: 1, numbering: none)[参考文献]
  #set par(first-line-indent: 0em)
  #include "refs.typ"
]
