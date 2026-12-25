// 图 6.6　带编号节点的调用/依赖有向图（蓝/红圆形节点，绿色箭头）
// 原图：figures/6.6.png（607×612）
// 说明：圆形节点内为编号，蓝色与红色区分节点类型；绿色箭头表示方向。
#import "kit_es.typ": *

#let arrow(P, x1, y1, x2, y2, color: rgb("#00c000"), width: 1.6, head: 13) = {
  let dx = x2 - x1
  let dy = y2 - y1
  let L = calc.sqrt(dx * dx + dy * dy)
  if L > 0 {
    let ux = dx / L
    let uy = dy / L
    let bx = x2 - ux * head
    let by = y2 - uy * head
    draw.line(P(x1, y1), P(bx, by), stroke: (paint: color, thickness: width * 1pt))
    let nx = -uy * head * 0.45
    let ny = ux * head * 0.45
    draw.line(P(x2, y2), P(bx + nx, by + ny), P(bx - nx, by - ny), close: true, fill: color, stroke: (paint: color, thickness: 0.5pt))
  }
}

#let W = 607
#let H = 612
#escanvas(W, H, 8.5cm, (P, u) => {
  let bl = rgb("#0000d0")
  let rd = rgb("#e00000")
  let gr = rgb("#00c000")
  // 节点（x, y, 标签, 颜色）
  let nodes = (
    (131, 51, "25712", rd),
    (302, 80, "21163", bl),
    (70, 105, "21669", bl),
    (478, 140, "18637", bl),
    (537, 196, "31532", rd),
    (43, 245, "26410", bl),
    (145, 247, "16717", bl),
    (303, 257, "25332", rd),
    (555, 345, "29402", rd),
    (470, 345, "23696", bl),
    (70, 385, "21783", bl),
    (438, 455, "85179", bl),
    (130, 438, "16766", bl),
    (528, 475, "25732", rd),
    (478, 567, "28142", rd),
  )
  for n in nodes {
    draw.circle(P(n.at(0), n.at(1)), radius: 22 * u, fill: n.at(3), stroke: none)
  }
  for n in nodes {
    T(P, n.at(0), n.at(1), n.at(2), size: 9, fill: black)
  }

  // 有向边
  arrow(P, 135, 80, 142, 220, color: gr)      // 25712 → 16717
  arrow(P, 120, 222, 82, 130, color: gr)      // 16717 → 21669
  arrow(P, 120, 248, 70, 246, color: gr)      // 16717 → 26410
  arrow(P, 128, 272, 85, 362, color: gr)      // 16717 → 21783
  arrow(P, 145, 275, 135, 412, color: gr)     // 16717 → 16766
  arrow(P, 275, 258, 172, 250, color: gr)     // 25332 → 16717
  arrow(P, 300, 235, 303, 108, color: gr)     // 25332 → 21163
  arrow(P, 330, 275, 442, 325, color: gr)     // 25332 → 23696
  arrow(P, 475, 320, 477, 168, color: gr)     // 23696 → 18637
  arrow(P, 528, 220, 485, 320, color: gr)     // 31532 → 23696
  arrow(P, 532, 345, 498, 345, color: gr)     // 29402 → 23696
  arrow(P, 460, 375, 446, 428, color: gr)     // 23696 → 85179
  arrow(P, 446, 428, 460, 378, color: gr)     // 85179 → 23696
  arrow(P, 510, 452, 480, 372, color: gr)     // 25732 → 23696
  arrow(P, 475, 540, 472, 374, color: gr)     // 28142 → 23696
})
