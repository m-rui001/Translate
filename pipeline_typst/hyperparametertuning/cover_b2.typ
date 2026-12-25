#import "../_b2coverkit.typ": b2cover

#let b2cover-page() = b2cover((
  layout: "dark",
  motif: "curve",
  title-font: "sans",
  panel: rgb("#1c2f4a"),
  panel2: rgb("#2a4466"),
  accent: rgb("#f0a544"),
  accent2: rgb("#8fd0c0"),
  bg: rgb("#f5f2ea"),
  ink: rgb("#1c2634"),
  kicker: "SPRINGER · 2023 · CC BY 4.0",
  w: 18cm,
  h: 25cm,
  title: ("使用 R 的机器学习与", "深度学习超参数调优"),
  sub: ("实用指南",),
  orig: "Hyperparameter Tuning for Machine and Deep Learning with R: A Practical Guide",
  author: ("Eva Bartz　Thomas Bartz-Beielstein", "Martin Zaefferer　Olaf Mersmann　编"),
  footer: ("原书 Hyperparameter Tuning for Machine and Deep Learning with R · Springer（2023）· CC BY 4.0", "中文全译本 · 坟头草 译"),
  tags: ("超参数调优", "机器学习", "深度学习", "R 语言"),
))
