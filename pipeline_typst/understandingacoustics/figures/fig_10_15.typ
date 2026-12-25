// 图 10.15 突变截面与分叉管中的入射/反射/透射波
#set page(width: 14cm, height: 4.48cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 796
#let H = 255
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

#let arr(a, b) = draw.line(a, b, stroke: 1.2pt + ink, mark: (end: "stealth", fill: ink, scale: 0.75))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左：截面突然扩大 =====
  // 细管一段 (x 20..200, y 85..170)，粗管一段 (x 200..330, y 45..210)
  draw.line(P(20, 85), P(200, 85), stroke: 1.6pt + ink)
  draw.line(P(20, 170), P(200, 170), stroke: 1.6pt + ink)
  draw.line(P(20, 85), P(20, 170), stroke: 1.6pt + ink)
  draw.line(P(200, 45), P(330, 45), stroke: 1.6pt + ink)
  draw.line(P(200, 210), P(330, 210), stroke: 1.6pt + ink)
  draw.line(P(200, 45), P(200, 85), stroke: 1.6pt + ink)
  draw.line(P(200, 170), P(200, 210), stroke: 1.6pt + ink)
  draw.line(P(330, 45), P(330, 210), stroke: 1.6pt + ink)
  // 入射/反射/透射箭头
  arr(P(60, 110), P(150, 110))
  draw.content(P(105, 97), anchor: "center", text(size: 9pt)[$hat(p)_i, U_i$])
  arr(P(120, 150), P(50, 150))
  draw.content(P(85, 162), anchor: "center", text(size: 9pt)[$hat(p)_r, U_r$])
  arr(P(240, 128), P(315, 128))
  draw.content(P(278, 113), anchor: "center", text(size: 9pt)[$hat(p)_t, U_t$])
  // 截面标注 A_i / A_t
  draw.content(P(110, 205), anchor: "center", text(size: 10pt)[$A_i$])
  draw.content(P(265, 232), anchor: "center", text(size: 10pt)[$A_t$])
  // x=0 轴标记
  draw.content(P(200, 30), anchor: "center", text(size: 9pt)[$x = 0$])
  // ===== 右：分叉（一路分成两路） =====
  draw.line(P(480, 85), P(590, 85), stroke: 1.6pt + ink)
  draw.line(P(480, 170), P(590, 170), stroke: 1.6pt + ink)
  draw.line(P(480, 85), P(480, 170), stroke: 1.6pt + ink)
  // 上支路
  draw.line(P(590, 85), P(720, 45), stroke: 1.6pt + ink)
  draw.line(P(590, 170), P(720, 45), stroke: 1.6pt + ink)
  // 下支路
  draw.line(P(590, 85), P(720, 170), stroke: 1.6pt + ink)
  draw.line(P(590, 170), P(720, 170), stroke: 1.6pt + ink)
  draw.line(P(590, 85), P(590, 170), stroke: 1.6pt + ink)
  draw.line(P(720, 45), P(720, 170), stroke: 1.6pt + ink)
  // 箭头
  arr(P(500, 110), P(570, 110))
  draw.content(P(535, 97), anchor: "center", text(size: 9pt)[$hat(p)_1, U_1$])
  arr(P(640, 100), P(705, 75))
  draw.content(P(665, 60), anchor: "center", text(size: 9pt)[$hat(p)_2, U_2$])
  arr(P(640, 155), P(705, 145))
  draw.content(P(665, 178), anchor: "center", text(size: 9pt)[$hat(p)_3, U_3$])
  draw.content(P(505, 205), anchor: "center", text(size: 10pt)[$A_1$])
  draw.content(P(745, 62), anchor: "center", text(size: 10pt)[$A_2$])
  draw.content(P(745, 175), anchor: "center", text(size: 10pt)[$A_3$])
})
