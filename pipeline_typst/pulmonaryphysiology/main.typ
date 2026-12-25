#show "…": it => text(font: "Noto Serif SC", it)
#import "../coverkit.typ": cover-page-kit
#import "template.typ": *
#import "figures.typ": *
#import "refs.typ": *

#show: book

// 封面与扉页不编页码
#set page(numbering: none, footer: none)
#cover-page-kit((
  layout: "light", motif: "waves", seed: 4,
  bg: rgb("#f3efe6"), deep: rgb("#0e3b3e"), panel: rgb("#125457"), ink: rgb("#14343a"), subink: rgb("#64706c"), accent: rgb("#1f7a74"), accent2: rgb("#e8c78f"), m1: rgb("#d9c58f"), m2: rgb("#f0b06a"), m3: rgb("#125457"),
  size: 40pt,
  series: "VIRGINIA TECH PUBLISHING",
  title: ("临床前学生的", "呼吸生理学"),
  orig: "Pulmonary Physiology for Pre-clinical Students",
  tags: "呼吸生理学 · 肺功能 · 临床前教育",
  authors: "Andrew Binks　著",
  authors_orig: "Virginia Tech Publishing · 2022",
  pub: "Virginia Tech Publishing　·　2022",
  foot: "开放获取 · 中文全译本",
))
#title-page()

// 目录：罗马数字页码
#set page(numbering: "i", footer: context [
  #set text(size: 9pt, fill: luma(120))
  #align(center)[#counter(page).display()]
])
#counter(page).update(1)
#align(center)[
  #set par(first-line-indent: 0pt)
  #text(font: ("Noto Sans SC", "Times New Roman"), size: 20pt, weight: "bold", fill: accent)[目　录]
]
#v(0.55em)
#outline(title: none, depth: 2, indent: auto)

// 正文：阿拉伯数字页码从 1 开始
#pagebreak()
#set page(numbering: "1", footer: context [
  #set text(size: 9pt, fill: luma(120))
  #align(center)[#counter(page).display()]
])
#counter(page).update(1)

#include "chapters/ch00.typ"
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
