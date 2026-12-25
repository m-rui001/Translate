// 图 15.1：分类问题决策树的示意（(a) 三个二维特征空间划分；(b) 对应的决策树）
#import "../fig_common.typ": *
#let W = 1381
#let H = 966
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let blue = rgb("#5b8fc4")
  let red = rgb("#d64f45")
  // 两类样本点相对于椭圆中心的偏移
  let blues = ((-115, -65), (-98, -32), (-72, -50), (-125, -18), (-92, 14), (-62, -22), (-105, 42), (-42, 18), (-18, -50), (12, -28), (36, -60), (-80, -80), (-52, 52), (-22, 84), (-95, 78), (50, 50), (76, 28), (100, 10), (16, 92), (-135, 12))
  let reds = ((0, -84), (24, -52), (10, -32), (70, -38), (46, -8), (94, 36), (22, 70))
  // 单个特征空间面板
  let panel(ox, oy, x2line, hline, tilted) = {
    draw.line(P(ox, oy), P(ox + 310, oy), stroke: (paint: black, thickness: 1.4pt), mark: (end: ">", fill: black, scale: 0.55))
    draw.line(P(ox, oy), P(ox, oy - 290), stroke: (paint: black, thickness: 1.4pt), mark: (end: ">", fill: black, scale: 0.55))
    draw.content(P(ox + 292, oy + 32), text(font: sans-font, size: 12pt, $x_1$), anchor: "center", padding: 0pt)
    draw.content(P(ox - 26, oy - 178), text(font: sans-font, size: 12pt, $x_2$), anchor: "center", padding: 0pt)
    let cx = ox + 175
    let cy = oy - 148
    // 椭圆（仅第一个面板倾斜）
    let ang = if tilted { 0.30 } else { 0.30 }
    draw.line(..ellipse-pts(cx, cy, 148, 108, ang).map(p => P(p.at(0), p.at(1))), close: true, stroke: (paint: black, thickness: 1.1pt))
    // 决策边界
    if x2line != 0 {
      let vx = cx + x2line * 175
      draw.line(P(vx, oy), P(vx, oy - 290), stroke: (paint: black, thickness: 1.4pt))
      draw.content(P(vx, oy + 30), text(font: sans-font, size: 11pt, "1.2"), anchor: "center", padding: 0pt)
    }
    if hline != 0 {
      let hy = cy + hline
      draw.line(P(cx + x2line * 175, hy), P(ox + 310, hy), stroke: (paint: black, thickness: 1.4pt))
      draw.content(P(ox - 4, hy), text(font: sans-font, size: 11pt, "2.6"), anchor: "east", padding: 0pt)
    }
    // 蓝色方块
    for (dx0, dy0) in blues {
      let px = cx + dx0
      let py = cy + dy0
      draw.rect(P(px - 8, py - 8), P(px + 8, py + 8), fill: blue, stroke: none)
    }
    // 红色三角
    for (dx0, dy0) in reds {
      let px = cx + dx0
      let py = cy + dy0
      draw.line(P(px - 9, py + 7), P(px, py - 9), P(px + 9, py + 7), close: true, fill: red, stroke: none)
    }
  }
  panel(62, 303, 0, 0, true)
  panel(520, 303, 0.36, 0, false)
  panel(990, 303, 0.36, 36, false)
  draw.content(P(672, 350), text(font: sans-font, size: 14pt, weight: "bold", "(a)"), anchor: "center", padding: 0pt)
  // 决策树
  let ell(cx, cy, rx, ry, body) = {
    draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: white, stroke: (paint: black, thickness: 1.3pt))
    draw.content(P(cx, cy), body, anchor: "center", padding: 0pt)
  }
  ell(675, 408, 105, 28, text(font: sans-font, size: 12pt, $x_1 > 1.2?$))
  ell(780, 600, 105, 28, text(font: sans-font, size: 12pt, $x_2 > 2.6?$))
  // 分支箭头与 no / yes 标签
  arrow(P, 628, 430, 578, 540, w: 1.3pt, size: 6pt)
  draw.content(P(632, 497), text(font: sans-font, size: 11pt, "no"), anchor: "center", padding: 0pt)
  arrow(P, 728, 430, 768, 568, w: 1.3pt, size: 6pt)
  draw.content(P(778, 495), text(font: sans-font, size: 11pt, "yes"), anchor: "center", padding: 0pt)
  arrow(P, 752, 625, 724, 724, w: 1.3pt, size: 6pt)
  draw.content(P(742, 680), text(font: sans-font, size: 11pt, "no"), anchor: "center", padding: 0pt)
  arrow(P, 812, 625, 850, 724, w: 1.3pt, size: 6pt)
  draw.content(P(862, 682), text(font: sans-font, size: 11pt, "yes"), anchor: "center", padding: 0pt)
  // 叶节点
  draw.rect(P(546, 564), P(594, 612), fill: blue, stroke: none)
  draw.rect(P(683, 763), P(737, 817), fill: blue, stroke: none)
  draw.line(P(835, 797), P(905, 797), P(870, 735), close: true, fill: red, stroke: none)
  draw.content(P(672, 900), text(font: sans-font, size: 14pt, weight: "bold", "(b)"), anchor: "center", padding: 0pt)
})
