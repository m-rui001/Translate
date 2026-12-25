#show "…": it => text(font: "Noto Serif SC", it)
#import "../coverkit.typ": cover-page-kit
// 证明、论证与零知识 —— 中文 Typst 书稿主文件
// Justin Thaler, Proofs, Arguments, and Zero-Knowledge (2023 draft)
// 译：坟头草译
#import "template.typ": *

#set document(title: "证明、论证与零知识", author: "Justin Thaler")

#show: book

#cover-page-kit((
  layout: "dark", motif: "tree", seed: 9,
  bg: rgb("#141a3a"), deep: rgb("#141a3a"), panel: rgb("#1e2750"), ink: rgb("#f4f2fb"), subink: rgb("#b3b8d8"), accent: rgb("#e2aa52"), accent2: rgb("#8f9be8"), m1: rgb("#8f9be8"), m2: rgb("#e2aa52"), m3: rgb("#1e2750"),
  size: 40pt,
  series: "PROOFS, ARGUMENTS, AND ZERO-KNOWLEDGE",
  title: ("证明、论证与零知识",),
  orig: "Proofs, Arguments, and Zero-Knowledge",
  tags: "密码学 · 零知识证明 · 交互式证明 · 简洁论证",
  authors: "Justin Thaler　著",
  authors_orig: "Georgetown University · 2023 Draft",
  pub: "2023",
  foot: "中文全译本",
))

// ── 扉页 ──────────────────────────────────────────────────────────────
#page(numbering: none, header: none, margin: (x: 2.8cm, y: 2.8cm))[
  #set align(center)
  #set par(first-line-indent: 0em)
  #v(2.6cm)
  #text(size: 32pt, weight: "bold", font: "Noto Sans SC")[证明、论证与零知识]
  #v(1.1em)
  #text(size: 14pt, font: "Libertinus Serif", fill: rgb("#333333"))[Proofs, Arguments, and Zero-Knowledge]
  #v(1.4cm)
  #line(length: 42%, stroke: 0.7pt + rgb("#888888"))
  #v(1.4cm)
  #text(size: 16pt)[Justin Thaler 著]
  #v(0.35em)
  #text(size: 11pt, fill: rgb("#555555"))[Georgetown University]
  #v(2.6cm)
  #text(size: 14pt)[坟头草译]
  #v(0.6em)
  #text(size: 10pt, fill: rgb("#555555"))[据 2023 年 7 月 18 日草稿译出]
  #v(0.3em)
  #text(size: 10pt, fill: rgb("#555555"))[329 页 · 19 章]
]

// ── 目录 ──────────────────────────────────────────────────────────────
#page(header: none)[
  #set par(first-line-indent: 0em)
  #v(0.6cm)
  #align(center)[#text(size: 20pt, weight: "bold", font: "Noto Sans SC")[目录]]
  #v(0.8cm)
  #outline(title: none, depth: 2, indent: 1.5em)
]

// ── 摘要、前言 ────────────────────────────────────────────────────────
#include "frontmatter.typ"

// ── 正文各章 ──────────────────────────────────────────────────────────
#include "ch01.typ"
#include "ch02.typ"
#include "ch03.typ"
#include "ch04.typ"
#include "ch05.typ"
#include "ch06.typ"
#include "ch07.typ"
#include "ch08.typ"
#include "ch09.typ"
#include "ch10.typ"
#include "ch11.typ"
#include "ch12.typ"
#include "ch13.typ"
#include "ch14.typ"
#include "ch15.typ"
#include "ch16.typ"
#include "ch17.typ"
#include "ch18.typ"
#include "ch19.typ"

// ── 参考文献 ──────────────────────────────────────────────────────────
#include "bibliography.typ"
