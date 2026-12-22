#import "../_b2coverkit.typ": b2cover

#let b2cover-page() = b2cover((
  layout: "dark",
  motif: "matrix",
  title-font: "sans",
  panel: rgb("#1a2332"),
  panel2: rgb("#273449"),
  accent: rgb("#6fd3e0"),
  accent2: rgb("#f2b65a"),
  kicker: "SPRINGER · SECOND EDITION · 2020",
  edition: "第二版",
  title: ("内存一致性与", "缓存一致性引论"),
  orig: "A Primer on Memory Consistency and Cache Coherence, Second Edition",
  author: ("维贾伊·纳加拉詹　丹尼尔·J. 索林　马克·D. 希尔　大卫·A. 伍德　著",),
  author-en: ("Vijay Nagarajan · Daniel J. Sorin · Mark D. Hill · David A. Wood",),
  footer: ("原书 A Primer on Memory Consistency and Cache Coherence, Second Edition · Springer（2020）", "中文全译本 · 坟头草 译"),
))
