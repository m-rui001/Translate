#show "…": it => text(font: "Noto Serif SC", it)
#import "../coverkit.typ": cover-page-kit
#import "template.typ": *

#show: book

// ===== 封面 =====
#set page(numbering: none, margin: (x: 2.2cm, y: 2.2cm))
#cover-page-kit((
  layout: "dark", motif: "prism", seed: 8,
  bg: rgb("#1a1d21"), deep: rgb("#1a1d21"), panel: rgb("#24282d"), ink: rgb("#f5f1ea"), subink: rgb("#a9b3bf"), accent: rgb("#e88b3a"), accent2: rgb("#9fb3c8"), m1: rgb("#c9d3de"), m2: rgb("#e88b3a"), m3: rgb("#24282d"),
  size: 42pt,
  subsize: 15pt,
  series: "APRESS · OPEN ACCESS",
  title: ("光线追踪精粹 II",),
  zhsub: "基于 DXR、Vulkan 与 OptiX 的下一代实时渲染",
  orig: "Ray Tracing Gems II: Next Generation Real-Time Rendering with DXR, Vulkan, and OptiX",
  tags: "计算机图形学 · 实时光线追踪 · GPU 渲染",
  authors: "亚当·马尔斯　彼得·雪莉　英戈·瓦尔德　编",
  authors_orig: "Adam Marrs · Peter Shirley · Ingo Wald · Apress / Springer Nature · 2021",
  pub: "Apress　·　2021",
  foot: "开放获取 · CC BY 4.0",
))
#pagebreak()
#set page(margin: (x: 2.1cm, top: 2.2cm, bottom: 2.1cm))

// ===== 前置部分（罗马数字页码）=====
#set page(numbering: "i")
#counter(page).update(1)
#include "chapters/front.typ"

// ===== 目录 =====
#pagebreak()
#set par(first-line-indent: 0pt)
#show outline.entry: set par(first-line-indent: 0pt, justify: false, leading: 0.62em, spacing: 0.35em)
#outline(title: [目　录], depth: 2, indent: 1.6em)
#set par(justify: true, leading: 0.85em, spacing: 0.8em, first-line-indent: (amount: 2em, all: true))

// ===== 正文 =====
#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/part1.typ"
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
#include "chapters/ch13.typ"
#include "chapters/ch14.typ"
#include "chapters/ch15.typ"
#include "chapters/ch16.typ"
#include "chapters/ch17.typ"
#include "chapters/ch18.typ"
#include "chapters/ch19.typ"
#include "chapters/ch20.typ"
#include "chapters/ch21.typ"
#include "chapters/ch22.typ"
#include "chapters/ch23.typ"
#include "chapters/ch24.typ"
#include "chapters/ch25.typ"
#include "chapters/ch26.typ"
#include "chapters/ch27.typ"
#include "chapters/ch28.typ"
#include "chapters/ch29.typ"
#include "chapters/ch30.typ"
#include "chapters/ch31.typ"
#include "chapters/ch32.typ"
#include "chapters/ch33.typ"
#include "chapters/ch34.typ"
#include "chapters/ch35.typ"
#include "chapters/ch36.typ"
#include "chapters/ch37.typ"
#include "chapters/ch38.typ"
#include "chapters/ch39.typ"
#include "chapters/ch40.typ"
#include "chapters/ch41.typ"
#include "chapters/ch42.typ"
#include "chapters/ch43.typ"
#include "chapters/ch44.typ"
#include "chapters/ch45.typ"
#include "chapters/ch46.typ"
#include "chapters/ch47.typ"
#include "chapters/ch48.typ"
#include "chapters/ch49.typ"
#include "chapters/ch50.typ"
