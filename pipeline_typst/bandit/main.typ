#show "…": it => text(font: "Noto Serif SC", it)
#import "_b1_cover.typ": b1-cover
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

#show heading.where(level: 2): it => block(above: 1.15em, below: 0.8em, {
  set text(font: ("Noto Sans SC", "Microsoft YaHei"), weight: "bold", fill: accent, size: 13.2pt)
  if it.numbering != none {
    text(fill: accent)[#counter(heading).display("1.1")] + h(0.6em) + it.body
  } else {
    it.body
  }
})

#show heading.where(level: 3): it => block(above: 0.95em, below: 0.8em, {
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
#b1-cover(
  layout: "dark",
  motif: "bars",
  page-width: 170mm,
  page-height: 240mm,
  scale-x: 80.95%,
  scale-y: 80.81%,
  bg: rgb("#1c2228"),
  bg2: rgb("#2c353e"),
  accent: rgb("#e88b3a"),
  paper: rgb("#f4f2ee"),
  ink: rgb("#171b1f"),
  light-ink: rgb("#cfd9e6"),
  serif: false,
  tag: "ONLINE LEARNING · 在线学习",
  title: "多臂赌博机算法",
  subtitle: "",
  orig: "Bandit Algorithms",
  authors: "Tor Lattimore　Csaba Szepesvári　著",
  translator: "坟头草　译",
  source: "原著：Cambridge University Press，2020",
  foot-right: "中文全译本 · 坟头草译",
  title-size: 44pt,
  sub-size: 18pt,
  auth-size: 10.8pt,
  en-size: 9pt,
  motif-x: 104mm,
  motif-y: 114mm,
  motif-scale: 0.98,
)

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
  #{ counter(heading).update(0) }
  #heading(level: 1, numbering: none)[参考文献]
  #set par(first-line-indent: 0pt)
  #include "chapters/bib.typ"
]

// ---------- 索引 ----------
#include "chapters/index.typ"
