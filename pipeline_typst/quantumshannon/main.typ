#import "./coverkit.typ": cover-page-kit
#import "template.typ": *
#set document(title: "从经典到量子香农理论", author: ("Mark M. Wilde", "坟头草"))
#show: book
#cover-page-kit((
  layout: "dark", motif: "waves", seed: 6,
  bg: rgb("#141a3a"), deep: rgb("#141a3a"), panel: rgb("#1e2750"), ink: rgb("#f4f2fb"), subink: rgb("#b3b8d8"), accent: rgb("#e2aa52"), accent2: rgb("#8f9be8"), m1: rgb("#8f9be8"), m2: rgb("#e2aa52"), m3: rgb("#1e2750"),
  size: 40pt,
  series: "CAMBRIDGE · QUANTUM INFORMATION",
  title: ("从经典到", "量子香农理论"),
  orig: "From Classical to Quantum Shannon Theory",
  tags: "信息论 · 量子信息 · 信道容量 · 纠缠",
  authors: "Mark M. Wilde　著",
  authors_orig: "arXiv:1106.1445v8 · Cambridge University Press, 2019",
  pub: "Cambridge University Press　·　2019",
  foot: "中文全译本",
))
#copyright-page()

#set page(paper: "a4", margin: (x: 1.0cm, top: 2.35cm, bottom: 2.2cm), numbering: "i", number-align: center, header: context { if counter(page).get().first() > 2 { set text(size: 8pt, fill: luma(125)); align(center)[从经典到量子香农理论] } })
#outline(title: [目录], depth: 3)
#pagebreak()
#set page(numbering: "1", number-align: center, header: context { set text(size: 8pt, fill: luma(125)); align(center)[从经典到量子香农理论] })
#counter(page).update(1)
#include "chapters/front1.typ"
#include "chapters/front2.typ"
#include "chapters/front3.typ"
#include "chapters/part1.typ"
#include "chapters/ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/part2.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/part3.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"
#include "chapters/ch08.typ"
#include "chapters/part4.typ"
#include "chapters/ch09.typ"
#include "chapters/ch10.typ"
#include "chapters/ch11.typ"
#include "chapters/ch12.typ"
#include "chapters/ch13.typ"
#include "chapters/ch14.typ"
#include "chapters/ch15.typ"
#include "chapters/ch16.typ"
#include "chapters/ch17.typ"
#include "chapters/part5.typ"
#include "chapters/ch18.typ"
#include "chapters/ch19.typ"
#include "chapters/part6.typ"
#include "chapters/ch20.typ"
#include "chapters/ch21.typ"
#include "chapters/ch22.typ"
#include "chapters/ch23.typ"
#include "chapters/ch24.typ"
#include "chapters/ch25.typ"
#include "chapters/ch26.typ"
#include "chapters/ch27.typ"
#include "chapters/ch28.typ"
#include "chapters/refs.typ"
#include "chapters/index.typ"
