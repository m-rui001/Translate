// 图 11.1 声波在刚性壁面上的入射（蓝）与反射（红）示意（自由手绘风格）
#set page(width: 14cm, height: 5.95cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1120
#let H = 476
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)
#let blue = rgb("#2f55b8")
#let red = rgb("#c23a3a")

// 竖直略弯的波前弧线（手绘感：中点略偏移）
#let front(x, y0, y1, bend: 8) = {
  let pts = ()
  for k in range(13) {
    let t = k / 12
    let y = y0 + (y1 - y0) * t
    let dx = bend * calc.sin(calc.pi * t)
    pts.push(P(x + dx, y))
  }
  draw.line(..pts, stroke: 1.3pt + blue, smooth: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左侧说话的人（手绘线条） =====
  // 头部
  let head = ()
  for k in range(40) {
    let a = k * 9deg
    head.push(P(92 + 46 * calc.cos(a), 185 + 50 * calc.sin(a)))
  }
  draw.line(..head, close: true, stroke: 1.6pt + ink)
  draw.circle(P(112, 170), radius: 4 * u, fill: ink, stroke: none)
  // 张开的嘴
  draw.line(..(P(130, 196), P(145, 188), P(150, 200), P(140, 212), P(130, 206)), close: true, stroke: 1.4pt + ink)
  // 颈部、身体、手臂与腿
  draw.line(P(88, 235), P(80, 310), stroke: 1.6pt + ink)
  draw.line(..(P(80, 310), P(60, 380), P(40, 435)), stroke: 1.6pt + ink)
  draw.line(..(P(80, 310), P(105, 385), P(115, 440)), stroke: 1.6pt + ink)
  draw.line(..(P(72, 280), P(45, 320), P(30, 370)), stroke: 1.6pt + ink)
  // 嘴前声波（4 条蓝色小弧）
  for k in range(4) {
    let r = 35 + k * 22
    let a0 = -28deg
    let a1 = 28deg
    let pts = ()
    for j in range(11) {
      let a = a0 + (a1 - a0) * j / 10
      pts.push(P(160 + r * calc.cos(a), 205 + r * calc.sin(a)))
    }
    draw.line(..pts, stroke: 1.4pt + blue, smooth: true)
  }
  // ===== 入射波前（蓝）与箭头 =====
  for k in range(7) {
    front(470 + k * 30, 95, 405, bend: 10)
  }
  // 入射方向箭头与波矢标记
  draw.line(P(425, 245), P(640, 245), stroke: 1.6pt + blue, mark: (end: "stealth", fill: blue, scale: 0.8))
  draw.line(P(600, 175), P(600, 160), stroke: 1.6pt + blue)
  draw.line(P(600, 160), P(585, 130), stroke: 1.6pt + blue)
  draw.line(P(600, 160), P(615, 130), stroke: 1.6pt + blue)
  draw.content(P(640, 185), anchor: "center", text(size: 12pt, fill: blue)[$arrow(k)_i$])
  // ===== 刚性壁面（粗竖线 + 斜线阴影） =====
  draw.line(P(1018, 45), P(1018, 440), stroke: 3.2pt + ink)
  for k in range(15) {
    let y = 55 + k * 27
    draw.line(P(1018, y), P(1048, y - 20), stroke: 1.4pt + ink)
  }
  // ===== 反射波前（红）与箭头 =====
  for k in range(7) {
    draw.line(P(800 + k * 30, 110), P(800 + k * 30, 390), stroke: 1.4pt + red)
  }
  draw.line(P(930, 245), P(690, 245), stroke: 1.6pt + red, mark: (end: "stealth", fill: red, scale: 0.8))
  draw.line(P(755, 180), P(755, 165), stroke: 1.6pt + red)
  draw.line(P(755, 165), P(740, 135), stroke: 1.6pt + red)
  draw.line(P(755, 165), P(770, 135), stroke: 1.6pt + red)
  draw.content(P(700, 195), anchor: "center", text(size: 12pt, fill: red)[$arrow(k)_r$])
  // 壁后虚线波前（红色虚线）
  for k in range(4) {
    draw.line(P(1058 + k * 16, 120), P(1058 + k * 16, 380), stroke: 1.2pt + red, dash: "dashed")
  }
})
