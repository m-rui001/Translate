#import "_b2coverkit.typ": b2cover

#let b2cover-page() = b2cover((
  layout: "dark",
  motif: "gears",
  title-font: "sans",
  panel: rgb("#1b2530"),
  panel2: rgb("#25384a"),
  accent: rgb("#e0a45a"),
  accent2: rgb("#ebd2a6"),
  bg: rgb("#f3efe6"),
  ink: rgb("#1c2732"),
  kicker: "SPRINGER TRACTS IN MECHANICAL ENGINEERING · 2021 · CC BY 4.0",
  edition: "中文全译本",
  title: ("驾驭机械工程中的", "不确定性"),
  orig: "Mastering Uncertainty in Mechanical Engineering",
  author: ("彼得·F. 佩尔茨　彼得·格罗歇", "马克·E. 普费奇　马克西米利安·舍夫纳　编"),
  author-en: ("Pelz · Groche · Pfetsch · Schaeffner",),
  trans: "坟头草　译",
  footer: ("原书 Mastering Uncertainty in Mechanical Engineering · Springer（2021）· CC BY 4.0", "中文全译本 · 坟头草 译"),
  tags: ("机械工程", "不确定性", "鲁棒设计", "优化"),
))
