// ============================================================
//  《使用 R 的机器学习与深度学习超参数调优：实用指南》中文译本
//  Hyperparameter Tuning for Machine and Deep Learning with R:
//  A Practical Guide（Springer, 2023）
//  编者：Eva Bartz, Thomas Bartz-Beielstein, Martin Zaefferer, Olaf Mersmann
//  中文翻译：坟头草
//  Typst 0.15.1 + CeTZ 0.5.3
// ============================================================

#import "style.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

#set document(
  title: "使用 R 的机器学习与深度学习超参数调优：实用指南",
  author: ("Eva Bartz", "Thomas Bartz-Beielstein", "Martin Zaefferer", "Olaf Mersmann", "坟头草（译）"),
  keywords: ("超参数调优", "机器学习", "深度学习", "R", "SPOT", "Hyperparameter Tuning"),
)

#show: book

#set page(
  width: 180mm,
  height: 250mm,
  margin: (inside: 21mm, outside: 17mm, top: 20mm, bottom: 19mm),
  footer: context {
    let p = counter(page).get().first()
    if p > 0 {
      align(center, text(size: 8.6pt, fill: luma(95))[#p])
    }
  },
)

// ---------- 页眉：章名 ----------
#let running-header() = context {
  let hs = query(heading.where(level: 1).before(here()))
  if hs.len() > 0 {
    let name = hs.last().body
    set text(size: 8pt, fill: luma(105))
    grid(
      columns: (1fr, auto),
      align(left, name),
      align(right, text(size: 8pt)[#counter(page).display("1")]),
    )
    v(-3pt)
    line(length: 100%, stroke: 0.4pt + luma(180))
  }
}
#set page(header: running-header(), footer: none)

// ============================================================
//  封面
// ============================================================
#page(numbering: none, header: none, margin: 0pt)[
  #block(width: 100%, height: 250mm, fill: rgb("#f5f2ea"), {
    // 装饰：由 CeTZ 绘制的损失曲面与候选点示意
    place(top + right, dx: -14mm, dy: 12mm, canvas({
      import draw: *
      set-style(stroke: (paint: rgb("#1f4e79").lighten(55%), thickness: 0.55pt))
      // 若干等高线椭圆
      for i in range(1, 6) {
        draw.circle((1.5, 0.85), radius: 0.28 + i * 0.2)
      }
      // 候选超参数点
      let pts = ((0.8, 1.0), (1.2, 0.3), (1.9, 0.75), (2.2, 1.15), (1.5, 0.55), (2.6, 0.4), (1.0, 1.35), (1.75, 1.2))
      for p in pts {
        circle(p, radius: 0.06, fill: rgb("#1f4e79").lighten(15%), stroke: none)
      }
      // 当前最优点与搜索方向
      circle((1.5, 0.55), radius: 0.1, fill: rgb("#c98a1b"), stroke: none)
      line((1.5, 0.55), (2.2, 1.15), stroke: (paint: rgb("#c98a1b"), thickness: 0.7pt, dash: "dashed"))
    }))
    pad(left: 20mm, top: 42mm, right: 18mm)[
      #text(size: 9pt, fill: luma(90), tracking: 0.18em)[SPRINGER · 2023]
      #v(0.45cm)
      #text(font: ("Noto Sans SC", "Times New Roman"), size: 26pt, weight: "bold", fill: accent)[使用 R 的机器学习与]
      #v(0.1cm)
      #text(font: ("Noto Sans SC", "Times New Roman"), size: 26pt, weight: "bold", fill: accent)[深度学习超参数调优]
      #v(0.35cm)
      #text(font: ("Noto Sans SC", "Times New Roman"), size: 15pt, fill: luma(55))[：实用指南]
      #v(0.9cm)
      #line(length: 42%, stroke: 0.7pt + luma(150))
      #v(0.7cm)
      #text(size: 11pt, fill: luma(50))[
        Eva Bartz　Thomas Bartz-Beielstein\
        Martin Zaefferer　Olaf Mersmann　编
      ]
      #v(0.5cm)
      #text(size: 12pt, weight: "bold", fill: accent)[坟头草　译]
      #v(1.6cm)
      #text(size: 8.6pt, fill: luma(95))[
        Hyperparameter Tuning for Machine and Deep Learning with R: A Practical Guide\
        开放获取出版 · 知识共享署名 4.0 国际许可协议（CC BY 4.0）
      ]
    ]
  })
]

// ============================================================
//  目录（罗马数字页码）
// ============================================================
#set page(numbering: "i", header: none, footer: context align(center, text(size: 8.6pt, fill: luma(95))[#counter(page).display("i")]))
#counter(page).update(1)
#outline(title: [目　录], depth: 2, indent: 1em)
#pagebreak(weak: true)

// ============================================================
//  前置部分
// ============================================================
#include "chapters/00-front.typ"

// ============================================================
//  正文（阿拉伯数字页码，从 1 重新开始）
// ============================================================
#pagebreak(weak: true)
#set page(numbering: "1")
#counter(page).update(1)
#set page(header: running-header(), footer: none)

#include "chapters/ch01.typ"
#partpage("I", "理论", subtitle: "超参数调优的方法、模型、算法与结果分析")
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#partpage("II", "应用", subtitle: "从理论走向实践：案例研究与全球研究")
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"
#include "chapters/ch08.typ"
#include "chapters/ch09.typ"
#include "chapters/ch10.typ"
#include "chapters/ch11.typ"
#include "chapters/ch12.typ"
#include "chapters/ch13-appendix.typ"
#include "chapters/ch14-references.typ"
#include "chapters/ch15-index.typ"
