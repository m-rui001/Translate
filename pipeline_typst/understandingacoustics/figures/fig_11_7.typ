// 图 11.7 斜入射平面波在界面上的反射与透射：波前、波矢与角度关系
#set page(width: 12.5cm, height: 13.3cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 796
#let H = 846
#let u = 12.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let blue = rgb("#2a2a8a")
#let green = rgb("#1e7a3c")
#let red = rgb("#8a1a1a")

// 画一族平行波前线：y = y0 + m*(x - x0)，限制在 y 区间内
#let family(m, y0, ylo, yhi, offs, col, s: 1.2pt, x0: 380) = {
  for b in offs {
    // 求该直线与 y=ylo、y=yhi 的交点（用参数裁剪）
    let pts = ()
    for x in range(100).map(k => k * 8) {
      let y = b + m * (x - x0)
      if y >= ylo and y <= yhi { pts.push(P(x, y)) }
    }
    if pts.len() > 1 { draw.line(..pts, stroke: s + col) }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴：x 轴与 +Z 虚线轴
  draw.line(P(0, 438), P(790, 438), stroke: 1.4pt + ink, mark: (end: "stealth", fill: ink, scale: 0.8))
  draw.content(P(790, 430), anchor: "east", text(size: 11pt)[$+X$])
  draw.line(P(353, 490), P(353, 22), stroke: 1.3pt + ink, dash: "dashed", mark: (end: "stealth", fill: ink, scale: 0.8))
  draw.content(P(353, 16), anchor: "center", text(size: 11pt)[$+Z$])
  // 上半区：入射波前（蓝，浅斜）与反射波前（绿，反向斜）
  family(-0.38, 110, 5, 437, (110, 230, 350, 470, 590, 710), blue, x0: 353)
  family(0.62, 100, 5, 437, (60, 195, 330, 465, 600, 735), green, x0: 353)
  // 下半区：透射波前（红，斜向下）
  family(-0.92, 470, 439, 840, (470, 590, 710, 830, 950, 1070), red, x0: 353)
  // 入射波矢 K_i
  draw.line(P(180, 105), P(255, 300), stroke: 2pt + blue, mark: (end: "stealth", fill: blue, scale: 0.85))
  draw.content(P(168, 85), anchor: "east", text(size: 11pt, fill: blue)[$arrow(K)_i$])
  // 反射波矢 K_r
  draw.line(P(378, 425), P(548, 95), stroke: 2pt + green, mark: (end: "stealth", fill: green, scale: 0.85))
  draw.content(P(555, 85), anchor: "west", text(size: 11pt, fill: green)[$arrow(K)_r$])
  // 透射波矢 K_t
  draw.line(P(356, 452), P(630, 742), stroke: 2pt + red, mark: (end: "stealth", fill: red, scale: 0.85))
  draw.content(P(636, 752), anchor: "west", text(size: 11pt, fill: red)[$arrow(K)_t$])
  // 角度弧与标注
  // θ_i（左侧 x 轴上方）
  draw.line(..(P(200, 438), P(160, 438)), stroke: 1.1pt + ink)
  let a1 = ()
  for k in range(13) {
    let a = 180deg + k * 8.5deg
    a1.push(P(215 + 62 * calc.cos(a), 438 + 62 * calc.sin(a)))
  }
  draw.line(..a1, stroke: 1.1pt + blue)
  draw.content(P(245, 400), anchor: "center", text(size: 10pt, fill: blue)[$theta_i$])
  // θ_i（z 轴附近）
  let a2 = ()
  for k in range(12) {
    let a = 180deg + k * 5.5deg
    a2.push(P(350 + 75 * calc.cos(a), 385 + 75 * calc.sin(a)))
  }
  draw.line(..a2, stroke: 1.1pt + blue)
  draw.content(P(310, 330), anchor: "center", text(size: 10pt, fill: blue)[$theta_i$])
  // θ_r（红）
  let a3 = ()
  for k in range(12) {
    let a = 45deg - k * 6deg
    a3.push(P(350 + 92 * calc.cos(a), 360 + 92 * calc.sin(a)))
  }
  draw.line(..a3, stroke: 1.1pt + red)
  draw.content(P(392, 300), anchor: "center", text(size: 10pt, fill: red)[$theta_r$])
  // θ_t（z 轴下方，红）
  let a4 = ()
  for k in range(12) {
    let a = -90deg + k * 5deg
    a4.push(P(352 + 95 * calc.cos(a), 452 + 95 * calc.sin(a)))
  }
  draw.line(..a4, stroke: 1.1pt + red)
  draw.content(P(395, 520), anchor: "center", text(size: 10pt, fill: red)[$theta_t$])
  // 右侧 θ_i 与 θ_t
  draw.line(..(P(545, 438), P(598, 438)), stroke: 1.3pt + ink)
  let a5 = ()
  for k in range(11) {
    let a = 180deg + k * 6deg
    a5.push(P(548 + 58 * calc.cos(a), 438 + 58 * calc.sin(a)))
  }
  draw.line(..a5, stroke: 1.1pt + red)
  draw.content(P(600, 482), anchor: "center", text(size: 10pt, fill: red)[$theta_t$])
  // λ_i、λ_t、λ_trace 标注
  draw.line(P(585, 185), P(625, 255), stroke: 1.1pt + ink, mark: (start: "stealth", end: "stealth", fill: ink, scale: 0.7))
  draw.content(P(640, 205), anchor: "west", text(size: 10pt)[$lambda_i$])
  draw.line(P(258, 700), P(350, 645), stroke: 1.1pt + red, mark: (start: "stealth", end: "stealth", fill: red, scale: 0.7))
  draw.content(P(285, 735), anchor: "center", text(size: 10pt, fill: red)[$lambda_t$])
  draw.line(P(90, 488), P(252, 488), stroke: 1.2pt + ink, mark: (start: "stealth", end: "stealth", fill: ink, scale: 0.7))
  draw.content(P(170, 518), anchor: "center", text(size: 10pt)[$lambda_("trace")$])
  // 直角小方块（波前与波矢垂直）
  draw.line(..(P(238, 410), P(250, 392), P(262, 410)), stroke: 1pt + ink)
  draw.line(..(P(596, 470), P(612, 458), P(624, 476)), stroke: 1pt + ink)
})
