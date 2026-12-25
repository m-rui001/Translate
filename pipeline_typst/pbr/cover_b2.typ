#import "_b2coverkit.typ": b2cover

#let b2cover-page() = b2cover((
  layout: "dark",
  motif: "beams",
  title-font: "sans",
  panel: rgb("#1a1d21"),
  panel2: rgb("#24282d"),
  accent: rgb("#e88b3a"),
  accent2: rgb("#9fb3c8"),
  bg: rgb("#f3efe6"),
  ink: rgb("#f5f1ea"),
  kicker: "MIT PRESS · FOURTH EDITION · 2023",
  edition: "中文全译本",
  title: ("基于物理的渲染",),
  sub: ("从理论到实现（第 4 版）",),
  orig: "Physically Based Rendering: From Theory to Implementation, Fourth Edition",
  author: ("Matt Pharr　Wenzel Jakob　Greg Humphreys　著",),
  author-en: ("Matt Pharr · Wenzel Jakob · Greg Humphreys",),
  trans: "坟头草　译",
  footer: ("原书 Physically Based Rendering, Fourth Edition · MIT Press（2023）", "中文全译本 · 坟头草 译"),
  tags: ("计算机图形学", "渲染", "光线追踪", "蒙特卡洛"),
))
