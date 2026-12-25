// =====================================================================
// 图 13.2 —— 模式网格的纬向–垂直视图（CeTZ 手工重绘）
// 原图：pipeline_typst/meteo/figures/fig13.2.png（771×759 px）
//
// 白色为海洋，黄色为陆地/海底；只显示非零变量：
//   T（示踪物，绿）、u（纬向速度，红）、w（垂直速度，蓝）。
// 垂直指标 k 向下增大（与 z 坐标方向相反）；K 为总层数。
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 771
#let H = 759
#let u = 13.0 / W
#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#1a1a1a")
#let c-blue = rgb("#2f5597")
#let c-red = rgb("#d62728")
#let c-green = rgb("#2e8b3d")
#let c-orange = rgb("#e67e22")
#let c-land = rgb("#fff9a8")

#let tag(x, y, body) = {
  draw.rect(P(x - 14, y - 13), P(x + 14, y + 13), fill: white, stroke: none)
  draw.content(P(x, y), body)
}

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 陆地/海底（黄色）：左右两列与底部 ----
  draw.rect(P(64, 37), P(162, 723), fill: c-land, stroke: none)
  draw.rect(P(652, 37), P(750, 723), fill: c-land, stroke: none)
  draw.rect(P(162, 625), P(652, 723), fill: c-land, stroke: none)

  // ---- 网格线 ----
  draw.rect(P(64, 37), P(750, 723), stroke: 1.4pt + c-ink)
  for x in (162, 260, 358, 456, 554, 652) {
    draw.line(P(x, 37), P(x, 723), stroke: 1.4pt + c-ink)
  }
  for y in (135, 233, 331, 429, 527, 625) {
    draw.line(P(64, y), P(750, y), stroke: 1.4pt + c-ink)
  }

  // ---- w（蓝）：位于水平网格线上 ----
  for y in (37, 135, 233, 331, 429, 527) {
    for x in (215, 311, 408, 505, 600) {
      tag(x, y, text(fill: c-blue)[$w$])
    }
  }
  // ---- T（绿）与 u（红）：位于单元内部；u 落在竖直网格线上 ----
  for y in (86, 184, 282, 380, 478, 576) {
    for x in (215, 311, 408, 505, 600) {
      draw.content(P(x, y), text(fill: c-green)[$T$])
    }
    for x in (262, 358, 456, 554) {
      tag(x, y, text(fill: c-red)[$u$])
    }
  }

  // ---- 左侧垂直索引 ----
  draw.content(P(50, 37), text(fill: c-orange)[$0$], anchor: "east")
  draw.content(P(50, 86), text(fill: c-green)[$1$], anchor: "east")
  draw.content(P(50, 135), text(fill: c-orange)[$1$], anchor: "east")
  draw.content(P(50, 184), text(fill: c-green)[$2$], anchor: "east")
  draw.content(P(50, 233), text(fill: c-orange)[$2$], anchor: "east")
  draw.content(P(50, 282), text(fill: c-green)[$k-1$], anchor: "east")
  draw.content(P(50, 331), text(fill: c-orange)[$k-1$], anchor: "east")
  draw.content(P(50, 380), text(fill: c-green)[$k$], anchor: "east")
  draw.content(P(50, 429), text(fill: c-orange)[$k$], anchor: "east")
  draw.content(P(50, 478), text(fill: c-green)[$k+1$], anchor: "east")
  draw.content(P(50, 527), text(fill: c-orange)[$k+1$], anchor: "east")
  draw.content(P(50, 576), text(fill: c-green)[$K-1$], anchor: "east")
  draw.content(P(50, 625), text(fill: c-orange)[$K-1$], anchor: "east")
  draw.content(P(50, 675), text(fill: c-green)[$K$], anchor: "east")
  draw.content(P(50, 723), text(fill: c-orange)[$K$], anchor: "east")
  // ---- 底部水平索引（绿/橙成对） ----
  draw.content(P(95, 742), text(fill: c-green)[$1$])
  draw.content(P(127, 742), text(fill: c-orange)[$1$])
  draw.content(P(190, 742), text(fill: c-green)[$2$])
  draw.content(P(222, 742), text(fill: c-orange)[$2$])
  draw.content(P(280, 742), text(fill: c-green)[$i-1$])
  draw.content(P(312, 742), text(fill: c-orange)[$i-1$])
  draw.content(P(380, 742), text(fill: c-green)[$i$])
  draw.content(P(412, 742), text(fill: c-orange)[$i$])
  draw.content(P(470, 742), text(fill: c-green)[$i+1$])
  draw.content(P(502, 742), text(fill: c-orange)[$i+1$])
  draw.content(P(570, 742), text(fill: c-green)[$I-1$])
  draw.content(P(602, 742), text(fill: c-orange)[$I-1$])
  draw.content(P(675, 742), text(fill: c-green)[$I$])
  draw.content(P(707, 742), text(fill: c-orange)[$I$])
})
