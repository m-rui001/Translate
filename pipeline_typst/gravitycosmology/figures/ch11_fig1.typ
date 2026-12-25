// 图 11.1：渐近欧氏相对论初始数据集及其渐近端在 R^3 中的像
#set page(width: 15cm, height: (15 * 430 / 1120) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 1120
#let H = 430
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ink = luma(25)

  // ---------- 左：初始数据集曲面 (M^3, g, K) ----------
  draw.line(P(80, 150), P(480, 55), P(640, 250), P(250, 330), close: true,
    fill: rgb("#f4f5f7"), stroke: 1.1pt + ink)
  // 人为标示的紧致内部所在曲面区域
  draw.catmull(P(285, 248), P(310, 268), P(355, 276), P(400, 268), P(425, 248),
    P(390, 235), P(350, 232), P(305, 236), close: true,
    fill: rgb("#dfe4ea"), stroke: none)

  // ---------- 漏斗形紧致内部 C ----------
  // 后缘（虚线）与前缘
  draw.catmull(P(285, 248), P(315, 230), P(355, 224), P(395, 230), P(425, 248),
    stroke: (paint: ink, thickness: 0.75pt, dash: "dashed"))
  draw.catmull(P(285, 248), P(310, 266), P(350, 274), P(390, 266), P(425, 248),
    stroke: 1.1pt + ink)
  // 漏斗壁
  draw.catmull(P(285, 248), P(292, 300), P(305, 355), P(326, 405), stroke: 1.1pt + ink)
  draw.catmull(P(425, 248), P(418, 300), P(405, 355), P(378, 405), stroke: 1.1pt + ink)
  draw.catmull(P(326, 405), P(342, 418), P(362, 418), P(378, 405), stroke: 1.1pt + ink)
  // 漏斗内浅阴影
  draw.catmull(P(292, 270), P(306, 330), P(330, 398), P(374, 398), P(400, 330), P(420, 270),
    close: true, fill: rgb("#eef0f3"), stroke: none)

  // 标签 (M^3, g, K)
  draw.content(P(630, 38), anchor: "west", text(size: 10pt)[$(M^3, g, K)$])
  // 标签：紧致内部 C（引线置于空白处，不压曲线）
  draw.line(P(442, 388), P(388, 346), stroke: 0.75pt + ink)
  draw.content(P(452, 392), anchor: "west", text(size: 8.6pt)[紧致内部 $C$])

  // ---------- 映射箭头：渐近坐标图 x ----------
  draw.catmull(P(610, 158), P(665, 132), P(720, 146), P(755, 180),
    stroke: 1.05pt + ink, mark: (end: "stealth", scale: 0.62, fill: ink))
  draw.content(P(690, 108), anchor: "center", text(size: 8.5pt)[渐近坐标图 $x$])

  // ---------- 右：R^3 中渐近端的像 ----------
  draw.rect(P(760, 75), P(1070, 310), stroke: 1.1pt + ink)
  draw.circle(P(905, 190), radius: 55 * u, stroke: 1.1pt + ink)
  // 被挖去的球 B_R(0)
  draw.content(P(972, 190), anchor: "west", text(size: 9pt)[$B_R(0)$])
  draw.content(P(1054, 58), anchor: "south-east", text(size: 10pt)[$RR^3$])
})
