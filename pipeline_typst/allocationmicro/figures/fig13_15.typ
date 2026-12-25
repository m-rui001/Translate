// =====================================================================
// 图 13.15 —— 美国份额加权加成率与基尼系数（CeTZ 重绘）
// 原图：pipeline_typst/allocationmicro/figures/fig13_15.png（1146×1147 px）
// 左轴（红）：份额加权加成率（Share-weighted markup ratio，0.2—0.6）；
// 右轴（蓝）：基尼系数（Gini coefficient，0.36—0.42）；横轴：1960—2015。
// 左上角图例：红线 Share-weighted markup，蓝线 Gini coefficient。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 1146
#let H = 1147
#let u = 16 / W
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)

#let cred = rgb("#c0392b")
#let cblue = rgb("#2f6fb5")

#canvas({
  bg(W, H, u)
  let x0 = 104
  let x1 = 1031
  let y0 = 58
  let y1 = 1041
  let X(yr) = 160 + 15.0 * (yr - 1960)
  // 左轴：0.6 在 y=206，0.2 在 y=939
  let YL(v) = 206 + (0.6 - v) / 0.1 * 183.3
  // 右轴：0.42 在 y=63，0.36 在 y=821
  let YR(v) = 63 + (0.42 - v) / 0.02 * 252.67

  // 水平网格与左轴刻度
  for v in (0.2, 0.3, 0.4, 0.5, 0.6) {
    draw.line(P(x0, YL(v), u), P(x1, YL(v), u), stroke: (paint: rgb("#e0e0e0"), thickness: lw(0.8, u)))
    draw.line(P(x0 - 7 * u, YL(v), u), P(x0, YL(v), u), stroke: (paint: ink, thickness: lw(1.0, u)))
    draw.content(P(x0 - 14, YL(v), u), anchor: "east", text(font: pfont, size: 8.5pt)[#v])
  }
  // 右轴刻度
  for v in (0.36, 0.38, 0.40, 0.42) {
    draw.line(P(x1, YR(v), u), P(x1 + 7 * u, YR(v), u), stroke: (paint: ink, thickness: lw(1.0, u)))
    let lab = if v == 0.36 { "0.36" } else if v == 0.38 { "0.38" } else if v == 0.40 { "0.40" } else { "0.42" }
    draw.content(P(x1 + 14, YR(v), u), anchor: "west", text(font: pfont, size: 8.5pt)[#lab])
  }
  // 横轴刻度：1960—2010，每 10 年
  for yr in (1960, 1970, 1980, 1990, 2000, 2010) {
    draw.line(P(X(yr), y1, u), P(X(yr), y1 + 8 * u, u), stroke: (paint: ink, thickness: lw(1.0, u)))
    draw.content(P(X(yr), y1 + 26, u), anchor: "center", text(font: pfont, size: 8.5pt)[#yr])
  }
  // 坐标框
  draw.rect(P(x0, y0, u), P(x1, y1, u), fill: none, stroke: (paint: ink, thickness: lw(1.1, u)))
  // 轴标题
  draw.content(P(x0 - 66, (y0 + y1) / 2, u), anchor: "center", rotate(-90deg, reflow: true,
    text(font: pfont, size: 10pt)[份额加权加成率]))
  draw.content(P(x1 + 72, (y0 + y1) / 2, u), anchor: "center", rotate(-90deg, reflow: true,
    text(font: pfont, size: 10pt)[基尼系数]))
  draw.content(P((x0 + x1) / 2, y1 + 64, u), anchor: "center", text(font: pfont, size: 11pt)[年份])

  // ---------- 图例（左上）----------
  draw.content(P(140, 145, u), anchor: "west", text(font: pfont, size: 8pt)[份额加权加成])
  draw.line(P(320, 145, u), P(375, 145, u), stroke: (paint: cred, thickness: lw(1.4, u)))
  draw.content(P(140, 175, u), anchor: "west", text(font: pfont, size: 8pt)[基尼系数])
  draw.line(P(320, 175, u), P(375, 175, u), stroke: (paint: cblue, thickness: lw(1.4, u)))

  // ---------- 蓝色基尼系数曲线（1960—2016，右轴）----------
  let gini = (0.357, 0.357, 0.357, 0.357, 0.357, 0.357, 0.357, 0.357, 0.357, 0.357,
              0.357, 0.357, 0.357, 0.357, 0.357, 0.356, 0.354, 0.352, 0.349, 0.348,
              0.351, 0.355, 0.359, 0.363, 0.367, 0.372, 0.376, 0.377, 0.379, 0.380,
              0.381, 0.383, 0.389, 0.395, 0.401, 0.403, 0.405, 0.406, 0.405, 0.403,
              0.402, 0.403, 0.404, 0.406, 0.408, 0.412, 0.415, 0.416, 0.411, 0.406,
              0.398, 0.400, 0.403, 0.405, 0.407, 0.408, 0.409)
  let gpts = ()
  for (i, v) in gini.enumerate() { gpts.push((X(1960 + i), YR(v))) }
  draw.line(..tr(gpts, u), stroke: (paint: cblue, thickness: lw(1.7, u)))

  // ---------- 红色加成率曲线（1960—2015，左轴）----------
  let markup = (0.259, 0.230, 0.275, 0.287, 0.297, 0.309, 0.302, 0.295, 0.292, 0.289,
                0.282, 0.265, 0.264, 0.263, 0.251, 0.229, 0.226, 0.219, 0.227, 0.217,
                0.178, 0.178, 0.180, 0.192, 0.210, 0.229, 0.258, 0.284, 0.296, 0.311,
                0.308, 0.310, 0.317, 0.320, 0.346, 0.358, 0.374, 0.391, 0.397, 0.394,
                0.400, 0.396, 0.406, 0.466, 0.513, 0.511, 0.522, 0.527, 0.480, 0.420,
                0.460, 0.527, 0.556, 0.590, 0.636, 0.600)
  let mpts = ()
  for (i, v) in markup.enumerate() { mpts.push((X(1960 + i), YL(v))) }
  draw.line(..tr(mpts, u), stroke: (paint: cred, thickness: lw(1.7, u)))
})
