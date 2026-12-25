// ============================================================
// 图 2.x RStudio Console 面板（R 启动信息与 install.packages 命令）
// 原图：ch02_ch02-0031_0_rstudio_2_col.png（1152×711 px）
// 浅灰标签栏 + 白色控制台文本 + 蓝色命令行与光标。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st

#let W = 1152
#let H = 711
#let k = kit(W, H, wcm: 14.0)
#let rect = k.rect
#let txt = k.txt
#let ln = k.ln
#let P = k.P

#let mono = ("DejaVu Sans Mono", "Consolas", "Courier New")
#let t(x, y, body, size: 7pt, fill: rgb("#111111"), anchor: "west", font: mono, weight: "regular") = txt(x, y, body, size: size, fill: fill, anchor: anchor, font: font, weight: weight)

#set page(width: 14.0cm, height: 14.0cm * H / W, margin: 0pt)
#set text(font: mono, size: 7pt, lang: "en")
#set smartquote(enabled: false)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 外框 ----
  rect(4, 4, 1148, 707, fill: white, stroke: st(rgb("#c8c8c8"), 1.2pt), radius: 6pt)
  // 标签栏
  rect(4, 4, 1148, 54, fill: rgb("#e8e8e8"), stroke: st(rgb("#c8c8c8"), 0.8pt))
  rect(8, 8, 116, 50, fill: white, stroke: st(rgb("#c8c8c8"), 0.8pt), radius: 3pt)
  t(28, 29, [Console], size: 7.4pt, weight: "bold")
  rect(120, 8, 260, 50, fill: rgb("#dedede"), stroke: st(rgb("#c8c8c8"), 0.8pt))
  t(136, 29, [Terminal], size: 7.4pt, weight: "bold")
  t(242, 29, [×], size: 7.4pt, fill: rgb("#777777"))
  // 右上图标
  draw.rect(P(1096, 16), P(1128, 42), fill: rgb("#3a3a3a"), stroke: none, radius: 2pt)
  draw.rect(P(1102, 22), P(1122, 36), fill: rgb("#e8e8e8"), stroke: none, radius: 1pt)
  // 工具栏
  rect(4, 54, 1148, 96, fill: rgb("#f4f4f4"), stroke: st(rgb("#e0e0e0"), 0.8pt))
  t(30, 75, [~ / ⇨], size: 7pt, fill: rgb("#666666"))
  // 右侧小工具图标（扫帚）
  draw.line(P(1100, 66), P(1122, 88), stroke: st(rgb("#888888"), 1.6pt))
  draw.line(P(1114, 82), P(1128, 68), stroke: st(rgb("#888888"), 2.2pt))

  // ---- 控制台文字（等宽字体） ----
  let lines = (
    [R version 3.5.2 (2018-12-20) -- "Eggshell Igloo"],
    [Copyright (C) 2018 The R Foundation for Statistical Computing],
    [Platform: x86_64-apple-darwin15.6.0 (64-bit)],
    [],
    [R is free software and comes with ABSOLUTELY NO WARRANTY.],
    [You are welcome to redistribute it under certain conditions.],
    [Type 'license()' or 'licence()' for distribution details.],
    [],
    [#h(14pt)Natural language support but running in an English locale],
    [],
    [R is a collaborative project with many contributors.],
    [Type 'contributors()' for more information and],
    ['citation()' on how to cite R or R packages in publications.],
    [],
    [Type 'demo()' for some demos, 'help()' for on-line help, or],
    ['help.start()' for an HTML browser interface to help.],
    [Type 'q()' to quit R.],
    [],
  )
  for (i, line) in lines.enumerate() {
    if line != [] { t(15, 128 + i * 31.4, line, size: 7.2pt) }
  }
  // 最后命令行（蓝色）
  t(15, 655, [>], size: 7.2pt, fill: rgb("#2f6fb5"))
  t(36, 655, [install.packages("tidyverse")], size: 7.2pt, fill: rgb("#2f6fb5"))
  // 光标
  rect(486, 641, 491, 666, fill: rgb("#222222"), stroke: none)
})
