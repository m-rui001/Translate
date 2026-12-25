// =====================================================================
// 图 14.9 —— 调制相位区（Modulated Phase Region）的聚焦几何示意
// 原图：figures/fig_14.9.png（788×351 px）
//   水平轴 z：左端 S₂、右端 F（焦点）；竖直轴 x 过中心 O；两条竖线间距 L
//   两侧弧线带箭头（波前方向），文字 Modulated Phase Region
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 788
#let H = 351
#let u = 15 / W
#set page(width: 15cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "en", region: "us")

#let P(x, y) = (x * u, -y * u)

#let arrow(a, b, stroke: 1.8pt) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke)
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  let hx = b.at(0) - 12 * ux
  let hy = b.at(1) - 12 * uy
  let nx = -uy * 4.5
  let ny = ux * 4.5
  draw.line(P(hx + nx, hy + ny), P(b.at(0), b.at(1)), P(hx - nx, hy - ny), stroke: stroke)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 水平 z 轴
  draw.line(P(25, 182), P(780, 182), stroke: 1.8pt)
  draw.line(P(780, 182), P(764, 176), stroke: 1.8pt)
  draw.line(P(780, 182), P(764, 188), stroke: 1.8pt)
  draw.content(P(777, 170), text(size: 12pt, weight: "bold")[z], anchor: "center")
  // 竖直 x 轴
  draw.line(P(380, 340), P(380, 18), stroke: 1.8pt)
  draw.line(P(380, 18), P(374, 32), stroke: 1.8pt)
  draw.line(P(380, 18), P(386, 32), stroke: 1.8pt)
  draw.content(P(380, 10), text(size: 12pt, weight: "bold")[x], anchor: "center")
  // O 点
  draw.circle(P(380, 182), radius: 4 * u, fill: black, stroke: none)
  draw.content(P(392, 200), text(size: 12pt, weight: "bold")[O], anchor: "west")

  // 两条竖直边（调制相位区边界）
  draw.line(P(348, 35), P(348, 330), stroke: 1.8pt)
  draw.line(P(412, 35), P(412, 330), stroke: 1.8pt)
  // 宽度 L 双箭头
  draw.line(P(348, 300), P(412, 300), stroke: 1.5pt)
  draw.line(P(348, 300), P(360, 295), stroke: 1.4pt)
  draw.line(P(348, 300), P(360, 305), stroke: 1.4pt)
  draw.line(P(412, 300), P(400, 295), stroke: 1.4pt)
  draw.line(P(412, 300), P(400, 305), stroke: 1.4pt)
  draw.content(P(430, 300), text(size: 12pt, weight: "bold")[L], anchor: "west")
  // 边界左侧箭头指向右（进入区域）
  arrow((290, 290), (343, 290))
  arrow((418, 290), (365, 290))

  // 两侧弧线（波前）：左弧在 x≈195，右弧在 x≈570
  let arcL = ()
  let arcR = ()
  for i in range(0, 61) {
    let t = i / 60
    let y = 108 + 148 * t
    // 轻微右凹的弧
    let xl = 192 + 14 * calc.sin(calc.pi * t)
    let xr = 548 - 14 * calc.sin(calc.pi * t)
    arcL.push((xl, y))
    arcR.push((xr, y))
  }
  draw.line(..arcL.map(p => P(p.at(0), p.at(1))), stroke: 1.8pt)
  draw.line(..arcR.map(p => P(p.at(0), p.at(1))), stroke: 1.8pt)
  // 弧上箭头（指向右）
  arrow((197, 132), (246, 115))
  arrow((203, 242), (244, 238))
  arrow((557, 118), (608, 132))
  arrow((553, 238), (598, 244))

  // S2 与 F 点
  draw.circle(P(18, 182), radius: 3.6 * u, fill: black, stroke: none)
  draw.content(P(26, 204), text(size: 12pt, weight: "bold")[S#sub[2]], anchor: "west")
  draw.circle(P(712, 182), radius: 3.6 * u, fill: black, stroke: none)
  draw.content(P(700, 204), text(size: 12pt, weight: "bold")[F], anchor: "east")

  // 文字标注与箭头
  draw.content(P(470, 62), text(size: 11.5pt, weight: "bold")[调制], anchor: "west")
  draw.content(P(470, 86), text(size: 11.5pt, weight: "bold")[相位区], anchor: "west")
  arrow((412, 94), (466, 62))
})
