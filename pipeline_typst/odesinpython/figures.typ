// CeTZ 重绘示意图（中文标注）
// 依赖：@preview/cetz:0.5.3
#import "@preview/cetz:0.5.3": canvas, draw

#let c-node-fill = rgb("#eaf2fb")
#let c-node-stroke = rgb("#1f4e79")
#let c-arrow = rgb("#1f4e79")

// 图 1.3 单摆示意图
#let fig-pendulum() = canvas({
  import draw: *
  let pivot = (0.8, 0)
  let angle = 30deg
  let len = 3.4
  let bob = (pivot.at(0) + len * calc.sin(angle), pivot.at(1) - len * calc.cos(angle))
  // 竖直虚线（平衡位置）
  line(pivot, (pivot.at(0), pivot.at(1) - 3.7),
       stroke: (paint: black, thickness: 1.0pt, dash: "dashed"))
  // 摆杆
  line(pivot, bob, stroke: (paint: black, thickness: 1.25pt))
  // 支点与摆球
  circle(pivot, radius: 0.075, fill: black, stroke: none)
  circle(bob, radius: 0.16, fill: black, stroke: none)
  // 角度圆弧
  arc(pivot, start: -90deg, stop: -60deg, radius: 1.15,
      stroke: (paint: luma(120), thickness: 0.9pt))
  // 角度与摆长标注
  content((pivot.at(0) + 0.55, pivot.at(1) - 1.45), $theta$)
  content((pivot.at(0) + 1.35, pivot.at(1) - 1.40), $L$)
})

// 图 5.1 SIR 模型示意图
#let fig-sir() = canvas({
  import draw: *
  let nodes = (
    (0.85, 0, [S], [易感者]),
    (3.40, 0, [I], [感染者]),
    (5.95, 0, [R], [康复者]),
  )
  for (x, y, sym, lab) in nodes {
    rect((x - 0.8, y - 0.55), (x + 0.8, y + 0.55),
         fill: c-node-fill, stroke: (paint: c-node-stroke, thickness: 0.9pt), radius: 0.08)
    content((x, y + 0.14), text(size: 11pt, weight: "bold", fill: c-node-stroke, sym))
    content((x, y - 0.22), text(size: 7.6pt, fill: luma(55), lab))
  }
  for (a, b) in (((1.68, 0), (2.58, 0)), ((4.22, 0), (5.12, 0))) {
    line(a, b, stroke: (paint: c-arrow, thickness: 1.2pt),
         mark: (end: "stealth", fill: c-arrow, scale: 0.75))
  }
})

// 图 5.4 SEIR 模型示意图（含失去免疫的反馈箭头）
#let fig-seir() = canvas({
  import draw: *
  let nodes = (
    (0.85, 0, [S], [易感者]),
    (3.40, 0, [E], [暴露者]),
    (5.95, 0, [I], [感染者]),
    (8.50, 0, [R], [康复者]),
  )
  for (x, y, sym, lab) in nodes {
    rect((x - 0.8, y - 0.55), (x + 0.8, y + 0.55),
         fill: c-node-fill, stroke: (paint: c-node-stroke, thickness: 0.9pt), radius: 0.08)
    content((x, y + 0.14), text(size: 11pt, weight: "bold", fill: c-node-stroke, sym))
    content((x, y - 0.22), text(size: 7.6pt, fill: luma(55), lab))
  }
  for (a, b) in (
    ((1.68, 0), (2.58, 0)),
    ((4.22, 0), (5.12, 0)),
    ((6.78, 0), (7.68, 0)),
  ) {
    line(a, b, stroke: (paint: c-arrow, thickness: 1.2pt),
         mark: (end: "stealth", fill: c-arrow, scale: 0.75))
  }
  // R 经下方弧线返回 S（免疫力消退）
  bezier((8.50, -0.58), (0.85, -0.58), (7.1, -1.65), (2.25, -1.65),
         stroke: (paint: c-arrow, thickness: 1.2pt),
         mark: (end: "stealth", fill: c-arrow, scale: 0.75))
})

// 图 5.5 SEEIIR 模型示意图
#let fig-seeiir() = canvas({
  import draw: *
  let nodes = (
    (0.80, 2.50, [S], [易感者]),
    (2.80, 2.50, [$"E"_1$], [未传染暴露]),
    (5.00, 3.90, [$"E"_2$], [已传染暴露]),
    (5.00, 1.10, [$"I"_a$], [无症状感染]),
    (6.90, 2.50, [I], [有症状感染]),
    (8.80, 2.50, [R], [康复者]),
  )
  for (x, y, sym, lab) in nodes {
    rect((x - 0.78, y - 0.55), (x + 0.78, y + 0.55),
         fill: c-node-fill, stroke: (paint: c-node-stroke, thickness: 0.9pt), radius: 0.08)
    content((x, y + 0.14), text(size: 10.5pt, weight: "bold", fill: c-node-stroke, sym))
    content((x, y - 0.24), text(size: 7.2pt, fill: luma(55), lab))
  }
  let arrows = (
    ((1.60, 2.50), (2.00, 2.50)),
    ((3.35, 2.92), (4.38, 3.52)),
    ((3.35, 2.08), (4.38, 1.48)),
    ((5.55, 3.55), (6.35, 2.92)),
    ((7.70, 2.50), (8.00, 2.50)),
    ((5.62, 1.48), (8.12, 2.08)),
  )
  for (a, b) in arrows {
    line(a, b, stroke: (paint: c-arrow, thickness: 1.2pt),
         mark: (end: "stealth", fill: c-arrow, scale: 0.75))
  }
})
