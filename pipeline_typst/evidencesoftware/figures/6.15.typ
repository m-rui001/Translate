// 图 6.15　集合编号状态之间的转移图（红色节点、绿色箭头、蓝色权重）
// 原图：figures/6.15.png（729×794）
// 说明：节点为红字集合/状态编号，绿色箭头表示转移方向，蓝色数字为转移计数。
#import "kit_es.typ": *

#let arrow(P, x1, y1, x2, y2, color: rgb("#00c000"), width: 1.3, head: 11) = {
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

#let W = 729
#let H = 794
#escanvas(W, H, 9.5cm, (P, u) => {
  let gr = rgb("#00c000")
  let bl = rgb("#0000ff")
  let rd = rgb("#e00000")
  // 节点
  T(P, 388, 35, "A2-0", size: 11, fill: rd)
  T(P, 160, 182, "1", size: 11, fill: rd)
  T(P, 570, 182, "2", size: 11, fill: rd)
  T(P, 660, 325, "14", size: 11, fill: rd)
  T(P, 365, 320, "12", size: 11, fill: rd)
  T(P, 88, 325, "13", size: 11, fill: rd)
  T(P, 48, 468, "123", size: 11, fill: rd)
  T(P, 255, 468, "124", size: 11, fill: rd)
  T(P, 470, 468, "125", size: 11, fill: rd)
  T(P, 670, 468, "134", size: 11, fill: rd)
  T(P, 150, 615, "1235", size: 11, fill: rd)
  T(P, 575, 615, "1234", size: 11, fill: rd)
  T(P, 365, 752, "12345", size: 11, fill: rd)

  // 边
  arrow(P, 170, 165, 305, 48, color: gr)       // 1 → A2-0
  arrow(P, 310, 50, 172, 165, color: gr)       // A2-0 → 1
  arrow(P, 415, 48, 558, 168, color: gr)       // A2-0 → 2
  arrow(P, 555, 165, 432, 62, color: gr)       // 2 → A2-0
  arrow(P, 410, 55, 560, 188, color: gr)       // A2-0 → 2（内侧）
  arrow(P, 380, 55, 360, 295, color: gr)       // A2-0 → 12
  arrow(P, 180, 198, 345, 305, color: gr)      // 1 → 12
  arrow(P, 345, 310, 182, 200, color: gr)      // 12 → 1
  arrow(P, 145, 200, 105, 305, color: gr)      // 1 → 13
  arrow(P, 98, 305, 145, 202, color: gr)       // 13 → 1
  arrow(P, 62, 450, 90, 335, color: gr)        // 123 → 13
  arrow(P, 90, 335, 62, 450, color: gr)        // 13 → 123
  arrow(P, 385, 315, 638, 330, color: gr)      // 12 → 14
  arrow(P, 645, 330, 400, 320, color: gr)      // 14 → 12
  arrow(P, 385, 330, 462, 450, color: gr)      // 12 → 125
  arrow(P, 465, 445, 388, 335, color: gr)      // 125 → 12
  arrow(P, 360, 338, 282, 450, color: gr)      // 12 → 124
  arrow(P, 272, 450, 348, 335, color: gr)      // 124 → 12
  arrow(P, 62, 450, 348, 335, color: gr)       // 123 → 12
  arrow(P, 65, 482, 138, 602, color: gr)       // 123 → 1235
  arrow(P, 68, 480, 552, 602, color: gr)       // 123 → 1234
  arrow(P, 272, 482, 552, 602, color: gr)      // 124 → 1234
  arrow(P, 565, 188, 640, 312, color: gr)      // 2 → 14
  arrow(P, 648, 315, 578, 196, color: gr)      // 14 → 2
  arrow(P, 662, 340, 670, 450, color: gr)      // 14 → 134
  arrow(P, 672, 450, 662, 342, color: gr)      // 134 → 14
  arrow(P, 662, 490, 592, 600, color: gr)      // 134 → 1234
  arrow(P, 558, 622, 392, 742, color: gr)      // 1234 → 12345
  arrow(P, 470, 480, 560, 598, color: gr)      // 125 → 1234

  // 蓝色权重
  T(P, 245, 72, "37", size: 8.5, fill: bl)
  T(P, 425, 93, "2", size: 8.5, fill: bl)
  T(P, 318, 145, "10", size: 8.5, fill: bl)
  T(P, 422, 142, "1", size: 8.5, fill: bl)
  T(P, 490, 208, "2", size: 8.5, fill: bl)
  T(P, 110, 225, "1", size: 8.5, fill: bl)
  T(P, 190, 240, "34", size: 8.5, fill: bl)
  T(P, 218, 280, "1", size: 8.5, fill: bl)
  T(P, 85, 375, "1", size: 8.5, fill: bl)
  T(P, 218, 350, "17", size: 8.5, fill: bl)
  T(P, 295, 362, "28", size: 8.5, fill: bl)
  T(P, 318, 378, "1", size: 8.5, fill: bl)
  T(P, 485, 350, "1", size: 8.5, fill: bl)
  T(P, 650, 368, "1", size: 8.5, fill: bl)
  T(P, 650, 510, "1", size: 8.5, fill: bl)
  T(P, 62, 520, "1", size: 8.5, fill: bl)
  T(P, 205, 548, "17", size: 8.5, fill: bl)
  T(P, 345, 555, "30", size: 8.5, fill: bl)
  T(P, 470, 660, "22", size: 8.5, fill: bl)
})
