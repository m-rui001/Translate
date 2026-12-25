// 图 1.10 V 模型的设计流程
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 413 / 1027, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(1027, 413, wcm: 14)
  bg()
  let arcol = rgb("#2b6cc4")

  // 左侧下行流程（需求 -> 软件设计）
  let left = (
    (28, 14, 308, 58, "Requirements  analysis"),
    (55, 90, 355, 132, "System architecture"),
    (110, 158, 412, 200, "System design"),
    (152, 258, 453, 300, "Software  architecture"),
  )
  for b in left {
    box(b.at(0), b.at(1), b.at(2), b.at(3), b.at(4), px: 22, fill: white, stroke: rgb("#555555"), lw: 0.8)
  }
  // 底部 V 字尖：软件设计
  box(345, 345, 645, 387, [Software design], px: 22, fill: white, stroke: rgb("#555555"), lw: 0.8)

  // 右侧上行流程（单元测试 -> 验收）
  let right = (
    (541, 264, 840, 304, "Unit tests"),
    (597, 175, 896, 217, "Integration  testing"),
    (650, 100, 945, 140, "System integration"),
    (708, 16, 1005, 58, "Acceptance  & use"),
  )
  for b in right {
    box(b.at(0), b.at(1), b.at(2), b.at(3), b.at(4), px: 22, fill: white, stroke: rgb("#555555"), lw: 0.8)
  }

  // 左侧向下的蓝色箭头（相邻框右下方连接）
  arr(190, 58, 236, 90, col: arcol, lw: 1.0)
  arr(265, 132, 318, 158, col: arcol, lw: 1.0)
  arr(350, 200, 396, 258, col: arcol, lw: 1.0)
  arr(418, 300, 560, 345, col: arcol, lw: 1.0)
  // 底部到右侧向上
  arr(640, 345, 690, 304, col: arcol, lw: 1.0)
  arr(720, 264, 780, 217, col: arcol, lw: 1.0)
  arr(810, 175, 860, 140, col: arcol, lw: 1.0)
  arr(870, 100, 925, 58, col: arcol, lw: 1.0)

  // 框体轻微阴影（灰线，贴近原图投影效果）
  // 简化：右侧/下侧一层淡灰偏移线
})
