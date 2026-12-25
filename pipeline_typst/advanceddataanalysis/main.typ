#show "…": it => text(font: "Noto Serif SC", it)
#import "_b1_cover.typ": b1-cover
// 《高级数据分析：初等视角》
// 原作者：Cosma Rohilla Shalizi（Advanced Data Analysis from an Elementary Point of View）
// 中文翻译：坟头草
#import "style.typ": *

#set document(
  title: "高级数据分析：初等视角",
  author: ("Cosma Rohilla Shalizi", "坟头草（译）"),
)

// ---------- 封面 ----------
#b1-cover(
  layout: "dark",
  motif: "dots",
  bg: rgb("#161b44"),
  bg2: rgb("#262e66"),
  accent: rgb("#5fd0d8"),
  paper: rgb("#f2f1f7"),
  ink: rgb("#14152b"),
  light-ink: rgb("#cfd9e6"),
  serif: false,
  tag: "DATA SCIENCE · 统计学习",
  title: "高级数据分析",
  subtitle: "初等视角",
  orig: "Advanced Data Analysis from an Elementary Point of View",
  edition-label: "2025–2026 草稿",
  authors: "Cosma Rohilla Shalizi　著",
  translator: "坟头草　译",
  source: "原著：作者自出版，2025",
  foot-right: "中文全译本 · 坟头草译",
  title-size: 44pt,
  sub-size: 24pt,
  auth-size: 12.5pt,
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
      献给我的父母 \
      并纪念我的祖父母
    ]
  ]
]

// ---------- 目录 ----------
#page(numbering: "i")[
  #show heading: set text(size: 18pt, weight: "bold")
  #outline(title: [目录], depth: 2, indent: auto)
]
#set page(numbering: "1")

// ---------- 引言 ----------
#show: book

// ---------- 引言 ----------
#include "intro.typ"

// ---------- 第一部分 ----------
#partpage("PART I", "回归及其推广")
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

// ---------- 第二部分 ----------
#partpage("PART II", "分布与潜在结构")
#include "ch14.typ"
#include "ch15.typ"
#include "ch16.typ"
#include "ch17.typ"
#include "ch18.typ"

// ---------- 第三部分 ----------
#partpage("PART III", "因果推断")
#include "ch19.typ"
#include "ch20.typ"
#include "ch21.typ"
#include "ch22.typ"

// ---------- 第四部分 ----------
#partpage("PART IV", "相依数据")
#include "ch23.typ"
#include "ch24.typ"

// ---------- 在线附录 ----------
#partpage("ONLINE APPENDICES", "在线附录")
#include "appA.typ"
#include "appB.typ"
#include "appC.typ"
#include "appD.typ"
#include "appE.typ"
#include "appF.typ"
#include "appG.typ"
#include "appH.typ"
#include "appI.typ"
#include "appJ.typ"

// ---------- 数据分析作业 ----------
#include "assignments.typ"

// ---------- 参考文献与索引 ----------
#include "bibliography.typ"
#include "index.typ"
