#show "…": it => text(font: "Noto Serif SC", it)
#import "../coverkit.typ": cover-page-kit
#import "template.typ": *
#import "figures.typ": *

#show: book

#cover-page-kit((
  layout: "split", motif: "network", seed: 6,
  bg: rgb("#f7f0e8"), deep: rgb("#3a1220"), ink: rgb("#fbf3e6"), subink: rgb("#766a61"), accent: rgb("#ddad62"), accent2: rgb("#edcd9c"), accent_ink: rgb("#9c5a20"), bodyink: rgb("#33131f"), m1: rgb("#4a1a2c"), m2: rgb("#b3702a"), m3: rgb("#f7f0e8"),
  size: 42pt,
  subsize: 17pt,
  series: "SPRINGER · EDUCATION",
  title: ("同伴学习的力量",),
  zhsub: "促进学生的学习过程与结果",
  orig: "The Power of Peer Learning: Fostering Students’ Learning Processes and Outcomes",
  tags: "同伴学习 · 合作学习 · 高等教育 · 学习成效",
  authors: "奥米德·诺鲁齐　布拉姆·德·韦弗　编",
  authors_orig: "Omid Noroozi · Bram De Wever · Springer Cham · 2023",
  pub: "Springer　·　2023",
  foot: "中文全译本",
))
#title-page()
#copyright-page()

#toc-page()

#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/00_front.typ"
#pagebreak()
#include "chapters/01_ch01.typ"
#pagebreak()
#include "chapters/02_ch02.typ"
#pagebreak()
#include "chapters/03_ch03.typ"
#pagebreak()
#include "chapters/04_ch04.typ"
#pagebreak()
#include "chapters/05_ch05.typ"
#pagebreak()
#include "chapters/06_ch06.typ"
#pagebreak()
#include "chapters/07_ch07.typ"
#pagebreak()
#include "chapters/08_ch08.typ"
#pagebreak()
#include "chapters/09_ch09.typ"
#pagebreak()
#include "chapters/10_ch10.typ"
#pagebreak()
#include "chapters/11_ch11.typ"
#pagebreak()
#include "chapters/12_ch12.typ"
#pagebreak()
#include "chapters/13_ch13.typ"
#pagebreak()
#include "chapters/14_ch14.typ"
#pagebreak()
#include "chapters/15_ch15.typ"
#pagebreak()
#include "chapters/16_ch16.typ"
#pagebreak()
#include "chapters/17_ch17.typ"
