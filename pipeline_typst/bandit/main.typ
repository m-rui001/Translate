// ============================================================
//  《多臂赌博机算法》（Bandit Algorithms）中文译本 —— 主文件
//  原作者：Tor Lattimore & Csaba Szepesvári
//  中文翻译：坟头草
//  使用 Typst 0.15.1 与 CeTZ 0.5.3 排版
// ============================================================

#import "style.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

#set document(
  title: "多臂赌博机算法",
  author: ("Tor Lattimore", "Csaba Szepesvári", "坟头草（译）"),
  keywords: ("多臂赌博机", "Bandit Algorithms", "强化学习", "在线学习", "概率论"),
)

// ---------- 版式与字体 ----------
#set text(
  font: ("Times New Roman", "Noto Serif SC", "New Computer Modern"),
  size: 10pt,
  lang: "zh",
  region: "cn",
  hyphenate: false,
)

#set par(
  justify: true,
  leading: 0.85em,
  spacing: 1.02em,
  first-line-indent: (amount: 2em, all: true),
)

#set page(
  width: 170mm,
  height: 240mm,
  margin: (inside: 21mm, outside: 17mm, top: 20mm, bottom: 19mm),
  numbering: "1",
  header: none,
  footer: none,
)

// ---------- 标题样式 ----------
#set heading(numbering: "1.1")

#show heading.where(level: 1): it => {
  block(above: 1.2em, below: 1.3em, {
    if it.numbering != none {
      align(center, text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 10pt, fill: luma(110), tracking: 0.22em)[第 #counter(heading).display("1") 章])
      v(0.35em)
    }
    align(center, text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 21pt, weight: "bold", fill: accent, it.body))
  })
}

#show heading.where(level: 2): it => block(above: 1.15em, below: 0.62em, {
  set text(font: ("Noto Sans SC", "Microsoft YaHei"), weight: "bold", fill: accent, size: 13.2pt)
  if it.numbering != none {
    text(fill: accent)[#counter(heading).display("1.1")] + h(0.6em) + it.body
  } else {
    it.body
  }
})

#show heading.where(level: 3): it => block(above: 0.95em, below: 0.48em, {
  set text(font: ("Noto Sans SC", "Microsoft YaHei"), weight: "bold", fill: rgb("#2b5f8a"), size: 11pt)
  if it.numbering != none {
    text(fill: rgb("#2b5f8a"))[#counter(heading).display("1.1.1")] + h(0.55em) + it.body
  } else {
    it.body
  }
})

#show link: set text(fill: accent)

// ---------- 页眉：章名 + 页码 ----------
#let running-header() = context {
  let p = counter(page).get().first()
  if p > 1 {
    let hs = query(heading.where(level: 1).before(here()))
    let name = if hs.len() > 0 { hs.last().body } else { [多臂赌博机算法] }
    set text(font: ("Times New Roman", "Noto Serif SC", "SimSun"), size: 8pt, fill: ink-soft)
    grid(
      columns: (1fr, auto),
      align(left, text(size: 8pt, name)),
      align(right, text(size: 8pt, counter(page).display("1"))),
    )
    v(-3pt)
    line(length: 100%, stroke: 0.4pt + rule-gray)
  }
}

#set page(header: running-header())

// ============================================================
//  封面
// ============================================================
#page(numbering: none, header: none, margin: 0pt)[
  #block(width: 100%, height: 240mm, fill: rgb("#f4f1e8"), {
    // 封面装饰：由 CeTZ 绘制的置信区间与臂的示意图
    place(top + right, dx: -8mm, dy: 8mm, canvas({
      import draw: *
      set-style(stroke: (paint: rgb("#1f4e79").lighten(35%), thickness: 0.55pt))
      // 五条误差棒，示意不同臂的置信区间
      for i in range(0, 5) {
        let x = i * 0.9
        let y = 0.6 + 0.22 * i + 0.3 * calc.sin(i * 1.7)
        line((x - 0.22, y), (x + 0.22, y))
        line((x - 0.22, y - 0.09), (x - 0.22, y + 0.09))
        line((x + 0.22, y - 0.09), (x + 0.22, y + 0.09))
        circle((x, y), radius: 0.055, fill: rgb("#1f4e79").lighten(20%), stroke: none)
      }
      set-style(stroke: (paint: rgb("#1f4e79").lighten(65%), thickness: 0.45pt))
      line((0, 0.1), (4.2, 0.1))
      line((0, 0.1), (0, 2.4))
    }))
    pad(left: 20mm, top: 44mm, right: 18mm)[
      #text(size: 9.5pt, fill: luma(90), tracking: 0.22em)[BANDIT ALGORITHMS]
      #v(0.5cm)
      #text(size: 30pt, weight: "bold", fill: accent)[多臂赌博机算法]
      #v(0.25cm)
      #text(size: 11.5pt, fill: luma(70))[Tor Lattimore　&　Csaba Szepesvári　著]
      #v(0.35cm)
      #text(size: 10pt, fill: luma(100))[Cambridge University Press, 2020]
      #v(4.6cm)
      #text(size: 13pt)[坟头草　译]
      #v(0.2cm)
      #text(size: 8.5pt, fill: luma(120))[网络自由版（含勘误）中文全译本]
    ]
  })
]

// ============================================================
//  前言与记号
// ============================================================
#set page(numbering: "i")
#page(numbering: "i")[
  #set heading(outlined: true)
  #include "chapters/00-preface.typ"
]

#page(numbering: "i")[
  #include "chapters/01-notation.typ"
]

// ============================================================
//  目录
// ============================================================
#set page(numbering: "1")
#page(numbering: none, header: none)[
  #show outline.entry.where(level: 1): set text(weight: "bold")
  #outline(title: [目　录], depth: 2)
]

// ============================================================
//  正文
// ============================================================
#counter(page).update(0)

#include "chapters/part1.typ"
#include "chapters/ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"

#include "chapters/part2.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"
#include "chapters/ch08.typ"
#include "chapters/ch09.typ"
#include "chapters/ch10.typ"

#include "chapters/part3.typ"
#include "chapters/ch11.typ"
#include "chapters/ch12.typ"

#include "chapters/part4.typ"
#include "chapters/ch13.typ"
#include "chapters/ch14.typ"
#include "chapters/ch15.typ"
#include "chapters/ch16.typ"
#include "chapters/ch17.typ"

#include "chapters/part5.typ"
#include "chapters/ch18.typ"
#include "chapters/ch19.typ"
#include "chapters/ch20.typ"
#include "chapters/ch21.typ"
#include "chapters/ch22.typ"
#include "chapters/ch23.typ"
#include "chapters/ch24.typ"
#include "chapters/ch25.typ"

#include "chapters/part6.typ"
#include "chapters/ch26.typ"
#include "chapters/ch27.typ"
#include "chapters/ch28.typ"
#include "chapters/ch29.typ"

#include "chapters/part7.typ"
#include "chapters/ch30.typ"
#include "chapters/ch31.typ"
#include "chapters/ch32.typ"
#include "chapters/ch33.typ"
#include "chapters/ch34.typ"
#include "chapters/ch35.typ"
#include "chapters/ch36.typ"

#include "chapters/part8.typ"
#include "chapters/ch37.typ"
#include "chapters/ch38.typ"

// ---------- 参考文献 ----------
#page(numbering: "1")[
  counter(heading).update(0)
  #heading(level: 1, numbering: none)[参考文献]
  #set par(first-line-indent: 0pt)
  #include "chapters/bib.typ"
]

// ---------- 索引 ----------
#include "chapters/index.typ"
