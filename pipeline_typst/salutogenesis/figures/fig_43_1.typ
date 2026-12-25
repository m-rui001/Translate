// =====================================================================
// 图 43.1 —— 家庭使用各类服务的比例（CeTZ 手工重绘）
// 原图：pipeline_typst/salutogenesis/figures/fig_43_1.png（1500×733 px）
//
// 分组柱状图：六类服务，每类三根柱（General population 蓝 /
// Families in social welfare 橙 / Migrant families 灰），纵轴 0–100%（步长 10%）。
// 柱高按原图像素（基线 y=556，4.78 px/%）逐项绘制，柱顶数值照录。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.0
#let pw = 1500
#let ph = 733
#let u = W / pw
#set page(width: W * 1cm, height: ph * u * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

#let c-blue = rgb("#4472C4")
#let c-orange = rgb("#ED7D31")
#let c-gray = rgb("#A5A5A5")
#let c-ink = rgb("#262626")
#let c-grid = rgb("#D9D9D9")
#let c-title = rgb("#7F7F7F")

// 基线 y=556，1% = 4.78 px
#let Y(v) = 556 - v * 4.78

#canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)

  // ---- 标题 ----
  draw.content(
    P(740, 20),
    text(font: ("Calibri", "Arial"), size: 9.5pt, fill: c-title)[家庭使用服务],
    anchor: "center",
  )

  // ---- 横向网格线与纵轴刻度（0–100%）----
  for i in range(11) {
    let v = i * 10
    let y = Y(v)
    draw.line(P(75, y), P(1480, y), stroke: stroke(paint: c-grid, thickness: 1.0pt))
    draw.content(P(65, y), text(size: 9pt, fill: c-ink)[#(str(v) + "%")], anchor: "east")
  }

  // ---- 六组柱 ----
  // 每组三个 x 区间与数值
  let groups = (
    ((120, 161, 86), (173, 213, 89), (225, 266, 89)),
    ((357, 398, 82), (410, 450, 64), (462, 503, 82)),
    ((594, 635, 75), (647, 687, 64), (700, 740, 57)),
    ((832, 873, 35), (885, 925, 28), (937, 977, 29)),
    ((1069, 1110, 19), (1122, 1162, 21), (1174, 1215, 28)),
    ((1306, 1347, 8), (1359, 1399, 7), (1420, 1461, 4)),
  )
  let colors = (c-blue, c-orange, c-gray)
  for grp in groups {
    for (j, bar) in grp.enumerate() {
      let (x0, x1, v) = bar
      let y = Y(v)
      draw.rect(P(x0, y), P(x1, 556), fill: colors.at(j), stroke: none)
      draw.content(
        P((x0 + x1) / 2, y - 13),
        text(font: ("Calibri", "Arial"), size: 9pt, fill: c-ink)[#(str(v) + "%")],
        anchor: "center",
      )
    }
  }

  // ---- 横轴类别标签 ----
  // 用逐行居中方式排出与原图一致的多行标签
  let cat-labels = (
    (193, 591, ([产前检查],)),
    (430, 591, ([产后], [助产士护理], [家])),
    (667, 591, ([咨询], [早期生命护理])),
    (905, 591, ([日托],)),
    (1142, 591, ([游戏小组],)),
    (1379, 591, ([幼儿期], [教育之家], [护理计划])),
  )
  for (cx, y0, lines) in cat-labels {
    for (i, body) in lines.enumerate() {
      draw.content(P(cx, y0 + i * 25), text(size: 9pt, fill: c-ink, body), anchor: "center")
    }
  }

  // ---- 底部图例 ----
  let ly = 719
  draw.rect(P(287, ly - 7), P(303, ly + 9), fill: c-blue, stroke: none)
  draw.content(P(310, ly + 1), text(size: 9pt, fill: c-ink)[一般人群], anchor: "west")
  draw.rect(P(600, ly - 7), P(616, ly + 9), fill: c-orange, stroke: none)
  draw.content(P(623, ly + 1), text(size: 9pt, fill: c-ink)[社会福利家庭], anchor: "west")
  draw.rect(P(987, ly - 7), P(1003, ly + 9), fill: c-gray, stroke: none)
  draw.content(P(1010, ly + 1), text(size: 9pt, fill: c-ink)[流动家庭], anchor: "west")
})
