#import "./coverkit.typ": cover-page-kit
// ============================================================
//  《兽医预防医学》（Veterinary Preventive Medicine）中文译本
//  原作者：Margaret Root Kustritz
//  中文翻译：坟头草
//  使用 Typst 0.15.1 与 CeTZ 0.5.3 排版
// ============================================================

#import "template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

#set document(
  title: "兽医预防医学",
  author: ("Margaret Root Kustritz", "坟头草（译）"),
  keywords: ("兽医预防医学", "Veterinary Preventive Medicine", "疫苗", "寄生虫", "营养", "动物福利"),
)

#show: book

#cover-page-kit((
  layout: "light", motif: "helix", seed: 5,
  bg: rgb("#f2efe4"), deep: rgb("#23351f"), panel: rgb("#2d4327"), ink: rgb("#24301f"), subink: rgb("#6b7161"), accent: rgb("#8a5a24"), accent2: rgb("#e3c98f"), m1: rgb("#b9cf9a"), m2: rgb("#e2aa5a"), m3: rgb("#2d4327"),
  size: 44pt,
  series: "UNIVERSITY OF MINNESOTA PRESS",
  title: ("兽医预防医学",),
  orig: "Veterinary Preventive Medicine",
  tags: "兽医 · 预防医学 · 群体健康 · 动物医学",
  authors: "Margaret Root Kustritz　著",
  authors_orig: "University of Minnesota Press · 2022",
  pub: "University of Minnesota Press　·　2022",
  foot: "开放获取 · 中文全译本",
))
#title-page()
#copyright-page()
#toc-page()

#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/00_front.typ"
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
#include "chapters/ch18_appendix.typ"
