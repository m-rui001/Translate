// 图 12.21 传声器声学–力学等效电路：前声源、振膜阻抗 Z_dia、后腔电容 C、流动阻 R_flow 与后声源
#set page(width: 14cm, height: 3.63cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 717
#let H = 186
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 交流源符号（圆 + 正弦）
#let source(cx, cy, r: 24) = {
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: 1.4pt + ink)
  draw.line(..(P(cx - 12, cy), P(cx - 6, cy - 9), P(cx, cy), P(cx + 6, cy + 9), P(cx + 12, cy)), stroke: 1.2pt + ink, smooth: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左侧前声源
  source(90, 100)
  draw.line(P(90, 76), P(90, 40), stroke: 1.4pt + ink)
  draw.line(P(90, 40), P(180, 40), stroke: 1.4pt + ink)
  draw.line(P(90, 124), P(90, 165), stroke: 1.4pt + ink)
  draw.line(P(90, 165), P(635, 165), stroke: 1.4pt + ink)
  draw.content(P(30, 100), anchor: "center", text(size: 12pt)[$hat(p)_"front"$])
  // 箭头与 U_front
  draw.line(P(135, 40), P(175, 40), stroke: 1.4pt + ink, mark: (end: "stealth", fill: ink, scale: 0.75))
  draw.content(P(110, 16), anchor: "center", text(size: 12pt)[$hat(U)_"front"$])
  // 振膜阻抗方框
  draw.rect(P(185, 15), P(295, 65), fill: white, stroke: 1.4pt + ink)
  draw.content(P(240, 40), anchor: "center", text(size: 13pt)[$Z_("dia")$])
  // 后腔节点与电容 C 到地回路
  draw.line(P(295, 40), P(470, 40), stroke: 1.4pt + ink)
  draw.circle(P(385, 40), radius: 4 * u, fill: ink, stroke: none)
  draw.content(P(385, 12), anchor: "center", text(size: 12pt)[$hat(p)_"back"$])
  draw.line(P(385, 40), P(385, 95), stroke: 1.4pt + ink)
  draw.line(P(362, 100), P(408, 100), stroke: 1.8pt + ink)
  draw.line(P(362, 112), P(408, 112), stroke: 1.8pt + ink)
  draw.line(P(385, 112), P(385, 165), stroke: 1.4pt + ink)
  draw.content(P(420, 106), anchor: "west", text(size: 13pt, style: "italic")[C])
  // 流动阻 R_flow（锯齿）
  let zz = ()
  for k in range(9) {
    let x = 430 + k * 8
    zz.push(P(x, 40 + (if calc.rem(k, 2) == 0 { -9 } else { 9 })))
  }
  draw.line(P(420, 40), P(430, 40), stroke: 1.4pt + ink)
  draw.line(..zz, stroke: 1.4pt + ink)
  draw.line(P(494, 40), P(505, 40), stroke: 1.4pt + ink)
  draw.content(P(462, 8), anchor: "center", text(size: 11pt)[$R_("flow")$])
  // U_rear 箭头向左（指向 R_flow）
  draw.line(P(560, 40), P(510, 40), stroke: 1.4pt + ink, mark: (end: "stealth", fill: ink, scale: 0.75))
  draw.content(P(560, 12), anchor: "center", text(size: 12pt)[$hat(U)_"rear"$])
  draw.line(P(560, 40), P(635, 40), stroke: 1.4pt + ink)
  // 右侧后声源
  source(635, 100)
  draw.line(P(635, 76), P(635, 40), stroke: 1.4pt + ink)
  draw.line(P(635, 124), P(635, 165), stroke: 1.4pt + ink)
  draw.content(P(675, 100), anchor: "center", text(size: 12pt)[$hat(p)_"rear"$])
})
