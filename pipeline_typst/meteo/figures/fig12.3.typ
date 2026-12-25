// =====================================================================
// 图 12.3 —— 垂直坐标变换示意图（CeTZ 手工重绘）
// 原图：pipeline_typst/meteo/figures/fig12.3.png（955×662 px）
//
// 蓝色曲线给出 z 随 s 的变换关系。点 A=(s', z') 对应高度 z'，
// 点 C=(s'+Δs, z'+Δz) 位于同一曲线上；B 为 (s'+Δs, z')。
// 虚线标出 z'、z'+Δz、s'、s'+Δs，双向箭头标出 Δz 与 Δs。
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 955
#let H = 662
#let u = 10.2 / W
#set page(width: 10.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 13pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#222222")
#let c-blue = rgb("#2f5597")

#let curve-pts = (
    (430, 388), (446, 383), (462, 356), (478, 334), (494, 315), (510, 298),
    (526, 284), (542, 270), (558, 258), (574, 248), (590, 237), (606, 228),
    (622, 218), (638, 210), (654, 203), (670, 196), (686, 189), (702, 183),
    (718, 177), (734, 172), (750, 166), (766, 162), (782, 158), (798, 154),
    (814, 150), (830, 146), (846, 143), (862, 142),
)

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 坐标轴（粗黑） ----
  draw.line(P(145, 620), P(145, 28), stroke: 4pt + c-ink, mark: (end: (symbol: ">", fill: c-ink, scale: 2.2)))
  draw.line(P(55, 590), P(930, 590), stroke: 4pt + c-ink, mark: (end: (symbol: ">", fill: c-ink, scale: 2.2)))
  draw.content(P(122, 38), text(size: 15pt)[$z$])
  draw.content(P(935, 618), text(size: 15pt)[$s$])

  // ---- 变换曲线（蓝） ----
  draw.line(..curve-pts.map(((x, y)) => P(x, y)), stroke: 2.2pt + c-blue)

  // ---- 虚线辅助线 ----
  let dash = (paint: c-ink, thickness: 1.3pt, dash: (array: (4pt, 4pt)))
  draw.line(P(145, 150), P(790, 150), stroke: dash)
  draw.line(P(145, 245), P(790, 245), stroke: dash)
  draw.line(P(545, 265), P(545, 590), stroke: dash)
  draw.line(P(790, 150), P(790, 590), stroke: dash)

  // ---- 点 A、B、C ----
  draw.circle(P(545, 264), radius: 5 * u, fill: c-ink, stroke: none)
  draw.circle(P(790, 150), radius: 5 * u, fill: c-ink, stroke: none)
  draw.content(P(538, 238), text(size: 13pt)[$A$])
  draw.content(P(805, 258), text(size: 13pt)[$B$])
  draw.content(P(778, 135), text(size: 13pt)[$C$])

  // ---- Δz 竖直双向箭头 ----
  draw.line(P(490, 156), P(490, 243), stroke: 1.6pt + c-ink,
    mark: (start: (symbol: ">", fill: c-ink, scale: 1.3), end: (symbol: ">", fill: c-ink, scale: 1.3)))
  draw.content(P(435, 210), text(size: 15pt)[$Delta z$])
  // ---- Δs 水平双向箭头 ----
  draw.line(P(550, 295), P(790, 295), stroke: 1.6pt + c-ink,
    mark: (start: (symbol: ">", fill: c-ink, scale: 1.3), end: (symbol: ">", fill: c-ink, scale: 1.3)))
  draw.content(P(640, 328), text(size: 15pt)[$Delta s$])

  // ---- 坐标标签 ----
  draw.content(P(132, 150), text(size: 13pt)[$z' + Delta z$], anchor: "east")
  draw.content(P(123, 245), text(size: 13pt)[$z'$], anchor: "east")
  draw.content(P(545, 630), text(size: 14pt)[$s'$])
  draw.content(P(760, 630), text(size: 14pt)[$s' + Delta s$])
})
