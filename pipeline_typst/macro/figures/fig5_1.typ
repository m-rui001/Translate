// =====================================================================
// 图 5.1 —— 储蓄率、折旧率与“黄金律”储蓄率示意图
// 原图：pipeline_typst/macro/figures/fig5_1.png（1334×582 px）
// 说明：三条水平线分别对应 s_k^{α''}s_h^{1-α''}、s_k^{α}s_h^{1-α}、s_k^{α'}s_h^{1-α'}，
//       线上箭头表示储蓄率相对 δ+n 的调整方向；下方为坐标轴。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 582 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "en")

#let P(x, y) = (x * u, -y * u)

// 实心三角箭头（方向由 dx 决定）
#let tri(x, y, dx) = {
  let w = 9
  let h = 3.5
  draw.line(P(x - dx * w / 2, y - h), P(x + dx * w / 2, y), P(x - dx * w / 2, y + h), close: true, fill: black, stroke: none)
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(1334, 582), fill: white, stroke: none)

  // --- 坐标轴 ---
  draw.line(P(460, 35), P(460, 493), stroke: 0.8pt)
  draw.line(P(460, 493), P(932, 493), stroke: 0.8pt)
  draw.line(P(925, 488), P(935, 493), P(925, 498), close: true, fill: black, stroke: none)
  draw.line(P(455, 42), P(460, 32), P(465, 42), close: true, fill: black, stroke: none)

  // 轴标
  draw.content(P(448, 34), text(size: 7pt, style: "italic")[s], anchor: "center")
  draw.content(P(920, 520), text(size: 7pt, style: "italic")[k, h], anchor: "center")
  draw.content(P(425, 285), text(size: 7pt, style: "italic")[δ + n], anchor: "east")

  // --- 三条水平线 ---
  draw.line(P(460, 239), P(857, 239), stroke: 1pt + rgb(0, 176, 80))
  draw.line(P(460, 285), P(857, 285), stroke: 1pt + rgb(228, 0, 0))
  draw.line(P(460, 331), P(857, 331), stroke: 1pt + rgb(240, 170, 0))

  // 绿色线：箭头向右
  for x in (547, 583, 619, 655, 691, 727, 763) { tri(x, 239, 1) }
  // 橙色线：箭头向左
  for x in (547, 583, 619, 655, 691, 727, 763) { tri(x, 331, -1) }

  // --- 右侧标签 ---
  let lab(y, a) = {
    draw.content(P(878, y - 3), text(size: 7pt)[#text(style: "italic")[s]#sub[#text(style: "italic")[k]]#super[#a]], anchor: "west")
    draw.content(P(928, y - 3), text(size: 7pt)[#text(style: "italic")[s]#sub[#text(style: "italic")[h]]#super[1-#a]], anchor: "west")
  }
  lab(240, [α″])
  lab(286, [α])
  lab(332, [α′])
})
