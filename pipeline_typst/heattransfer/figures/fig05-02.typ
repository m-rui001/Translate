// =====================================================================
// 图 5.2 —— 质量—弹簧—阻尼器二阶系统（与二阶热系统类比）
// 原图：figures/fig05-02.png（773×624 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let Hpx = 624
#let u = W / 773
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(773, 624), fill: white, stroke: none)

  // 天花板（斜线）
  draw.line(P(250, 40), P(560, 40), stroke: 2.2pt)
  for i in range(12) {
    draw.line(P(260 + i * 25, 40), P(275 + i * 25, 20), stroke: 1.2pt)
  }
  // 弹簧（螺旋）
  let sx = 405
  draw.line(P(sx, 40), P(sx, 100), stroke: 2pt)
  for i in range(5) {
    let y = 100 + i * 22
    draw.arc(P(sx, y + 11), radius: 18 * u * 1cm, start: 180deg, stop: 540deg, stroke: 1.8pt)
  }
  draw.line(P(sx, 210), P(sx, 260), stroke: 2pt)
  // 弹簧标注
  draw.content(P(330, 110), text(size: fs(21))[弹性弹簧], anchor: "east")
  draw.content(P(470, 130), text(size: fs(21))[弹簧常数 k(N/m)], anchor: "west")

  // 质量块（梯形）
  draw.line(P(330, 330), P(470, 330), P(500, 420), P(310, 420), close: true, fill: rgb("#d0d0d0"), stroke: 2pt)
  // 质量块内斜线
  for i in range(5) {
    draw.line(P(350 + i * 25, 345), P(340 + i * 25, 405), stroke: 0.9pt)
  }
  draw.content(P(405, 375), text(size: fs(22))[质量], anchor: "center")
  draw.content(P(405, 405), text(size: fs(22))[m(kg)], anchor: "center")

  // 左侧 x 标尺
  draw.line(P(230, 280), P(230, 430), stroke: 2pt)
  draw.line(P(230, 280), P(220, 300), stroke: 2pt)
  draw.line(P(230, 280), P(240, 300), stroke: 2pt)
  for i in range(6) {
    draw.line(P(230, 300 + i * 24), P(205, 300 + i * 24), stroke: 1.4pt)
  }
  draw.content(P(210, 265), text(size: fs(22))[$x$], anchor: "center")

  // 外力箭头（右侧指向质量块）
  draw.line(P(560, 260), P(500, 260), stroke: 3pt)
  draw.line(P(500, 260), P(520, 250), stroke: 3pt)
  draw.line(P(500, 260), P(520, 270), stroke: 3pt)
  draw.content(P(520, 235), text(size: fs(21))[激励函数], anchor: "west")
  draw.content(P(520, 265), text(size: fs(21))[$F = F(t)$ 牛顿], anchor: "west")

  // 阻尼器（下方活塞）
  draw.line(P(405, 420), P(405, 470), stroke: 2.2pt)
  draw.line(P(375, 470), P(435, 470), stroke: 4pt)
  // 缸体
  draw.line(P(365, 470), P(365, 560), stroke: 2.2pt)
  draw.line(P(445, 470), P(445, 560), stroke: 2.2pt)
  draw.line(P(365, 560), P(445, 560), stroke: 2.2pt)
  // 阻尼小波纹
  for i in range(4) {
    draw.line(P(375 + i * 14, 500), P(385 + i * 14, 520), stroke: 1.4pt)
  }
  // 地面
  draw.line(P(320, 560), P(470, 560), stroke: 2pt)
  for i in range(6) {
    draw.line(P(330 + i * 25, 560), P(345 + i * 25, 580), stroke: 1.2pt)
  }
  // 标注
  draw.content(P(330, 500), text(size: fs(21))[黏性], anchor: "east")
  draw.content(P(330, 530), text(size: fs(21))[阻尼器], anchor: "east")
  draw.content(P(490, 515), text(size: fs(21))[阻尼系数 c(N-s/m)], anchor: "west")
})
