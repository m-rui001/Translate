#show "…": it => text(font: "Noto Serif SC", it)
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
#import "cover_b2.typ": b2cover-page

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
  // 章首页也属于该章：优先取当前页开始的一级标题，否则取之前最近的一章。
  let pg = here().page()
  let all = query(heading.where(level: 1))
  let on-page = all.filter(h => h.location().page() == pg)
  let before = query(heading.where(level: 1).before(here()))
  let hs = if on-page.len() > 0 { on-page } else { before }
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
#b2cover-page()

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
