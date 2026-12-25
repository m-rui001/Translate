// 手绘风轮盘赌插图：红黑数字格与中心转轴（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 8cm, height: 7.91cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 8.0 / 709
#let c = (354, 350)
#let pol(r, deg) = (c.at(0) + r * calc.cos(deg * calc.pi / 180), c.at(1) + r * calc.sin(deg * calc.pi / 180))
#context canvas({
  bg(u, 709, 701)
  draw.rect((0, 0), (8, -7.91), fill: rgb("#4A7650"), stroke: none)
  // 外圈与木框
  draw.circle(P(u, c.at(0), c.at(1)), radius: 330 * u, fill: rgb("#2B1E16"), stroke: 8pt + rgb("#1A120D"))
  draw.circle(P(u, c.at(0), c.at(1)), radius: 285 * u, fill: rgb("#E7D7B0"), stroke: 4pt + rgb("#6B5A3C"))
  draw.circle(P(u, c.at(0), c.at(1)), radius: 248 * u, fill: rgb("#C9B48A"), stroke: 3pt + rgb("#5A4428"))
  // 32 个数字口袋：红/黑交替，0 为绿
  let order = ("0", "32", "15", "19", "4", "21", "2", "25", "17", "34", "6", "27", "13", "36", "11", "30", "8", "23", "10", "5", "24", "16", "33", "1", "20", "14", "31", "9", "22", "18", "29", "7", "28", "12", "35", "3", "26")
  let n = order.len()
  for i in range(n) {
    let a0 = i * 360 / n; let a1 = (i + 0.82) * 360 / n
    let p0 = pol(258, a0); let p1 = pol(258, a1); let p2 = pol(196, a1); let p3 = pol(196, a0)
    let col = if i == 0 { rgb("#2E8B57") } else if calc.rem(i, 2) == 1 { rgb("#B22222") } else { rgb("#151515") }
    draw.line(P(u, p0.at(0), p0.at(1)), P(u, p1.at(0), p1.at(1)), P(u, p2.at(0), p2.at(1)), P(u, p3.at(0), p3.at(1)), close: true, fill: col, stroke: 0.6pt + rgb("#D8C8A0"))
    // 数字沿径向摆放
    let am = (a0 + a1) / 2
    let pp = pol(227, am)
    let rot = if am > 90 and am < 270 { am + 180 } else { am }
    txt(u, pp.at(0), pp.at(1), order.at(i), size: 11pt, fill: rgb("#F5EFE0"))
  }
  // 内圈浅色盘面
  draw.circle(P(u, c.at(0), c.at(1)), radius: 180 * u, fill: rgb("#E4D8B8"), stroke: 4pt + rgb("#8A6B3C"))
  draw.circle(P(u, c.at(0), c.at(1)), radius: 140 * u, fill: rgb("#C9A45C"), stroke: 6pt + rgb("#6E4A22"))
  // 黄色转轴与四条花瓣状辐条
  for ang in (20deg, 110deg, 200deg, 290deg) {
    let p = pol(78, ang / 1deg)
    draw.circle(P(u, p.at(0), p.at(1)), radius: 30 * u, fill: rgb("#E8D24A"), stroke: 4pt + rgb("#3A2A12"))
    ln(u, c.at(0), c.at(1), p.at(0), p.at(1), stroke: 14pt + rgb("#F2E06A"))
  }
  draw.circle(P(u, c.at(0), c.at(1)), radius: 36 * u, fill: rgb("#F2E06A"), stroke: 6pt + rgb("#4A3414"))
  draw.circle(P(u, c.at(0), c.at(1)), radius: 12 * u, fill: rgb("#7A5A22"), stroke: 2pt + rgb("#3A2A12"))
})
