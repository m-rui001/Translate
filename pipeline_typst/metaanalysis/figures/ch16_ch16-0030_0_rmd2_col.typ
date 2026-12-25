// ============================================================
// 图 16.x RStudio 编辑器窗口：R Markdown 源文档
// 原图：ch16_ch16-0030_0_rmd2_col.png（1344×812 px）
// 标签栏、工具栏、行号与 YAML 头、setup 代码块及 Markdown 正文。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st

#let W = 1344
#let H = 812
#let k = kit(W, H, wcm: 15.0)
#let rect = k.rect
#let txt = k.txt
#let pl = k.pl
#let P = k.P
#let mono = ("DejaVu Sans Mono", "Consolas", "Courier New")
#let t(x, y, body, size: 4.4pt, fill: rgb("#222222"), anchor: "west", weight: "regular", font: mono) = txt(x, y, body, size: size, fill: fill, anchor: anchor, weight: weight, font: font)
#let ta(x, y, body, size: 4pt, fill: rgb("#444444"), anchor: "west", weight: "regular") = txt(x, y, body, size: size, fill: fill, anchor: anchor, weight: weight)

#set page(width: 15.0cm, height: 15.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4pt, lang: "en")
#set smartquote(enabled: false)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 顶部标签栏
  rect(0, 0, W, 28, fill: rgb("#e8e8e8"), stroke: st(rgb("#c8c8c8"), 1pt))
  rect(4, 0, 150, 27, fill: white, stroke: st(rgb("#c8c8c8"), 0.8pt))
  t(12, 14, [Untitled1 ×], size: 4pt)
  // 工具栏
  rect(0, 28, W, 58, fill: rgb("#f4f4f4"), stroke: st(rgb("#d8d8d8"), 0.8pt))
  for i in range(8) { rect(12 + i * 24, 36, 28 + i * 24, 50, fill: rgb("#c4d4e2"), stroke: st(rgb("#8a9aaa"), 0.6pt)) }
  t(224, 43, [Knit ▾], size: 4pt, fill: rgb("#333333"))
  t(1090, 43, [Insert ▾], size: 4pt, fill: rgb("#333333"))
  t(1230, 43, [Run ▾], size: 4pt, fill: rgb("#333333"))
  // 代码编辑区背景（行 9 高亮）
  rect(0, 196, W, 222, fill: rgb("#f0f0f0"), stroke: none)
  // 行号
  for i in range(1, 22) {
    t(28, 82 + (i - 1) * 33.2, [#i], size: 3.6pt, fill: rgb("#999999"), anchor: "east")
  }
  // 行文本
  let lines = (
    (1, [---], rgb("#222222")),
    (2, [title: "Analysis"], rgb("#2a5fa0")),
    (3, [author: "Mathias Harrer"], rgb("#2a5fa0")),
    (4, [date: "10/16/2019"], rgb("#2a5fa0")),
    (5, [output: html_document], rgb("#2a5fa0")),
    (6, [---], rgb("#222222")),
    (8, [#raw("```{r setup, include=FALSE}")], rgb("#2a5fa0")),
    (9, [#raw("knitr::opts_chunk$set(echo = TRUE)")], rgb("#333333")),
    (10, [#raw("```")], rgb("#222222")),
    (12, [#raw("## R Markdown")], rgb("#2a5fa0")),
    (14, [This is an R Markdown document. Markdown is a simple formatting syntax for authoring HTML, PDF,], rgb("#222222")),
    (15, [and MS Word documents. For more details on using R Markdown see #raw("<http://rmarkdown.rstudio.com>").], rgb("#222222")),
    (17, [When you click the **Knit** button a document will be generated that includes both content as], rgb("#222222")),
    (18, [well as the output of any embedded R code chunks within the document. You can embed an R code], rgb("#222222")),
    (19, [chunk like this:], rgb("#222222")),
    (21, [#raw("```{r cars}")], rgb("#2a5fa0")),
    (22, [summary(cars)], rgb("#333333")),
    (23, [#raw("```")], rgb("#222222")),
  )
  for (n, body, col) in lines {
    t(56, 82 + (n - 1) * 33.2, body, size: 4.1pt, fill: col)
  }
  // 代码块折叠小三角与运行按钮
  for yy in (82 + 7 * 33.2 + 4, 82 + 18 * 33.2 + 4) {
    draw.line(P(48, yy), P(56, yy + 5), P(48, yy + 10), stroke: st(rgb("#666666"), 1pt))
    draw.line(P(1290, yy + 2), P(1300, yy + 2), P(1298, yy + 8), P(1294, yy + 8),
      fill: rgb("#4a9a3a"), stroke: none, close: true)
  }
  // 底部状态栏
  rect(0, 778, W, H, fill: rgb("#e8e8e8"), stroke: st(rgb("#c8c8c8"), 0.8pt))
  t(76, 795, [Analysis ▾], size: 3.8pt)
  ta(1180, 795, [R Markdown ▾], size: 3.8pt)
  ta(1300, 795, [◉ 22], size: 3.8pt)
})
