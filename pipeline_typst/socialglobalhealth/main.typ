#show "…": it => text(font: "Noto Serif SC", it)
#import "../coverkit.typ": cover-page-kit
#import "template.typ": *
#show: book

#cover-page-kit((
  layout: "split", motif: "contours", seed: 2,
  bg: rgb("#f5efe2"), deep: rgb("#132e2b"), ink: rgb("#fbf5e8"), subink: rgb("#6f6a5e"), accent: rgb("#d9a45a"), accent2: rgb("#e6c78f"), accent_ink: rgb("#a06a25"), bodyink: rgb("#142a28"), m1: rgb("#1b4a44"), m2: rgb("#b06a2c"), m3: rgb("#f5efe2"),
  size: 40pt,
  series: "ROUTLEDGE · PUBLIC HEALTH",
  title: ("全球公共卫生的", "社会科学视角"),
  orig: "Social Science Perspectives on Global Public Health",
  tags: "全球健康 · 公共卫生 · 社会科学 · 卫生政策",
  authors: "文森特·拉普拉卡　朱莉娅·摩根　编",
  authors_orig: "Vincent La Placa · Julia Morgan · Routledge · 2023",
  pub: "Routledge　·　2023",
  foot: "中文全译本",
))
#title-page()
#copyright-page()
#dedication-page()

#set page(numbering: "i")
#counter(page).update(1)
#toc-page()

#pagebreak()
#include "chapters/00_front.typ"

#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)

// 导论
#include "chapters/ch01.typ"

// 第一编：理论基础与挑战
#partpage([第一编　理论基础与挑战], en: "Part I: Key Theoretical Principles and Challenges", sub: [第 2—7 章　奠定全球公共卫生的社会科学理论视角])

#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"

// 第二编：理论实践
#partpage([第二编　理论实践], en: "Part II: Putting Theory into Practice", sub: [第 8—23 章　当代全球健康议题与社会科学实践])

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
