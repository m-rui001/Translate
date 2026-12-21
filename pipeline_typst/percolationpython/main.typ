// ============================================================
//  《用 Python 学渗流理论》中文译本 —— 主文件
//  原作者：Anders Malthe-Sørenssen（Springer, 2024, CC BY 4.0）
//  中文翻译：坟头草
//  使用 Typst 0.15.1 与 CeTZ 0.5.3 排版
// ============================================================

#import "style.typ": *
#import "chapters/cetz_figs.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

#set document(
  title: "用 Python 学渗流理论",
  author: ("Anders Malthe-Sørenssen", "坟头草（译）"),
  keywords: ("渗流理论", "Percolation Theory", "统计物理", "无序介质", "Python", "分形"),
)

// ---------- 页面与全局版式 ----------
#set page(
  width: 170mm,
  height: 240mm,
  margin: (inside: 21mm, outside: 17mm, top: 20mm, bottom: 19mm),
  numbering: "1",
  header: none,
  footer: none,
)

#set heading(numbering: none)

#show link: set text(fill: accent)

// 全部正文样式由 style.typ 中的 book 包装统一提供
#show: book

// ============================================================
//  封面
// ============================================================
#page(numbering: none, header: none, margin: 0pt)[
  #block(width: 100%, height: 240mm, fill: rgb("#f4f1e8"), {
    // 右上角渗流簇装饰
    place(top + right, dx: -9mm, dy: 7mm, canvas(length: 0.5cm, {
      import draw: *
      let rows = (
        "..#....#..",
        ".##..#.#..",
        "..#.##.#..",
        "...#..#...",
        ".#.#.##.#.",
        ".#...#..#.",
        "..##....#.",
      )
      let cols = 10
      let r = rows.len()
      let col = accent.lighten(55%)
      let dark = accent.lighten(15%)
      set-style(stroke: (paint: accent.lighten(35%), thickness: 0.45pt))
      for j in range(r) {
        for i in range(cols) {
          if rows.at(j).at(i) == "#" {
            if i + 1 < cols and rows.at(j).at(i + 1) == "#" {
              line((i, j), (i + 1, j))
            }
            if j + 1 < r and rows.at(j + 1).at(i) == "#" {
              line((i, j), (i, j + 1))
            }
            circle((i, j), radius: 0.14, fill: dark, stroke: none)
          } else {
            circle((i, j), radius: 0.045, fill: luma(185), stroke: none)
          }
        }
      }
    }))
    pad(left: 20mm, top: 42mm, right: 18mm)[
      #text(size: 9pt, fill: luma(95), tracking: 0.18em)[LECTURE NOTES IN PHYSICS · 第 1029 卷]
      #v(0.45cm)
      #text(size: 30pt, weight: "bold", fill: accent)[用 Python 学渗流理论]
      #v(0.3cm)
      #text(size: 13.5pt, fill: luma(70))[Percolation Theory Using Python]
      #v(0.85cm)
      #line(length: 34%, stroke: 0.8pt + accent.lighten(35%))
      #v(0.6cm)
      #text(size: 12pt, fill: luma(55))[Anders Malthe-Sørenssen　著]
      #v(0.35cm)
      #text(size: 10pt, fill: luma(95))[奥斯陆大学 物理系 · 科学教育计算中心]
      #v(0.25cm)
      #text(size: 9.5pt, fill: luma(110))[Springer, 2024（开放获取，CC BY 4.0）]
      #v(5.4cm)
      #text(size: 13.5pt)[坟头草　译]
      #v(0.25cm)
      #text(size: 8.6pt, fill: luma(120))[面向统计物理与计算物理的无序介质渗流理论导论]
    ]
  })
]

// ============================================================
//  前言（罗马数字页码）
// ============================================================
#set page(numbering: "i", header: none)
#counter(page).update(1)
#page[
  #include "chapters/front.typ"
]

// ============================================================
//  目录
// ============================================================
#page(numbering: "i", header: none)[
  #show outline.entry.where(level: 1): set text(weight: "bold", fill: accent)
  #set text(size: 10pt)
  #outline(title: [目　录], depth: 2)
]

// ============================================================
//  正文（阿拉伯数字页码，从 1 开始）
// ============================================================
#set page(numbering: "1", header: running-header())
#counter(page).update(1)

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

// ============================================================
//  参考文献
// ============================================================
#pagebreak(weak: true)
#heading(level: 1, outlined: true, bookmarked: true)[参考文献]
#set par(first-line-indent: 0pt)
#include "chapters/refs.typ"

// ---------- 版权与许可 ----------
#v(1.2em)
#block(width: 100%, inset: (left: 10pt, right: 8pt, y: 7pt), stroke: (left: 1.2pt + rgb("#9fb4c9")), fill: rgb("#f6f7f9"), {
  set par(first-line-indent: 0pt, leading: 0.76em, spacing: 0.45em)
  set text(size: 8.7pt, fill: luma(55))
  [*版权与许可*　原书 © The Editor(s) and The Author(s) 2024，以 CC BY 4.0 国际许可协议开放获取出版。本中文译本依据同一许可协议发布；译文与排版由译者完成，如有疏漏欢迎指正。原书 DOI: 10.1007/978-3-031-59900-2。]
})
