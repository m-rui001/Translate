// 图 10.2 白鲸（Delphinapterus leucas）听力图（左）与白鲸照片（右，矢量示意近似）
#set page(width: 14.443cm, height: 6.398cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1140
#let H = 485
#let u = 14 / W
#let P(x, y) = ((x + 18) * u, -(y + 18) * u)
#let ink = luma(20)
#let blue = rgb("#2a4fa8")
#let red = rgb("#c93020")
#let grey = luma(110)

// 白鲸剪影
#let beluga(cx, cy, s: 1.0, flip: false) = {
  let d = if flip { -1 } else { 1 }
  let body = ()
  for i in range(32) {
    let a = i * 11.25deg
    body.push(P(cx + calc.cos(a) * 80 * s * d, cy + calc.sin(a) * 34 * s))
  }
  draw.line(..body, close: true, fill: rgb("#9ad0e0"), stroke: 0.8pt + rgb("#3a7a90"))
  // 头（额隆）
  draw.circle(P(cx + 78 * s * d, cy - 4 * s), radius: 30 * s * u, fill: rgb("#a8d8e8"), stroke: 0.8pt + rgb("#3a7a90"))
  // 吻
  draw.line(P(cx + 102 * s * d, cy + 6 * s), P(cx + 124 * s * d, cy + 10 * s), stroke: 3pt + rgb("#8ac0d0"))
  // 眼
  draw.circle(P(cx + 88 * s * d, cy - 4 * s), radius: 3 * s * u, fill: ink, stroke: none)
  // 胸鳍
  draw.line(..(P(cx + 22 * s * d, cy + 22 * s), P(cx - 18 * s * d, cy + 62 * s), P(cx + 12 * s * d, cy + 44 * s)), close: true, fill: rgb("#8ac8d8"), stroke: 0.6pt + rgb("#3a7a90"))
  // 尾鳍
  draw.line(..(P(cx - 76 * s * d, cy), P(cx - 108 * s * d, cy - 14 * s), P(cx - 98 * s * d, cy), P(cx - 108 * s * d, cy + 14 * s)), close: true, fill: rgb("#8ac8d8"), stroke: 0.7pt + rgb("#3a7a90"))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 左：听力图 =====
  let x0 = 110
  let x1 = 560
  let y0 = 24
  let y1 = 430
  // 对数频率 0.01..200 kHz；纵轴 30..130 dB
  let fx(f) = x0 + (calc.log(f, base: 10) - calc.log(0.01, base: 10)) / (calc.log(200, base: 10) - calc.log(0.01, base: 10)) * (x1 - x0)
  let fy(v) = y1 - (v - 30) / 100 * (y1 - y0)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 1.0pt + ink)
  // 刻度
  for f in (0.01, 0.1, 1, 10, 100) {
    let x = fx(f)
    draw.line(P(x, y1), P(x, y1 + 6), stroke: 0.8pt + ink)
    draw.line(P(x, y0), P(x, y0 + 5), stroke: 0.6pt + ink)
    draw.content(P(x, y1 + 20), anchor: "center", text(size: 12pt, fill: ink)[#f])
  }
  draw.content(P((x0 + x1) / 2, y1 + 46), anchor: "center", text(size: 14pt, fill: ink)[频率（kHz）])
  for v in range(30, 131).map(i => 30 + i * 10) {
    if v <= 130 {
      draw.line(P(x0, fy(v)), P(x1, fy(v)), stroke: 0.25pt + luma(225))
      draw.line(P(x0 - 6, fy(v)), P(x0, fy(v)), stroke: 0.7pt + ink)
      draw.content(P(x0 - 10, fy(v)), anchor: "east", text(size: 11pt, fill: ink)[#v])
    }
  }
  draw.content(P(40, (y0 + y1) / 2), anchor: "center", text(size: 13pt, fill: ink, rotate(-90deg, reflow: true)[dB re 1 µPa]))
  // 水平虚线（95 dB）
  draw.line(P(x0, fy(95)), P(x1, fy(95)), stroke: (paint: ink, thickness: 1.2pt, dash: (8pt, 6pt)))
  // 1988 data（蓝圆点折线）
  let d88 = ((0.12, 121), (0.2, 119), (0.35, 108), (0.8, 101), (1.8, 101), (3.6, 77), (5.6, 66), (9, 58))
  draw.line(..d88.map(((f, v)) => P(fx(f), fy(v))), stroke: 1.8pt + blue)
  for (f, v) in d88 { draw.circle(P(fx(f), fy(v)), radius: 7 * u, fill: blue, stroke: 1.0pt + ink) }
  // 1978 data（红倒三角折线）
  let d78 = ((0.9, 100), (2.2, 85), (4.2, 70), (8.5, 60), (22, 50), (33, 37), (37, 42), (45, 32), (55, 39), (66, 47), (78, 37), (88, 44), (98, 57), (108, 62), (120, 65), (135, 115))
  draw.line(..d78.map(((f, v)) => P(fx(f), fy(v))), stroke: 1.8pt + red)
  for (f, v) in d78 {
    let x = fx(f)
    let y = fy(v)
    draw.line(..(P(x, y + 7), P(x - 7, y - 5), P(x + 7, y - 5)), close: true, fill: red, stroke: 0.8pt + ink)
  }
  // ambient noise（灰方块点线）
  let dn = ((0.07, 82), (0.11, 82), (0.16, 83), (0.22, 82), (0.3, 80), (0.4, 73), (0.5, 80), (0.6, 79), (0.75, 83), (1.05, 82), (1.5, 79), (2.0, 76), (2.7, 70), (3.5, 60), (4.5, 57), (6, 52))
  draw.line(..dn.map(((f, v)) => P(fx(f), fy(v))), stroke: 1.2pt + grey)
  for (f, v) in dn { draw.rect(P(fx(f) - 4, fy(v) - 4), P(fx(f) + 4, fy(v) + 4), fill: grey, stroke: 0.7pt + ink) }
  // 箭头指向 37 kHz
  draw.line(P(fx(22), fy(40)), P(fx(32), fy(38)), stroke: 1.4pt + ink)
  draw.line(..(P(fx(32), fy(38)), P(fx(27), fy(43)), P(fx(29), fy(33))), close: true, fill: ink, stroke: none)
  // 图例
  draw.circle(P(200, 342), radius: 7 * u, fill: blue, stroke: 1.0pt + ink)
  draw.content(P(216, 342), anchor: "west", text(size: 11pt, fill: ink)[1988 年数据])
  draw.line(..(P(200, 367), P(193, 380), P(207, 380)), close: true, fill: red, stroke: 0.8pt + ink)
  draw.content(P(216, 367), anchor: "west", text(size: 11pt, fill: ink)[1978 年数据])
  draw.rect(P(194, 392), P(206, 404), fill: grey, stroke: 0.7pt + ink)
  draw.content(P(216, 398), anchor: "west", text(size: 11pt, fill: ink)[环境噪声])

  // ===== 右：白鲸照片（矢量示意） =====
  draw.rect(P(600, 6), P(1134, 478), fill: rgb("#1a5a80"), stroke: none)
  // 水下光斑渐变（几条浅蓝带）
  for i in range(6) {
    draw.rect(P(600, 300 + i * 24), P(1134, 420 + i * 18), fill: rgb("#2a7aa0").transparentize(60%), stroke: none)
  }
  // 两只白鲸
  beluga(760, 150, s: 1.25, flip: true)
  beluga(1000, 300, s: 1.55, flip: false)
  // 气泡/微光
  for i in range(18) {
    draw.circle(P(660 + calc.rem(i * 43, 440), 40 + calc.rem(i * 67, 400)), radius: 2.2 * u, fill: rgb("#b8e0f0").transparentize(40%), stroke: none)
  }
})
