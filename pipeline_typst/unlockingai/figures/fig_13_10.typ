// =====================================================================
// 图 13.10  决策树（满意度/策略树）全貌：内部条件框与 5 类动作叶
// 原图：fig_13_10.png（998×220 px）。4 层条件（含 >/< 阈值），
// 叶标签：BRAKE、IDLE、FASTER、LEFT、RIGHT；文字很小（按原图 4–5pt）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.5
#let u = W / 998
#let H = 220
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 2.8pt, lang: "zh")

#canvas({
  draw.rect(P(0, 0), P(998, 220), fill: white, stroke: none)
  // 内部节点（4 层）
  let node(x, y, w, h, t) = {
    draw.rect(P(x - w / 2, y - h / 2), P(x + w / 2, y + h / 2), fill: white, stroke: 0.9pt + black)
    draw.content(P(x, y), text(size: 2.8pt, t), anchor: "center")
  }
  // 根
  node(500, 12, 110, 18, [distance_v2 <= 60])
  // 第 2 层
  let l2 = ((190, [abs_v <= 40]), (390, [rel_speed <= 4]), (610, [distance <= 24]), (810, [ttc <= 3]))
  for (x, t) in l2 { node(x, 62, 96, 16, t) }
  // 第 3 层
  let l3x = (70, 160, 250, 340, 430, 520, 610, 700, 790, 880, 950)
  for x in l3x { node(x, 112, 72, 14, [rel_speed_v2 <= 3.6]) }
  // 第 4 层
  let l4x = range(16).map(i => 28 + i * 62)
  for x in l4x { node(x, 160, 54, 12, [distance_v2 <= 71]) }
  // 叶（动作）
  let acts = ([制动], [怠速], [加速], [左转], [右转], [制动], [怠速], [加速], [左转], [右转], [制动], [怠速], [加速], [左转], [右转], [制动])
  let lc(a) = if a == [制动] { rgb("#40e0e0") } else if a == [怠速] { rgb("#f0e442") } else if a == [加速] { rgb("#f58220") } else if a == [左转] { rgb("#40e0e0") } else { rgb("#f0e442") }
  for (i, x) in l4x.enumerate() {
    let a = acts.at(i)
    draw.rect(P(x - 24, 190), P(x + 24, 206), fill: lc(a), stroke: 0.5pt + luma(80))
    draw.content(P(x, 198), text(size: 2.8pt, a), anchor: "center")
    draw.line(P(x, 166), P(x, 186), stroke: 0.4pt + luma(60))
  }
  // 连接线
  let link(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: 0.45pt + luma(60))
  for (x, t) in l2 { link(500, 21, x, 54) }
  for (i, x) in l3x.enumerate() { link(l2.at(calc.floor(i / 3)).at(0), 70, x, 105) }
  for (i, x) in l4x.enumerate() { link(l3x.at(calc.floor(i / 2)), 119, x, 154) }
})
