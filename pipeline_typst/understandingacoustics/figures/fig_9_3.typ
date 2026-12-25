// =====================================================================
// 图 9.3 —— 长方体声学材料：入射/透射声强、截面积 A 与厚度 L
// 原图：pipeline_typst/understandingacoustics/figures/fig_9_3.png（796×285 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 796
#let Hp = 285
#let Wc = 13
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en")

#let ink = luma(20)

// 大箭头（水平）
#let harrow(x0, x1, y, w: 16) = {
  let xm = if x1 > x0 { x1 - w } else { x1 + w }
  draw.line(P(x0, y), P(xm, y), stroke: 2.4pt + ink)
  draw.line(P(xm, y), P(x1, y), stroke: 1.0pt + ink)
  draw.line(P(x1, y), P(xm + (if x1 > x0 { -2 } else { 2 }), y - w), stroke: 2.4pt + ink)
  draw.line(P(x1, y), P(xm + (if x1 > x0 { -2 } else { 2 }), y + w), stroke: 2.4pt + ink)
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 3D 长方体（浅灰）
  draw.line(P(150, 82), P(560, 82), P(560, 204), P(150, 204), close: true, stroke: 1.0pt + ink, fill: luma(225))
  draw.line(P(150, 82), P(188, 52), P(598, 52), P(560, 82), stroke: 1.0pt + ink)
  draw.line(P(598, 52), P(598, 174), P(560, 204), stroke: 1.0pt + ink)

  // 入射箭头
  draw.line(P(18, 146), P(146, 146), stroke: 2.2pt + ink)
  draw.line(P(146, 146), P(122, 130), stroke: 2.2pt + ink)
  draw.line(P(146, 146), P(122, 162), stroke: 2.2pt + ink)
  draw.content(P(76, 128), text(size: 13pt)[$I_"in"$], anchor: "center")
  draw.content(P(118, 184), text(size: 13pt)[$V_"in"$], anchor: "center")

  // 透射箭头
  draw.line(P(566, 146), P(706, 146), stroke: 2.2pt + ink)
  draw.line(P(706, 146), P(682, 130), stroke: 2.2pt + ink)
  draw.line(P(706, 146), P(682, 162), stroke: 2.2pt + ink)
  draw.content(P(642, 128), text(size: 13pt)[$I_"out"$], anchor: "center")
  draw.content(P(642, 184), text(size: 13pt)[$V_"out"$], anchor: "center")

  // 面积 A 标注（右侧面）
  draw.content(P(648, 104), text(size: 14pt, style: "italic")[A], anchor: "center")

  // 厚度 L 标注（底部）
  draw.line(P(150, 204), P(150, 274), stroke: 0.8pt + ink)
  draw.line(P(560, 204), P(560, 274), stroke: 0.8pt + ink)
  draw.line(P(150, 254), P(330, 254), stroke: 0.8pt + ink)
  draw.line(P(390, 254), P(560, 254), stroke: 0.8pt + ink)
  draw.line(P(150, 254), P(170, 244), stroke: 0.8pt + ink)
  draw.line(P(150, 254), P(170, 264), stroke: 0.8pt + ink)
  draw.line(P(560, 254), P(540, 244), stroke: 0.8pt + ink)
  draw.line(P(560, 254), P(540, 264), stroke: 0.8pt + ink)
  draw.content(P(360, 250), text(size: 14pt, style: "italic")[L], anchor: "center")
})
