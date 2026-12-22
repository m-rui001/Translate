#import "../_b2coverkit.typ": b2cover

#let b2cover-page() = b2cover((
  layout: "band",
  motif: "curve",
  title-font: "sans",
  panel: rgb("#1b2a4a"),
  panel2: rgb("#293c66"),
  accent: rgb("#f2a65a"),
  accent2: rgb("#7fd6c8"),
  bg: rgb("#f4f1e8"),
  ink: rgb("#1b2433"),
  kicker: "SIMULA SPRINGERBRIEFS ON COMPUTING 15 · SPRINGER 2024",
  w: 17cm,
  h: 24cm,
  title: ("用 Python 求解", "常微分方程"),
  orig: "Solving Ordinary Differential Equations in Python",
  author: ("Joakim Sundnes　著",),
  author-en: ("Springer · 2024",),
  footer: ("原书 Solving Ordinary Differential Equations in Python · Springer（2024）· CC BY 4.0", "中文全译本 · 坟头草 译 · 开放获取"),
  tags: ("常微分方程", "Python", "数值解法", "初值问题"),
))
