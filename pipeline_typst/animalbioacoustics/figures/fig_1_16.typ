// 图 1.16 早期水下声学测量装置：左为水下钟声源，右为水听器布放（版画矢量示意）
#set page(width: 12.5cm, height: 9.78cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.2pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 854
#let H = 668
#let u = 12.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(55)
#let water = rgb("#d8dadc")
#let sky = rgb("#f4f4f2")
#let ell(cx, cy, rx, ry, fill: white, stroke: 0.7pt + ink) = {
  let pts = range(36).map(i => {
    let a = i * 10deg
    P(cx + calc.cos(a) * rx, cy + calc.sin(a) * ry)
  })
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 两幅版画的边框
  draw.rect(P(8, 6), P(418, 660), fill: sky, stroke: 0.7pt + ink)
  draw.rect(P(430, 6), P(846, 660), fill: sky, stroke: 0.7pt + ink)
  // 水面线（两幅图均约在 y=238）
  let sea = (x0, x1) => {
    draw.rect(P(x0, 238), P(x1, 655), fill: water, stroke: none)
    for i in range(26) {
      let y = 252 + i * 15.5
      draw.line(P(x0, y), P(x1, y + (calc.rem(i, 2)) * 2), stroke: 0.35pt + luma(175))
    }
    draw.line(P(x0, 238), P(x1, 238), stroke: 0.9pt + ink)
  }
  sea(9, 417)
  sea(431, 845)

  // ---------- 左图：小船 + 水下钟 ----------
  // 船体
  draw.line(..(P(15, 190), P(260, 185), P(245, 232), P(35, 232)), close: true, fill: luma(225), stroke: 0.9pt + ink)
  draw.line(P(15, 200), P(255, 196), stroke: 0.5pt + ink)
  // 划船者（深色剪影）
  draw.circle(P(148, 92), radius: 17 * u, fill: luma(85), stroke: 0.7pt + ink)
  draw.line(..(P(120, 158), P(118, 108), P(150, 100), P(172, 125), P(160, 158)), close: true, fill: luma(70), stroke: 0.6pt + ink)
  draw.line(P(130, 140), P(100, 175), stroke: 1.1pt + ink)
  // 支架与绞盘
  draw.line(P(40, 150), P(185, 150), stroke: 1.2pt + ink)
  draw.circle(P(188, 126), radius: 14 * u, fill: white, stroke: 0.8pt + ink)
  draw.circle(P(222, 118), radius: 16 * u, fill: white, stroke: 0.8pt + ink)
  draw.line(P(188, 140), P(250, 155), stroke: 1.0pt + ink)
  draw.line(P(250, 150), P(250, 178), stroke: 1.2pt + ink)
  // 悬吊杆、链条与钟
  draw.line(P(240, 150), P(240, 420), stroke: 0.8pt + ink)
  draw.line(P(275, 178), P(275, 470), stroke: 0.8pt + ink)
  draw.line(P(275, 330), P(275, 355), stroke: 0.7pt + ink)
  draw.line(P(275, 420), P(275, 500), stroke: (paint: luma(55), thickness: 0.6pt, dash: "dashed"))
  // 钟体
  draw.line(..(P(250, 562), P(265, 520), P(285, 520), P(300, 562)), close: true, fill: luma(120), stroke: 0.8pt + ink)
  draw.line(P(240, 562), P(310, 562), stroke: 1.2pt + ink)
  draw.circle(P(275, 512), radius: 6 * u, fill: luma(160), stroke: 0.7pt + ink)
  // 另一根测量杆
  draw.line(P(48, 148), P(48, 520), stroke: 0.9pt + ink)
  draw.rect(P(32, 505), P(66, 524), fill: luma(190), stroke: 0.7pt + ink)

  // ---------- 右图：水听器 ----------
  // 船体与划船者
  draw.line(..(P(470, 188), P(700, 180), P(680, 232), P(500, 232)), close: true, fill: luma(225), stroke: 0.9pt + ink)
  draw.circle(P(628, 110), radius: 20 * u, fill: luma(85), stroke: 0.7pt + ink)
  draw.line(..(P(590, 176), P(600, 126), P(640, 120), P(660, 150), P(642, 178)), close: true, fill: luma(75), stroke: 0.6pt + ink)
  draw.line(P(645, 150), P(690, 170), stroke: 1.1pt + ink)
  // 船桨
  draw.line(P(470, 135), P(560, 160), stroke: 1.2pt + ink)
  ell(462, 132, 22, 6)
  // 垂直测量杆
  draw.line(P(625, 190), P(625, 520), stroke: 2.0pt + luma(110))
  draw.line(P(610, 190), P(640, 190), stroke: 1.5pt + ink)
  // 水下听音盘
  ell(605, 465, 16, 32, stroke: 1.1pt + ink)
  // 深度计/重锤
  draw.line(P(625, 520), P(625, 548), stroke: 0.9pt + ink)
  draw.rect(P(616, 548), P(634, 580), fill: luma(140), stroke: 0.8pt + ink)
  // 两图底部版画作者签名（示意短线）
  draw.line(P(330, 640), P(398, 640), stroke: 0.4pt + ink)
  draw.line(P(738, 640), P(806, 640), stroke: 0.4pt + ink)
})
