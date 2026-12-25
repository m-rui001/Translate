#show "…": it => text(font: "Noto Serif SC", it)
#import "../coverkit.typ": cover-page-kit
#import "template.typ": *
#show: book

#cover-page-kit((
  layout: "dark", motif: "bars", seed: 3,
  bg: rgb("#0f2238"), panel: rgb("#16304b"), ink: rgb("#ffffff"), subink: rgb("#b9c9da"),
  accent: rgb("#e2aa52"), accent2: rgb("#7fb3d5"),
  m1: rgb("#7fb3d5"), m2: rgb("#e2aa52"), m3: rgb("#16304b"),
  series: "SOCIETY, ENVIRONMENT AND STATISTICS",
  title: ("官方统计中的机器学习",),
  zhsub: "基础与进展",
  orig: "Foundations and Advances of Machine Learning in Official Statistics",
  tags: "官方统计 · 机器学习 · 质量评估 · 可解释性",
  authors: "Florian Dumpert　编",
  authors_orig: "Springer · Society, Environment and Statistics",
  pub: "Springer　·　2025",
  foot: "中文全译本　·　坟头草 译",
))
#title-page()
#toc-page()

#set page(numbering: "i")
#include "chapters/forewords.typ"

#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/ch01.typ"

#part-page("第一部分", "方法学层面", "Part I Methodological Aspects")
#include "chapters/ch02.typ"

#include "chapters/ch03.typ"

#part-page("第二部分", "法律、伦理与质量层面", "Part II Legal, Ethical, and Quality Aspects")
#include "chapters/ch04.typ"

#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"

#part-page("第三部分", "技术层面", "Part III Technological Aspects")
#include "chapters/ch08.typ"

#part-page("第四部分", "应用案例与洞见", "Part IV Use Cases and Insights")
#include "chapters/ch09.typ"
#include "chapters/ch10.typ"

#include "chapters/ch11.typ"

#include "chapters/ch12.typ"

#include "chapters/ch13.typ"

#include "chapters/ch14.typ"
