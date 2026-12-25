// =====================================================================
// 图 1.14 —— 工作中的多聚核糖体（多聚体）示意图（CeTZ 手工重绘）
// 原图：fig_1.14.jpeg（978×553 px）
// 一条 mRNA（5'→3'）上结合 5 个核糖体，正在翻译并延伸肽链
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 978
#let H = 553
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let blue = rgb("#2A3FD0")
#let lb = rgb("#7B90F2")
#let green = rgb("#159447")
// 大亚基：浅蓝渐变观感的圆角块 + 深蓝描边
#let large(cx, cy) = {
  draw.rect(P(cx - 24, cy - 30), P(cx + 24, cy + 26), radius: 8 * u, fill: lb, stroke: stroke(paint: blue, thickness: 1pt))
  // 顶部凹口，模拟 U 形
  draw.rect(P(cx - 12, cy - 31), P(cx + 12, cy - 12), fill: white, stroke: none)
  draw.rect(P(cx - 12, cy - 30), P(cx + 12, cy - 10), radius: 4 * u, fill: rgb("#DCE4FF"), stroke: stroke(paint: blue, thickness: 0.8pt))
}
// 小亚基：浅蓝椭圆
#let small(cx, cy) = {
  draw.rect(P(cx - 26, cy - 15), P(cx + 26, cy + 15), radius: 14 * u, fill: lb, stroke: stroke(paint: blue, thickness: 1pt))
}
// 绿色肽链：短波浪线
#let chain(x0, y0, x1, y1) = {
  let n = 4
  for i in range(n) {
    let xa = x0 + (x1 - x0) * i / n
    let ya = y0 + (y1 - y0) * i / n
    let xb = x0 + (x1 - x0) * (i + 1) / n
    let yb = y0 + (y1 - y0) * (i + 1) / n
    let dx = (xb - xa) * 0.25
    let dy = (yb - ya) * 0.25
    draw.bezier(P(xa, ya), P(xa - dx, ya + dy), P(xb + dx, yb - dy), P(xb, yb), stroke: stroke(paint: green, thickness: 1.6pt))
  }
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(489, 38), text(size: 10.42pt, weight: "bold", fill: ink)[一个正在工作的多核糖体（多聚体）], anchor: "center")
  // mRNA 浅蓝带 + 深色骨架线
  draw.rect(P(108, 296), P(838, 328), fill: rgb("#B7C7FA"), stroke: none)
  draw.line(P(128, 312), P(800, 312), stroke: stroke(paint: rgb("#20246B"), thickness: 2.4pt))
  // 碱基刻度（短竖线）
  for i in range(54) {
    let x = 150 + i * 12
    draw.line(P(x, 300), P(x, 324), stroke: stroke(paint: rgb("#20246B"), thickness: 0.7pt))
  }
  // 5' / 3' 标注
  draw.content(P(96, 315), text(size: 9.12pt, weight: "bold", fill: ink)[5’], anchor: "east")
  draw.content(P(852, 315), text(size: 9.12pt, weight: "bold", fill: ink)[3’], anchor: "west")
  // 5 个核糖体
  for cx in (205, 365, 488, 604, 718) {
    small(cx, 344)
    large(cx, 282)
  }
  // 正在延伸的肽链（第二个、第三个核糖体）
  chain(386, 272, 392, 218)
  chain(402, 240, 396, 205)
  chain(508, 268, 505, 210)
  chain(512, 235, 515, 195)
  chain(495, 208, 502, 190)
  // 已完成的折叠肽链（绿色线团）
  for seg in (
    ((668, 178), (680, 150), (694, 160), (682, 185)),
    ((690, 150), (706, 142), (716, 160), (702, 174)),
    ((682, 172), (700, 186), (718, 172), (700, 160)),
    ((706, 158), (724, 164), (716, 182), (700, 176)),
  ) {
    draw.bezier(P(seg.at(0).at(0), seg.at(0).at(1)), P(seg.at(1).at(0), seg.at(1).at(1)), P(seg.at(2).at(0), seg.at(2).at(1)), P(seg.at(3).at(0), seg.at(3).at(1)), stroke: stroke(paint: green, thickness: 1.5pt))
  }
  // 左下方进入的箭头
  draw.bezier(P(128, 214), P(175, 218), P(198, 250), P(206, 262), stroke: 1.6pt)
  draw.line(P(196, 258), P(206, 262), P(204, 250), stroke: 1.6pt)
  draw.bezier(P(118, 432), P(160, 430), P(185, 380), P(200, 356), stroke: 1.6pt)
  draw.line(P(190, 360), P(200, 356), P(202, 368), stroke: 1.6pt)
  // 右侧输出的箭头
  draw.bezier(P(760, 278), P(810, 276), P(845, 240), P(872, 226), stroke: 1.6pt)
  draw.line(P(861, 230), P(872, 226), P(868, 238), stroke: 1.6pt)
  draw.bezier(P(756, 392), P(800, 392), P(850, 392), P(882, 396), stroke: 1.6pt)
  draw.line(P(872, 389), P(882, 396), P(872, 401), stroke: 1.6pt)
  // 核糖体沿 mRNA 移动的虚线箭头
  for (a, b) in ((272, 340), (426, 474), (548, 592), (676, 716)) {
    draw.line(P(a, 352), P(b, 352), stroke: (paint: ink, thickness: 1.6pt, dash: (4pt, 4pt)))
    draw.line(P(b - 8, 346), P(b, 352), P(b - 8, 358), stroke: 1.6pt)
  }
  // 文字标注
  draw.content(P(70, 88), text(size: 7.81pt, weight: "bold", fill: blue)[大], anchor: "center")
  draw.content(P(70, 120), text(size: 7.81pt, weight: "bold", fill: blue)[核糖体的], anchor: "center")
  draw.content(P(70, 152), text(size: 7.81pt, weight: "bold", fill: blue)[亚基], anchor: "center")
  draw.content(P(70, 445), text(size: 7.81pt, weight: "bold", fill: blue)[小], anchor: "center")
  draw.content(P(70, 477), text(size: 7.81pt, weight: "bold", fill: blue)[核糖体的], anchor: "center")
  draw.content(P(70, 509), text(size: 7.81pt, weight: "bold", fill: blue)[亚基], anchor: "center")
  draw.content(P(422, 160), text(size: 7.81pt, weight: "bold", fill: green)[生长], anchor: "center")
  draw.content(P(422, 190), text(size: 7.81pt, weight: "bold", fill: green)[多肽], anchor: "center")
  draw.content(P(700, 82), text(size: 7.81pt, weight: "bold", fill: green)[已完成], anchor: "center")
  draw.content(P(700, 112), text(size: 7.81pt, weight: "bold", fill: green)[多肽], anchor: "center")
})
