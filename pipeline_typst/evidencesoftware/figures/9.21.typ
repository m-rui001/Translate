// =====================================================================
// 图 9.21 —— 事件类型之间的转移图
// 原图：figures/9.21.png（760×669 px）
// 节点：T、删除、新增、修改、unmod、I；红色有向边标注转移权重，蓝色数字。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 9.6
#let u = W / 760
#set page(width: W*1cm, height: 669 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let RD = rgb("#ff0000")
#let DB = rgb("#2020a0")
#let YL = rgb("#ffff00")

#let curve(x1, y1, cx, cy, x2, y2, sw: 1.5, col: RD) = {
  let n = 26
  let pts = ()
  for i in range(0, n + 1) {
    let t = i / n
    let xx = (1 - t) * (1 - t) * x1 + 2 * t * (1 - t) * cx + t * t * x2
    let yy = (1 - t) * (1 - t) * y1 + 2 * t * (1 - t) * cy + t * t * y2
    pts.push((xx, yy))
  }
  for i in range(0, n) {
    draw.line(P(pts.at(i).at(0), pts.at(i).at(1)), P(pts.at(i + 1).at(0), pts.at(i + 1).at(1)), stroke: sw * 1pt + col)
  }
  let (ax, ay) = pts.at(n - 1)
  let (bx, by) = pts.at(n)
  let dx = bx - ax
  let dy = by - ay
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  let hl = 13.0
  let hw = 5.5
  let px = bx - ux * hl
  let py = by - uy * hl
  draw.line(P(bx, by), P(px - uy * hw, py + ux * hw), stroke: sw * 1pt + col)
  draw.line(P(bx, by), P(px + uy * hw, py - ux * hw), stroke: sw * 1pt + col)
}
#let w(x, y, t) = { draw.content(P(x, y), text(size: 9.5pt, fill: DB)[#t], anchor: "center") }

#context canvas({
  draw.rect(P(0, 0), P(760, 669), fill: white, stroke: none)
  // 红色有向边
  curve(447, 298, 408, 180, 446, 72, sw: 1.8)
  curve(336, 462, 385, 408, 424, 346, sw: 1.8)
  curve(350, 472, 430, 438, 454, 344, sw: 1.5)
  curve(360, 455, 470, 408, 580, 425, sw: 1.5)
  curve(582, 416, 525, 378, 466, 344, sw: 1.8)
  curve(336, 498, 405, 550, 474, 588, sw: 3.0)
  curve(592, 452, 560, 490, 524, 578, sw: 1.8)
  curve(578, 460, 545, 520, 514, 588, sw: 1.8)
  curve(55, 518, 160, 490, 286, 487, sw: 1.5)
  curve(468, 582, 440, 470, 445, 352, sw: 1.3)
  // 修改自环
  curve(625, 416, 705, 400, 630, 445, sw: 1.8)
  // unmod 自环
  curve(548, 580, 652, 574, 548, 626, sw: 1.8)

  // 节点
  draw.circle(P(442, 46), radius: 18 * u, fill: YL, stroke: none)
  draw.circle(P(38, 522), radius: 18 * u, fill: YL, stroke: none)
  draw.circle(P(506, 603), radius: 9 * u, fill: YL, stroke: none)
  draw.content(P(442, 46), text(size: 11.5pt)[T], anchor: "center")
  draw.content(P(38, 522), text(size: 11.5pt)[I], anchor: "center")
  draw.content(P(442, 320), text(size: 11.5pt, fill: DB)[删除], anchor: "center")
  draw.content(P(312, 480), text(size: 11.5pt, fill: DB)[新增], anchor: "center")
  draw.content(P(600, 430), text(size: 11.5pt, fill: DB)[修改], anchor: "center")
  draw.content(P(502, 600), text(size: 11.5pt, fill: DB)[unmod], anchor: "center")

  // 权重标注
  w(400, 190, "0.03")
  w(355, 382, "0.03")
  w(372, 438, "0.00")
  w(472, 426, "0.32")
  w(478, 386, "0.03")
  w(200, 462, "0.05")
  w(438, 548, "0.05")
  w(526, 505, "0.17")
  w(540, 555, "0.49")
  w(690, 430, "0.48")
  w(600, 603, "0.8")
})
