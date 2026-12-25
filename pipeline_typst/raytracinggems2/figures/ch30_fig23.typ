// ============================================================
// 图 30-23：投影光子方向与表面法向（849×260 像素）
// 灰色倾斜平面（投影方向）、红色虚线方块（Photon Direction）、
// 黄色圆点（Projected Photon Direction on Surface）、黑色竖直法向。
// ============================================================
#set page(width: 849pt, height: 260pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 13pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let lblue = rgb(210, 225, 245)
#let blue = rgb(110, 135, 190)
#let yellow = rgb(245, 225, 100)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 260), fill: white, stroke: none)

  // 蓝色倾斜平面
  draw.line(..(P(170, 166), P(730, 166), P(766, 232), P(206, 232)), close: true, fill: lblue, stroke: 1.6pt + blue)
  // 红色光子方向方块
  draw.line(..(P(420, 96), P(442, 84), P(464, 108), P(442, 122)), close: true, fill: rgb(250, 190, 180), stroke: 1.4pt + rgb(230, 130, 110))
  // 黄色圆点（投影方向）
  draw.circle(P(468, 190), radius: 9, fill: yellow, stroke: 1pt + rgb(180, 150, 30))
  // 黑色竖直法向
  draw.line(P(476, 190), P(476, 62), stroke: 1.8pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  // 绿色虚线（光子方向）
  draw.line(P(456, 56), P(576, 116), stroke: (paint: rgb(120, 160, 80), thickness: 1.4pt, dash: "dashed"))
  // 黑色水平辅助线
  draw.line(P(250, 190), P(560, 190), stroke: (paint: rgb(100, 100, 100), thickness: 1pt, dash: "dashed"))
  // 标注
  draw.content(P(220, 100), anchor: "west", text(size: 13pt)[光子方向])
  draw.content(P(498, 66), anchor: "west", text(size: 13pt)[表面法线])
  draw.content(P(484, 224), anchor: "west", text(size: 13pt)[光子方向在表面上的投影])

  draw.line(P(14, 242), P(836, 242), stroke: 4pt + rgb(0, 71, 49))
})
