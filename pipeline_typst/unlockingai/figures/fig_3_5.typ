// =====================================================================
// 图 3.5  图上的价值/回报传播：同一图结构在不同迭代中的节点取值
// 原图：fig_3_5.png（1031×198 px）。
// 左：原始图（含 goal 与 start 节点）；随后依次为蓝色、绿色、紫红色三张
// 带数值标注的图（省略号隔开）；最右为最终图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1031
#let H = 198
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let goal-fill = rgb("#c8b6dd")
#let blue = rgb("#3f7fbf")
#let green = rgb("#5aa84f")
#let maroon = rgb("#8f3d5e")

// 在一个面板内绘制 6 节点图。o 为面板左上像素点，(cx,cy) 为节点相对偏移。
// 节点顺序：0 左上、1 右上、2 左中、3 中右(goal)、4 左下(start)、5 右下
#let graph(ox, oy, scale: 1, node-fill: white, node-stroke: black,
           edge-colors: (:), labels: (:), goal-stroke: goal-fill, fs: 7pt) = {
  let pts = ((18, 18), (108, 18), (18, 78), (108, 78), (34, 136), (108, 136))
  let edges = ((0, 1), (0, 2), (0, 4), (1, 2), (1, 3), (1, 5), (2, 3), (2, 4), (2, 5), (3, 4), (3, 5), (4, 5))
  for (i, e) in edges.enumerate() {
    let (a, b) = e
    let ca = pts.at(a)
    let cb = pts.at(b)
    let col = edge-colors.at(i, default: luma(150))
    let col-b = edge-colors.at(b, default: col)
    let c = edge-colors.at(i, default: luma(150))
    draw.line(
      P(ox + ca.at(0) * scale, oy + ca.at(1) * scale),
      P(ox + cb.at(0) * scale, oy + cb.at(1) * scale),
      stroke: 1.0pt + c,
    )
  }
  for (i, p) in pts.enumerate() {
    let is-goal = i == 3
    let is-start = i == 4
    let fill = if is-goal { goal-fill } else if is-start and labels.at(str(i), default: none) != none { rgb("#e8f0fa") } else { node-fill }
    let stroke = if is-goal { goal-stroke } else { blue }
    draw.circle(P(ox + p.at(0) * scale, oy + p.at(1) * scale), radius: 13 * scale * u, fill: fill, stroke: 1.1pt + stroke)
    let lab = labels.at(str(i), default: none)
    if lab != none {
      draw.content(P(ox + p.at(0) * scale, oy + p.at(1) * scale), text(size: fs, fill: luma(40), lab), anchor: "center")
    }
    if is-goal {
      draw.content(P(ox + p.at(0) * scale + 19 * scale, oy + p.at(1) * scale), text(size: fs, fill: luma(40))[目标], anchor: "west")
    }
  }
  draw.content(P(ox + 34 * scale, oy + 136 * scale + 24 * scale), text(size: fs, fill: luma(40))[起点], anchor: "center")
}

#canvas({
  draw.rect(P(0, 0), P(1031, 198), fill: white, stroke: none)
  // 左起第 1 幅：原始图（黑边）
  let pts0 = ((18, 18), (108, 18), (18, 78), (108, 78), (34, 136), (108, 136))
  let edges0 = ((0, 1), (0, 2), (0, 4), (1, 2), (1, 3), (1, 5), (2, 3), (2, 4), (2, 5), (3, 4), (3, 5), (4, 5))
  for e in edges0 {
    let a = pts0.at(e.at(0)); let b = pts0.at(e.at(1))
    draw.line(P(10 + a.at(0), 14 + a.at(1)), P(10 + b.at(0), 14 + b.at(1)), stroke: 1.1pt + black)
  }
  for (i, p) in pts0.enumerate() {
    let fill = if i == 3 { goal-fill } else { white }
    draw.circle(P(10 + p.at(0), 14 + p.at(1)), radius: 13 * u, fill: fill, stroke: 1.2pt + black)
  }
  draw.content(P(136, 92), text(size: 7pt)[目标], anchor: "west")
  draw.content(P(44, 174), text(size: 8pt)[初始], anchor: "center")
  // 大括号与箭头
  draw.content(P(162, 86), text(size: 40pt)[$ [$], anchor: "center")
  draw.line(P(192, 86), P(222, 86), stroke: 3pt + rgb("#bcd5ee"), mark: (end: ">", fill: rgb("#bcd5ee"), scale: 0.9))
  // 第 2 幅：蓝色数值
  graph(232, 12, scale: 0.9, edge-colors: (blue, blue, blue, blue, blue, luma(180), blue, blue, luma(180), blue, luma(180), blue),
    labels: ("0": [-3], "1": [-2], "2": [-1], "3": [0], "4": [-5], "5": [-4]), goal-stroke: blue)
  // 逗号
  draw.content(P(378, 86), text(size: 20pt)[,], anchor: "center")
  // 第 3 幅：绿色数值
  graph(420, 12, scale: 0.9, edge-colors: (green, luma(180), luma(180), green, luma(180), green, green, luma(180), green, luma(180), luma(180), green),
    labels: ("0": [-3], "1": [-1], "2": [0], "3": [0], "4": [0], "5": [0]), goal-stroke: green)
  // 省略号
  draw.content(P(585, 86), text(size: 18pt)[…,], anchor: "center")
  // 第 4 幅：紫红数值（-∞ 表示无限）
  graph(640, 12, scale: 0.9, edge-colors: (maroon, maroon, maroon, maroon, luma(180), maroon, maroon, maroon, luma(180), maroon, maroon, maroon),
    labels: ("0": [$-oo$], "1": [$-oo$], "2": [$-oo$], "3": [0], "4": [$-oo$], "5": [$-oo$]), goal-stroke: maroon)
  // 右括号与箭头
  draw.content(P(770, 86), text(size: 40pt)[$]$], anchor: "center")
  draw.line(P(790, 86), P(822, 86), stroke: 3pt + rgb("#bcd5ee"), mark: (end: ">", fill: rgb("#bcd5ee"), scale: 0.9))
  // 最右：最终图（start 高亮、绿色边）
  graph(832, 12, scale: 0.9, edge-colors: (luma(180), luma(180), luma(180), luma(180), luma(180), luma(180), luma(180), luma(180), luma(180), luma(180), luma(180), luma(180)),
    labels: ("3": [0], "4": [-3], "1": [-1]), goal-stroke: green)
})
