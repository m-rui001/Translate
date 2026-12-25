// 图 6.4：心理剧舞台的三层结构与楼座（黑白照片的灰阶矢量示意重绘）
// 原图：figures/fig6_4.png（659×940 px，上方为舞台照片，下方附带英文正文；此处仅重绘舞台照片）
// 说明：原图为黑白摄影，以下用灰阶几何图形近似。
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 12
#let PW = 659
#let PH = 400
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: rgb(225, 225, 225), stroke: none)
  // 背景墙与顶部暗区
  draw.rect(P(0, 0), P(PW, 130), fill: rgb(70, 70, 70), stroke: none)
  draw.rect(P(0, 130), P(PW, 260), fill: rgb(115, 115, 115), stroke: none)
  // 墙面上方亮斑
  draw.circle(P(60, 60), radius: (90 * u, 55 * u), fill: rgb(230, 230, 230).transparentize(35%), stroke: none)
  // 右侧楼座/栏杆
  draw.rect(P(430, 70), P(659, 120), fill: rgb(60, 60, 60), stroke: none)
  for k in range(0, 14) {
    draw.line(P(440 + k * 16, 78), P(440 + k * 16, 118), stroke: 1.4pt + rgb(160, 160, 160))
  }
  draw.rect(P(430, 68), P(659, 78), fill: rgb(175, 175, 175), stroke: none)
  draw.rect(P(560, 120), P(640, 150), fill: rgb(195, 195, 195), stroke: 0.8pt + rgb(50, 50, 50))
  // 舞台地面（透视）
  draw.line(P(0, 260), P(PW, 260), P(PW, PH), P(0, PH), close: true, fill: rgb(140, 140, 140), stroke: none)
  // 三层同心圆形舞台（由后向前、由大到小）
  for (cy, rx, ry, col) in ((270, 300, 52, rgb(95, 95, 95)), (286, 260, 48, rgb(155, 155, 155)), (304, 216, 44, rgb(175, 175, 175)), (322, 170, 38, rgb(190, 190, 190))) {
    draw.circle(P(330, cy), radius: (rx * u, ry * u), fill: col, stroke: 1pt + rgb(50, 50, 50))
  }
  // 台阶（前方中央）
  for k in range(0, 4) {
    draw.rect(P(250, 330 + k * 14), P(410, 340 + k * 14), fill: rgb(165 - k * 10, 165 - k * 10, 165 - k * 10), stroke: 0.6pt + rgb(55, 55, 55))
  }
  // 舞台边缘的高光与阴影
  draw.circle(P(330, 264), radius: (290 * u, 44 * u), fill: none, stroke: 2pt + rgb(80, 80, 80).transparentize(35%))
  draw.circle(P(330, 308), radius: (160 * u, 30 * u), fill: white.transparentize(88%), stroke: none)
})
