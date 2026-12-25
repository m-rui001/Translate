// 图：硅氧四面体离子（SiO₄⁴⁻）的立体楔形式
// 原图：figures/p177_2.jpg（273×224 px）
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 9
#let PW = 273
#let PH = 224
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 12pt, lang: "zh", region: "cn")
#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  let si = (133, 120)
  let ot = (134, 24)
  let ol = (51, 166)
  let orr = (226, 143)
  let ob = (181, 201)
  // 普通单键：上（止于 O 标签下方）、左（止于 O 标签右上方）
  draw.line(P(133, 92), P(134, 48), stroke: 4.2pt + black)
  draw.line(P(116, 127), P(65, 160), stroke: 4.2pt + black)
  // 实楔形键：右下
  draw.line(P(141, 129), P(151, 124), P(174, 190), P(163, 194), close: true, fill: black, stroke: none)
  // 虚楔形键：右（由短到长的平行短线）
  for k in range(0, 8) {
    let t = (k + 1) / 9
    let x = 148 + t * (208 - 148)
    let y = 118 + t * (143 - 118)
    let hh = 3 + 12 * t
    draw.line(P(x, y - hh), P(x, y + hh), stroke: 3.2pt + black)
  }
  for (pos, lab) in ((si, [Si]), (ot, [O#super[−]]), (ol, [O#super[−]]), (orr, [O#super[−]]), (ob, [O#super[−]])) {
    draw.content(P(..pos), text(size: 26pt, fill: black, lab), anchor: "center")
  }
})
