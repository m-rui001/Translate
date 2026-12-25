#show "…": it => text(font: "Noto Serif SC", it)
#import "../coverkit.typ": cover-page-kit
#import "template.typ": *
#import "@preview/cetz:0.3.4": canvas, draw, coordinate

#show: book

// 封面与扉页不编页码
#set page(numbering: none, footer: none)
#cover-page-kit((
  layout: "split", motif: "network", seed: 9,
  bg: rgb("#f2efe6"), deep: rgb("#0e3336"), ink: rgb("#f5f1e4"), subink: rgb("#687069"), accent: rgb("#dfa85e"), accent2: rgb("#ecd3a0"), accent_ink: rgb("#9a6522"), bodyink: rgb("#14343a"), m1: rgb("#165257"), m2: rgb("#b77a30"), m3: rgb("#f2efe6"),
  size: 40pt,
  series: "PALGRAVE · PUBLIC HEALTH",
  title: ("为公共卫生融合", "科学与政治"),
  orig: "Integrating Science and Politics for Public Health",
  tags: "公共卫生 · 政策科学 · 治理 · 健康",
  authors: "帕特里克·法法尔　阿黛尔·卡索拉　埃芙琳·德·勒乌　编",
  authors_orig: "Patrick Fafard · Adèle Cassola · Evelyne de Leeuw · Palgrave Macmillan · 2022",
  pub: "Palgrave Macmillan　·　2022",
  foot: "开放获取 · CC BY 4.0",
))
#title-page()

// 目录：罗马数字页码
#set page(numbering: "i", footer: context [
  #set text(size: 9pt, fill: luma(120))
  #align(center)[#counter(page).display("i")]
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
  #align(center)[#counter(page).display("1")]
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
