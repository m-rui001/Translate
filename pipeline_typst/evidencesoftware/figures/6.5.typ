// 图 6.5　编号节点间的依赖有向图（红色节点编号，青色箭头）
// 原图：figures/6.5.png（564×610）
// 说明：箭头表示依赖/引用方向，节点编号按原图位置排布。
#import "kit_es.typ": *

// 带实心三角箭头的直线段
#let arrow(P, x1, y1, x2, y2, color: cyan, width: 1.2, head: 11) = {
  let dx = x2 - x1
  let dy = y2 - y1
  let L = calc.sqrt(dx * dx + dy * dy)
  if L > 0 {
    let ux = dx / L
    let uy = dy / L
    let bx = x2 - ux * head
    let by = y2 - uy * head
    draw.line(P(x1, y1), P(bx, by), stroke: (paint: color, thickness: width * 1pt))
    // 垂直方向偏移形成三角头
    let nx = -uy * head * 0.42
    let ny = ux * head * 0.42
    draw.line(P(x2, y2), P(bx + nx, by + ny), P(bx - nx, by - ny), close: true, fill: color, stroke: (paint: color, thickness: 0.5pt))
  }
}

#let W = 564
#let H = 610
#escanvas(W, H, 8.5cm, (P, u) => {
  let cy = rgb("#00d8e8")
  let rd = rgb("#e00000")
  // 节点编号
  T(P, 95, 45, "5544", size: 9.5, fill: rd)
  T(P, 290, 45, "6136", size: 9.5, fill: rd)
  T(P, 470, 45, "13724", size: 9.5, fill: rd)
  T(P, 292, 148, "6325", size: 9.5, fill: rd)
  T(P, 75, 255, "4760", size: 9.5, fill: rd)
  T(P, 295, 255, "25256", size: 9.5, fill: rd)
  T(P, 475, 255, "31201", size: 9.5, fill: rd)
  T(P, 48, 360, "16783", size: 9.5, fill: rd)
  T(P, 200, 360, "18247", size: 9.5, fill: rd)
  T(P, 345, 360, "19760", size: 9.5, fill: rd)
  T(P, 505, 360, "4671", size: 9.5, fill: rd)
  T(P, 140, 468, "19128", size: 9.5, fill: rd)
  T(P, 435, 468, "19274", size: 9.5, fill: rd)
  T(P, 130, 572, "23194", size: 9.5, fill: rd)
  T(P, 435, 572, "23196", size: 9.5, fill: rd)

  // 有向边
  arrow(P, 270, 132, 145, 66, color: cy)
  arrow(P, 291, 124, 291, 72, color: cy)
  arrow(P, 315, 136, 435, 72, color: cy)
  arrow(P, 262, 162, 112, 232, color: cy)
  arrow(P, 290, 172, 290, 226, color: cy)
  arrow(P, 325, 164, 440, 228, color: cy)
  arrow(P, 84, 240, 210, 176, color: cy)
  arrow(P, 68, 278, 56, 334, color: cy)
  arrow(P, 95, 275, 170, 334, color: cy)
  arrow(P, 118, 276, 312, 334, color: cy)
  arrow(P, 310, 276, 470, 336, color: cy)
  arrow(P, 172, 440, 315, 372, color: cy)
  arrow(P, 355, 374, 425, 438, color: cy)
  arrow(P, 160, 492, 118, 548, color: cy)
  arrow(P, 405, 486, 165, 555, color: cy)
  arrow(P, 435, 492, 435, 546, color: cy)
})
