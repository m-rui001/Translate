#show "…": it => text(font: "Noto Serif SC", it)
#import "../coverkit.typ": cover-page-kit
#import "template.typ": *

#show: book

#cover-page-kit((
  layout: "dark", motif: "network", seed: 16,
  bg: rgb("#141a3a"), deep: rgb("#141a3a"), panel: rgb("#1e2750"), ink: rgb("#f4f2fb"), subink: rgb("#b3b8d8"), accent: rgb("#e2aa52"), accent2: rgb("#8f9be8"), m1: rgb("#8f9be8"), m2: rgb("#e2aa52"), m3: rgb("#1e2750"),
  size: 44pt,
  subsize: 19pt,
  series: "SPRINGER · ARTIFICIAL INTELLIGENCE",
  title: ("解锁人工智能",),
  zhsub: "从理论到应用",
  orig: "Unlocking Artificial Intelligence: From Theory to Applications",
  tags: "人工智能 · 机器学习 · 工业应用 · 深度学习",
  authors: "Christopher Mutschler 等　编",
  authors_orig: "Mutschler · Münzenmayer · Uhlmann · Martin · Springer 2024",
  pub: "Springer　·　2024",
  foot: "开放获取 · CC BY 4.0",
))

#pagebreak()
#set page(numbering: none)
#import "chapters/ch00_copyright.typ": copyright-page
#copyright-page()

#pagebreak()
#set page(numbering: "i", header: none)
#counter(page).update(1)
#outline(title: [目　录], depth: 2, indent: 1.1em)

#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)
#mainmatter()

#include "chapters/ch00_front.typ"

#parthead("第一部分", "理论")

#include "chapters/ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"
#include "chapters/ch08.typ"

#parthead("第二部分", "应用")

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

#include "chapters/ch99_back.typ"
