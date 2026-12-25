#import "_b2coverkit.typ": b2cover

#let b2cover-page() = b2cover((
  layout: "dark",
  motif: "waves",
  title-font: "sans",
  panel: rgb("#141a3a"),
  panel2: rgb("#1e2750"),
  accent: rgb("#e2aa52"),
  accent2: rgb("#8f9be8"),
  bg: rgb("#eef0fa"),
  ink: rgb("#141a3a"),
  kicker: "CAMBRIDGE · QUANTUM INFORMATION · 2019",
  edition: "中文全译本",
  title: ("从经典到", "量子香农理论"),
  orig: "From Classical to Quantum Shannon Theory",
  author: ("Mark M. Wilde　著",),
  author-en: ("Mark M. Wilde",),
  trans: "坟头草　译",
  footer: ("原书 From Classical to Quantum Shannon Theory · Cambridge University Press（2019）", "中文全译本 · 坟头草 译"),
  tags: ("信息论", "量子信息", "信道容量", "纠缠"),
))
