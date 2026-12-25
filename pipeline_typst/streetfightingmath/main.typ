#show "…": it => text(font: "Noto Serif SC", it)
#import "../coverkit.typ": cover-page-kit
// ============================================================
//  《街头数学》中文译本 —— 主文件
//  使用 Typst 0.15.1 与 CeTZ 0.5.3 排版
// ============================================================

#import "@preview/cetz:0.5.3": canvas, draw
#import "theme.typ": *
#show heading: set block(sticky: true)

// ---------- 版式与字体 ----------
#set document(
  title: "街头数学：有根据的猜测与伺机而动的解题艺术",
  author: "桑乔伊·马哈詹（Sanjoy Mahajan）",
)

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
  spacing: 1.05em,
  first-line-indent: (amount: 2em, all: true),
)

#set page(
  width: 170mm,
  height: 240mm,
  margin: (inside: 21mm, outside: 17mm, top: 20mm, bottom: 19mm),
  header: none,
  footer: none,
)

// ---------- 标题样式 ----------
#set heading(numbering: "1.1")

#show heading.where(level: 1): it => {
  block(above: 0pt, below: 14pt, {
    set text(font: ("Noto Sans SC", "Microsoft YaHei"), weight: "bold", fill: accent)
    text(size: 30pt, it.body)
  })
}

#show heading.where(level: 2): it => {
  block(above: 1.15em, below: 0.65em, {
    set text(font: ("Noto Sans SC", "Microsoft YaHei"), weight: "bold", fill: accent, size: 13.5pt)
    it
  })
}

#show heading.where(level: 3): it => {
  block(above: 0.95em, below: 0.5em, {
    set text(font: ("Noto Sans SC", "Microsoft YaHei"), weight: "bold", fill: rgb("#2b5f8a"), size: 11pt)
    it
  })
}

// ---------- 页眉：章名 + 页码 ----------
#let running-header() = context {
  let p = counter(page).get().first()
  if p > 2 {
    let hs = query(heading.where(level: 1).before(here()))
    let name = if hs.len() > 0 { hs.last().body } else { [街头数学] }
    set text(font: ("Times New Roman", "Noto Serif SC", "SimSun"), size: 8pt, fill: ink-soft)
    grid(
      columns: (1fr, auto),
      align(left, name),
      align(right, counter(page).display("1")),
    )
    v(-3pt)
    line(length: 100%, stroke: 0.4pt + rule-gray)
  }
}

#set page(header: running-header())

// ============================================================
#cover-page-kit((
  layout: "light", motif: "mesh", seed: 6,
  bg: rgb("#f3f1e9"), deep: rgb("#16213e"), panel: rgb("#1d2b4f"), ink: rgb("#17213a"), subink: rgb("#676b76"), accent: rgb("#9c6b22"), accent2: rgb("#e5c47f"), m1: rgb("#9fb3d9"), m2: rgb("#e5c47f"), m3: rgb("#1d2b4f"),
  w: 170mm,
  h: 240mm,
  size: 42pt,
  subsize: 15pt,
  series: "MIT PRESS · MATHEMATICS",
  title: ("街头数学",),
  zhsub: "有根据的猜测与伺机而动的解题艺术",
  orig: "Street-Fighting Mathematics: The Art of Educated Guessing and Opportunistic Problem Solving",
  tags: "数学思维 · 估算 · 量纲分析 · 解题",
  authors: "桑乔伊·马哈詹　著",
  authors_orig: "Sanjoy Mahajan · MIT Press, 2010",
  pub: "MIT Press　·　2010",
  foot: "中文全译本",
))

// ---------- 内封 ----------
#pagebreak()
#set page(header: none, margin: (inside: 21mm, outside: 17mm, top: 28mm, bottom: 20mm))
#align(center)[
  #v(26mm)
  #text(font: ("Times New Roman", "Noto Serif SC", "SimSun"), size: 28pt, weight: "bold", fill: accent)[街头数学]
  #v(5mm)
  #text(size: 12pt, fill: luma(55))[有根据的猜测与伺机而动的解题艺术]
  #v(6mm)
  #line(length: 36mm, stroke: 0.8pt + rule-gray)
  #v(10mm)
  #text(size: 14pt)[桑乔伊·马哈詹　著]
  #v(3mm)
  #text(size: 11pt, fill: luma(50))[Sanjoy Mahajan]
  #v(16mm)
  #text(size: 11pt)[卡弗·A. 米德　序　　Carver A. Mead]
  #v(4mm)
  #text(size: 11pt)[坟头草　译]
  #v(30mm)
  #text(size: 10pt, fill: luma(55))[根据 MIT Press 2010 年英文版译出]
  #v(2mm)
  #text(size: 9pt, fill: luma(65))[原书由作者以自由软件与自由字体排版]
]

// ---------- 版权页 ----------
#pagebreak()
#set page(header: none)
#v(60mm)
#block(inset: (left: 8mm, right: 8mm))[
  #set par(first-line-indent: 0pt, leading: 0.85em)
  #set text(size: 8.5pt, fill: luma(55))
  *街头数学：有根据的猜测与伺机而动的解题艺术*\
  桑乔伊·马哈詹（Sanjoy Mahajan）著；卡弗·A. 米德（Carver A. Mead）序；坟头草译。\
  #v(4mm)
  原书 *Street-Fighting Mathematics: The Art of Educated Guessing and Opportunistic Problem Solving*，\
  © 2010 Sanjoy Mahajan；Foreword © 2010 Carver A. Mead。\
  原书以 Creative Commons Attribution–Noncommercial–Share Alike 3.0 United States License 授权发布。\
  #v(4mm)
  本书中文译本仅供学习、研究与非商业交流使用；译文及 CeTZ 插图由译者重新制作。\
  书中公式采用 Typst 数学排版，全部插图均以 CeTZ 重绘。
]

// 重置正文版式
#pagebreak()
#set page(
  width: 170mm,
  height: 240mm,
  margin: (inside: 21mm, outside: 17mm, top: 20mm, bottom: 19mm),
  header: running-header(),
)

// ============================================================
//  目录与序言
// ============================================================
#block(above: 8mm, below: 10mm)[
  #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 26pt, weight: "bold", fill: accent)[目录]
]
#show outline.entry.where(level: 1): it => {
  v(7pt, weak: true)
  block(above: 7pt, below: 3pt, text(font: ("Noto Sans SC", "Microsoft YaHei"), weight: "bold", size: 11pt, it))
}
#set outline(indent: auto)
#outline(title: none, depth: 2)

#pagebreak()
#set page(header: none)
#include "chapters/00-frontmatter.typ"

// ============================================================
//  正文
// ============================================================
#set page(header: running-header())
#include "chapters/ch1-dimensions.typ"
#include "chapters/ch2-easy-cases.typ"
#include "chapters/ch3-lumping.typ"
#include "chapters/ch4-pictorial-proofs.typ"
#include "chapters/ch5-big-part.typ"
#include "chapters/ch6-analogy.typ"
#include "chapters/99-backmatter.typ"
