// 图 5.6 垄断与买方垄断的福利效应：消费者剩余、生产者剩余与无谓损失
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1022
#let H = 442
#let wcm = 15.5
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")
#let g8 = rgb("#8f8f8f")
#let hatch(x0, x1, y0, y1, step: 10) = {
  for k in range(-15, 35) {
    let xs = x0 + k * step
    let xa = calc.max(x0, xs)
    let xb = calc.min(x1, xs + (y1 - y0))
    if xa < xb { ln((xa, y1 - (xa - xs)), (xb, y0), col: ink, t: 1.2pt) }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(22, 8, [Compared to a hypothetical perfectly competitive market with the same supply and demand \ conditions, the exercise of market power captures a larger share of the available economic surplus, \ and also causes a triangular deadweight loss from the smaller quantity produced and consumed.], size: fs(24), fill: soft, anchor: "north-west")

  // ============ 左：垄断 ============
  txt(80, 140, [P], size: fs(21))
  ln((105, 150), (105, 385), col: gray, t: 2.8pt)
  ln((105, 385), (350, 385), col: gray, t: 2.8pt)
  txt(318, 392, [Q], size: fs(21))
  ln((105, 160), (300, 340), col: gray, t: 3.0pt)
  ln((105, 372), (260, 232), col: ink, t: 3.4pt)
  ln((105, 160), (225, 372), col: g8, t: 3.0pt, dash: (9pt, 7pt))
  // 阴影区域：A 灰、B 斜线、C 小三角
  rect(105, 200, 185, 245, fill: rgb("#c8c8c8"))
  rect(185, 200, 235, 270, fill: rgb("#e8e8e8"))
  hatch(185, 235, 200, 270, step: 9)
  pl(((185, 262), (230, 270), (205, 292)), fill: rgb("#c8c8c8"), stroke: (paint: rgb("#c8c8c8"), thickness: 0.6pt), close: true)
  ln((95, 195), (185, 195), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  ln((95, 245), (235, 245), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  ln((95, 288), (185, 288), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  ln((185, 195), (185, 385), col: ink, t: 2.4pt, dash: (6pt, 5pt))
  circle(185, 195, 11, fill: none, stroke: (paint: ink, thickness: 3pt))
  circle(185, 288, 11, fill: none, stroke: (paint: ink, thickness: 3pt))
  txt(75, 186, [P#sub[m]], size: fs(21))
  txt(75, 238, [P#sub[c]], size: fs(21))
  txt(58, 280, [MC#sub[m]], size: fs(21))
  txt(132, 214, [A], size: fs(21), weight: "bold")
  txt(196, 214, [B], size: fs(21), weight: "bold")
  txt(205, 252, [C], size: fs(21), weight: "bold")
  txt(175, 415, [Q#sub[m]], size: fs(21))
  arr((218, 420), (192, 400), col: ink, t: 2.4pt, scale: 0.45)
  // 文字
  txt(288, 162, [垄断行为的影响], size: fs(21), fill: soft, weight: "bold", anchor: "north-west")
  txt(288, 228, [CS 减少：−AB], size: fs(21), anchor: "north-west")
  txt(288, 260, [PS 增加：+A−C], size: fs(21), anchor: "north-west")
  txt(288, 292, [净效应：−BC], size: fs(21), anchor: "north-west")

  // ============ 右：买方垄断 ============
  txt(595, 140, [P], size: fs(21))
  ln((620, 150), (620, 385), col: gray, t: 2.8pt)
  ln((620, 385), (860, 385), col: gray, t: 2.8pt)
  txt(830, 392, [Q], size: fs(21))
  ln((620, 160), (820, 300), col: ink, t: 3.4pt)
  ln((620, 370), (800, 230), col: gray, t: 3.0pt)
  ln((620, 160), (740, 345), col: g8, t: 3.0pt, dash: (9pt, 7pt))
  // 阴影
  rect(620, 270, 705, 290, fill: rgb("#c8c8c8"))
  rect(620, 290, 705, 315, fill: rgb("#c8c8c8"))
  rect(705, 270, 715, 292, fill: rgb("#e8e8e8"))
  hatch(705, 715, 270, 292, step: 8)
  pl(((620, 270), (705, 270), (620, 245)), fill: rgb("#c8c8c8"), stroke: (paint: rgb("#c8c8c8"), thickness: 0.6pt), close: true)
  ln((605, 185), (705, 185), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  ln((605, 262), (715, 262), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  ln((605, 290), (715, 290), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  ln((715, 270), (715, 385), col: ink, t: 2.4pt, dash: (6pt, 5pt))
  circle(705, 185, 11, fill: none, stroke: (paint: ink, thickness: 3pt))
  circle(705, 270, 11, fill: none, stroke: (paint: ink, thickness: 3pt))
  txt(550, 176, [WTP#sub[m]], size: fs(21))
  txt(550, 252, [P#sub[c]], size: fs(21))
  txt(550, 282, [P#sub[m]], size: fs(21))
  txt(645, 262, [C], size: fs(21), weight: "bold")
  txt(662, 282, [A], size: fs(21), weight: "bold")
  txt(690, 292, [B], size: fs(21), weight: "bold")
  txt(702, 415, [Q#sub[m]], size: fs(21))
  arr((745, 420), (720, 400), col: ink, t: 2.4pt, scale: 0.45)
  txt(740, 162, [买方垄断行为的影响], size: fs(21), fill: soft, weight: "bold", anchor: "north-west")
  txt(740, 222, [CS 增加：+A−C], size: fs(21), anchor: "north-west")
  txt(740, 254, [PS 减少：−AB], size: fs(21), anchor: "north-west")
  txt(740, 286, [净效应：−BC], size: fs(21), anchor: "north-west")
})
