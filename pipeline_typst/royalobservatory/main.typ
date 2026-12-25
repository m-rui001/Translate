#show "…": it => text(font: "Noto Serif SC", it)
#import "../coverkit.typ": cover-page-kit
#import "template.typ": *
#show: book

#cover-page-kit((
  layout: "dark", motif: "orbits", seed: 9,
  bg: rgb("#0b1c33"), deep: rgb("#0b1c33"), panel: rgb("#12294a"), ink: rgb("#f7f3e8"), subink: rgb("#b3c4dc"), accent: rgb("#e0b25e"), accent2: rgb("#8fb8e0"), m1: rgb("#8fb8e0"), m2: rgb("#e0b25e"), m3: rgb("#12294a"),
  size: 38pt,
  subsize: 15pt,
  series: "UCL PRESS · SCIENCE & HERITAGE",
  title: ("格林尼治皇家天文台",),
  zhsub: "1881–1939：变动世界中的天文学、天文学家与遗产",
  orig: "The Royal Observatory, Greenwich, 1881–1939: Astronomy, astronomers and heritage in a changing world",
  tags: "天文学史 · 格林尼治 · 天文台 · 文化遗产",
  authors: "李·T. 麦克唐纳　著",
  authors_orig: "Lee T. Macdonald · UCL Press · 2026",
  pub: "UCL Press　·　2026",
  foot: "开放获取 · CC BY 4.0",
))
#title-page()
#copyright-page()

#include "chapters/frontmatter.typ"

#pagebreak(weak: true)
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/intro.typ"
#pagebreak(weak: true)
#include "chapters/ch1.typ"
#pagebreak(weak: true)
#include "chapters/ch2.typ"
#pagebreak(weak: true)
#include "chapters/ch3.typ"
#pagebreak(weak: true)
#include "chapters/ch4.typ"
#pagebreak(weak: true)
#include "chapters/conclusion.typ"
#pagebreak(weak: true)
#include "chapters/bibliography.typ"
#pagebreak(weak: true)
#include "chapters/index.typ"
