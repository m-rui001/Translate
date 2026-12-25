// ============================================================
// 图 2.x RStudio 界面：Console / Environment / Files 等面板
// 原图：ch02_ch02-0016_0_rstudio_1_col_sep.png（2380×1047 px）
// 以矢量窗口近似 RStudio 截图，保留所有可见文字与三处标注箭头。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 2380
#let H = 1047
#let k = kit(W, H, wcm: 16.0)
#let rect = k.rect
#let txt = k.txt
#let ln = k.ln
#let arr = k.arr
#let circle = k.circle
#let P = k.P

// 文本简写
#let t(x, y, body, size: 6pt, anchor: "west", fill: rgb("#333333"), weight: "regular") = txt(x, y, body, size: size, fill: fill, anchor: anchor, weight: weight)

#set page(width: 16.0cm, height: 16.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 窗口外框与阴影 ----
  rect(410, 35, 1925, 968, fill: rgb("#d4d4d4"), stroke: none)
  rect(418, 43, 1918, 958, fill: rgb("#f0f0f0"), stroke: st(rgb("#888888"), 1.0pt))
  // 顶部工具条
  rect(420, 45, 1915, 82, fill: rgb("#e9e9e9"), stroke: st(rgb("#c2c2c2"), 0.8pt))
  t(660, 64, [Project: (None)], size: 3.5pt, fill: rgb("#4a6a8a"))
  t(700, 64, [Go to file/function], size: 3.1pt, fill: rgb("#8a8a8a"))
  t(840, 64, [Addins], size: 3.2pt, fill: rgb("#555555"))
  // 工具小图标（几何简化）
  for i in range(6) {
    rect(438 + i * 22, 55, 452 + i * 22, 72, fill: rgb("#cfd8e2"), stroke: st(rgb("#9aa8b8"), 0.6pt))
  }

  // ---- 左侧 Console 窗格 ----
  rect(432, 86, 1218, 948, fill: white, stroke: st(rgb("#bcbcbc"), 0.9pt))
  // 标签栏
  rect(432, 86, 1218, 110, fill: rgb("#e4e4e4"), stroke: st(rgb("#bcbcbc"), 0.8pt))
  t(445, 98, [Console], size: 3.5pt, weight: "bold")
  t(548, 98, [Terminal ×], size: 3.3pt, fill: rgb("#777777"))
  t(652, 98, [Jobs ×], size: 3.3pt, fill: rgb("#777777"))
  rect(470, 108, 508, 111, fill: rgb("#2f6fb5"), stroke: none)
  t(445, 124, [~/ ▾], size: 3.2pt, fill: rgb("#666666"))
  // 控制台文字
  let console = (
    [R version 4.0.2 (2020-06-22) -- "Taking Off Again"],
    [Copyright (C) 2020 The R Foundation for Statistical Computing],
    [Platform: x86_64-apple-darwin17.0 (64-bit)],
    [],
    [R is free software and comes with ABSOLUTELY NO WARRANTY.],
    [You are welcome to redistribute it under certain conditions.],
    [Type 'license()' or 'licence()' for distribution details.],
    [],
    [  Natural language support but running in an English locale],
    [],
    [R is a collaborative project with many contributors.],
    [Type 'contributors()' for more information and],
    ['citation()' on how to cite R or R packages in publications.],
    [],
    [Type 'demo()' for some demos, 'help()' for on-line help, or],
    ['help.start()' for an HTML browser interface to help.],
    [Type 'q()' to quit R.],
    [],
    [>],
  )
  for (i, line) in console.enumerate() {
    if line != [] { t(447, 158 + i * 20, line, size: 3.4pt, fill: rgb("#222222")) }
  }
  t(447, 526, [>], size: 3.5pt, fill: rgb("#2f6fb5"))

  // ---- 右侧上窗格：Environment ----
  rect(1228, 86, 1908, 418, fill: white, stroke: st(rgb("#bcbcbc"), 0.9pt))
  rect(1228, 86, 1908, 110, fill: rgb("#e4e4e4"), stroke: st(rgb("#bcbcbc"), 0.8pt))
  t(1240, 98, [Environment], size: 3.5pt, weight: "bold")
  t(1372, 98, [History], size: 3.3pt, fill: rgb("#777777"))
  t(1460, 98, [Connections], size: 3.3pt, fill: rgb("#777777"))
  t(1580, 98, [Tutorial], size: 3.3pt, fill: rgb("#777777"))
  rect(1240, 118, 1380, 140, fill: rgb("#f4f4f4"), stroke: st(rgb("#c8c8c8"), 0.8pt))
  t(1250, 129, [Import Dataset ▾], size: 3.2pt)
  t(1430, 129, [List ▾], size: 3.2pt, fill: rgb("#555555"))
  t(1242, 160, [Global Environment ▾], size: 3.3pt, fill: rgb("#333333"))
  rect(1800, 122, 1898, 142, fill: white, stroke: st(rgb("#c2c2c2"), 0.8pt))
  circle(1842, 131, 4, stroke: st(rgb("#666666"), 1.0pt))
  ln((1845, 134), (1849, 138), stroke: st(rgb("#666666"), 1.0pt))
  t(1568, 225, [Environment is empty], size: 3.3pt, anchor: "center")

  // ---- 右侧下窗格：Files / Plots / Packages / Help / Viewer ----
  rect(1228, 428, 1908, 950, fill: white, stroke: st(rgb("#bcbcbc"), 0.9pt))
  rect(1228, 428, 1908, 452, fill: rgb("#e4e4e4"), stroke: st(rgb("#bcbcbc"), 0.8pt))
  t(1240, 440, [Files], size: 3.5pt, weight: "bold")
  t(1292, 440, [Plots], size: 3.3pt, fill: rgb("#777777"))
  t(1352, 440, [Packages], size: 3.3pt, fill: rgb("#777777"))
  t(1446, 440, [Help], size: 3.3pt, fill: rgb("#777777"))
  t(1492, 440, [Viewer], size: 3.3pt, fill: rgb("#777777"))
  // 小工具条
  for i in range(4) {
    rect(1238 + i * 22, 462, 1252 + i * 22, 478, fill: rgb("#d4dde6"), stroke: st(rgb("#9aa8b8"), 0.6pt))
  }
  t(1250, 500, [Home ▾], size: 3.2pt, fill: rgb("#444444"))
  rect(1320, 488, 1560, 508, fill: rgb("#eeeeee"), stroke: st(rgb("#c8c8c8"), 0.8pt))
  t(1330, 498, [Find in Topic], size: 3.2pt, fill: rgb("#777777"))

  // 两列帮助链接
  // 左列：R Resources
  circle(1365, 545, 3.5, stroke: st(rgb("#3a7ab5"), 1.2pt))
  t(1378, 545, [R Resources], size: 3.5pt)
  let left1 = ([Learning R Online], [CRAN Task Views], [R on StackOverflow], [Getting Help with R])
  for (i, s) in left1.enumerate() { t(1284, 602 + i * 21, s, size: 3.3pt, fill: rgb("#2f6fb5")) }
  // 右列：RStudio
  circle(1570, 545, 4, fill: rgb("#2f6fb5"), stroke: none)
  t(1582, 545, [RStudio], size: 3.5pt)
  let right1 = ([RStudio IDE Support], [RStudio Community Forum], [RStudio Cheat Sheets], [RStudio Tip of the Day], [RStudio Packages], [RStudio Products])
  for (i, s) in right1.enumerate() { t(1568, 602 + i * 21, s, size: 3.3pt, fill: rgb("#2f6fb5")) }

  // Manuals 区
  t(1284, 728, [Manuals], size: 3.1pt, fill: rgb("#555555"))
  let manL = ([An Introduction to R], [Writing R Extensions], [R Data Import/Export])
  let manR = ([The R Language Definition], [R Installation and Administration], [R Internals])
  for (i, s) in manL.enumerate() { t(1284, 780 + i * 21, s, size: 3.3pt, fill: rgb("#2f6fb5")) }
  for (i, s) in manR.enumerate() { t(1568, 780 + i * 21, s, size: 3.3pt, fill: rgb("#2f6fb5")) }
  // Reference 区
  t(1284, 858, [Reference], size: 3.1pt, fill: rgb("#555555"))
  t(1284, 900, [Packages], size: 3.3pt, fill: rgb("#2f6fb5"))
  t(1568, 900, [Search Engine & Keywords], size: 3.3pt, fill: rgb("#2f6fb5"))
  t(1284, 932, [Miscellaneous Material], size: 3.3pt, fill: rgb("#555555"))

  // ---- 外部标注与箭头 ----
  t(95, 565, [Console], size: 9pt, fill: rgb("#111111"))
  arr((296, 566), (462, 566), col: rgb("#111111"), t: 3.2pt, scale: 0.75)
  t(1960, 205, [Environment], size: 9pt, fill: rgb("#111111"))
  arr((1950, 207), (1755, 207), col: rgb("#111111"), t: 3.2pt, scale: 0.75)
  t(1960, 490, [Files, Plots,], size: 9pt, fill: rgb("#111111"))
  t(1960, 538, [Packages &], size: 9pt, fill: rgb("#111111"))
  t(1960, 586, [Help], size: 9pt, fill: rgb("#111111"))
  arr((1950, 526), (1760, 526), col: rgb("#111111"), t: 3.2pt, scale: 0.75)
})
