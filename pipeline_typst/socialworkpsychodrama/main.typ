#show "…": it => text(font: "Noto Serif SC", it)
#import "../coverkit.typ": cover-page-kit
#import "template.typ": *
#show: book

#cover-page-kit((
  layout: "split", motif: "rings", seed: 5,
  bg: rgb("#f4eff1"), deep: rgb("#2b1c42"), ink: rgb("#f8f2e9"), subink: rgb("#746c73"), accent: rgb("#dcb066"), accent2: rgb("#ecd0a5"), accent_ink: rgb("#9a6824"), bodyink: rgb("#2a1d3e"), m1: rgb("#3a2a5e"), m2: rgb("#b47a32"), m3: rgb("#f4eff1"),
  size: 32pt,
  subsize: 13pt,
  series: "PSYCHODRAMA IN COUNSELLING, COACHING AND EDUCATION · 1",
  title: ("社会工作、社会测量与心理剧",),
  zhsub: "面向团体治疗师、社区领袖和社会工作者的体验式方法",
  orig: "Social Work, Sociometry, and Psychodrama: Experiential Approaches for Group Therapists, Community Leaders, and Social Workers",
  tags: "社会工作 · 社会测量 · 心理剧 · 团体治疗",
  authors: "斯科特·贾科穆奇　著",
  authors_orig: "Scott Giacomucci · Springer Nature Singapore · 2021",
  pub: "Springer　·　2021",
  foot: "开放获取 · CC BY 4.0",
))
#title-page()
#copyright-page()
#toc-page()

#set page(numbering: "i")
#include "chapters/00_front.typ"

#pagebreak()
#counter(page).update(1)
#set page(numbering: "1")

#include "chapters/ch01.typ"

#include "chapters/part1.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"

#include "chapters/part2.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"

#include "chapters/part3.typ"
#include "chapters/ch07.typ"
#include "chapters/ch08.typ"
#include "chapters/ch09.typ"
#include "chapters/ch10.typ"

#include "chapters/part4.typ"
#include "chapters/ch11.typ"
#include "chapters/ch12.typ"
#include "chapters/ch13.typ"
#include "chapters/ch14.typ"
#include "chapters/ch15.typ"

#include "chapters/part5.typ"
#include "chapters/ch16.typ"
#include "chapters/ch17.typ"

#include "chapters/part6.typ"
#include "chapters/ch18.typ"
#include "chapters/ch19.typ"
#include "chapters/ch20.typ"

#include "chapters/ch21.typ"
#include "chapters/index.typ"
