#show "…": it => text(font: "Noto Serif SC", it)
#import "../coverkit.typ": cover-page-kit
#import "template.typ": *
#show: book

#cover-page-kit((
  layout: "split", motif: "mesh", seed: 3,
  bg: rgb("#f4f1e8"), deep: rgb("#152b45"), ink: rgb("#f8f4e8"), subink: rgb("#6c6b63"), accent: rgb("#ddb060"), accent2: rgb("#ecd09c"), accent_ink: rgb("#9a6a22"), bodyink: rgb("#16283c"), m1: rgb("#1e3c5e"), m2: rgb("#b57b2e"), m3: rgb("#f4f1e8"),
  size: 44pt,
  series: "PALGRAVE · GOVERNANCE",
  title: ("德国公共行政",),
  orig: "Public Administration in Germany",
  tags: "公共行政 · 治理 · 德国 · 制度",
  authors: "萨宾·库尔曼　伊莎贝拉·普罗勒　迪特·希曼克　扬·齐科　编",
  authors_orig: "Kuhlmann · Proeller · Schimanke · Ziekow (Eds.)",
  pub: "Palgrave Macmillan　·　2021",
  foot: "开放获取 · CC BY 4.0",
))
#title-page()
#copyright-page()

#set page(numbering: "i")
#toc-page()
#include "chapters/front.typ"
#include "chapters/front2.typ"

#set page(numbering: "1")
#counter(page).update(1)
#include "chapters/ch01.typ"

#part-head("I", [多层级体系中的德国公共行政], [German Public Administration in the Multilevel System])
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"
#include "chapters/ch08.typ"
#include "chapters/ch09.typ"

#part-head("II", [政治、程序与资源], [Politics, Procedures and Resources])
#include "chapters/ch10.typ"
#include "chapters/ch11.typ"
#include "chapters/ch12.typ"
#include "chapters/ch13.typ"
#include "chapters/ch14.typ"

#part-head("III", [重塑结构、边界与服务递送], [Redrawing Structures, Boundaries and Service Delivery])
#include "chapters/ch15.typ"
#include "chapters/ch16.typ"
#include "chapters/ch17.typ"
#include "chapters/ch18.typ"

#part-head("IV", [现代化流程与提升管理能力], [Modernizing Processes and Enhancing Management Capacities])
#include "chapters/ch19.typ"
#include "chapters/ch20.typ"
#include "chapters/ch21.typ"
#include "chapters/ch22.typ"

#include "chapters/back.typ"
