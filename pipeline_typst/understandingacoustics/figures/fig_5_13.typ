// =====================================================================
// 图 5.13 —— 电磁铁/磁致伸缩测量装置实验照片（灰度矢量示意近似）
// 原图：pipeline_typst/understandingacoustics/figures/fig_5_13.png（543×511 px）
// 两大型磁极（前左浅灰、后右深色）之间夹持试件杆；上方有支架与夹具。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 543
#let Hp = 511
#let Wc = 11
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "en")

// 灰度块
#let shade(x0, y0, x1, y1, g, stroke: none) = draw.rect(P(x0, y0), P(x1, y1), fill: luma(g), stroke: stroke)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: luma(92%), stroke: none)

  // ---------- 右上背景暗区 ----------
  draw.line(..(P(380, 0), P(543, 0), P(543, 360), P(430, 340)), close: true, fill: luma(38%), stroke: none)
  // 台面（右下）
  draw.line(..(P(80, 420), P(543, 400), P(543, 511), P(40, 511)), close: true, fill: luma(62%), stroke: none)
  draw.line(P(100, 470), P(543, 430), stroke: 1.2pt + luma(35%))

  // ---------- 左侧立杆与横梁 ----------
  shade(14, 0, 42, 511, 0.55, stroke: 1pt + luma(25%))
  shade(0, 26, 500, 46, 0.35, stroke: 1pt + luma(15%))
  // 底座
  shade(0, 430, 110, 470, 0.25, stroke: 1pt + luma(10%))
  draw.circle(P(55, 465), radius: 14 * u, fill: luma(40%), stroke: 1pt + luma(15%))

  // ---------- 右侧立杆 ----------
  shade(514, 60, 536, 420, 0.45, stroke: 1pt + luma(25%))

  // ---------- 前左磁极（浅灰、有斑点） ----------
  draw.circle(P(190, 438), radius: 66 * u, fill: luma(68%), stroke: 2pt + luma(20%))
  draw.circle(P(190, 438), radius: 44 * u, fill: luma(78%), stroke: none)
  // 磁极圆柱弧面（从左上弯到底部）
  let body = ()
  for i in range(0, 15) {
    let a = calc.pi * 1.0 + calc.pi * 0.55 * i / 14
    body.push(P(205 + 92 * calc.cos(a), 330 + 120 * calc.sin(a)))
  }
  draw.line(..body, stroke: 3pt + luma(55%), smooth: true)
  // 斑点
  let spots = ((140, 405), (160, 425), (180, 420), (205, 450), (225, 470), (155, 460), (195, 475), (240, 420), (212, 405), (170, 390))
  for (sx, sy) in spots {
    draw.circle(P(sx, sy), radius: 5 * u, fill: luma(25%), stroke: none)
  }

  // ---------- 后右磁极（深色、带高光） ----------
  draw.circle(P(472, 300), radius: 52 * u, fill: luma(25%), stroke: 2pt + luma(10%))
  draw.circle(P(460, 285), radius: 34 * u, fill: luma(38%), stroke: none)
  draw.circle(P(404, 292), radius: 46 * u, fill: luma(30%), stroke: 2pt + luma(12%))
  draw.circle(P(394, 282), radius: 26 * u, fill: luma(45%), stroke: none)
  for (sx, sy) in ((445, 260), (470, 275), (485, 300), (455, 318), (428, 305), (478, 330)) {
    draw.circle(P(sx, sy), radius: 5 * u, fill: luma(75%), stroke: none)
  }

  // ---------- 试件杆（斜置，带线圈环） ----------
  draw.line(P(225, 398), P(472, 262), stroke: 5pt + luma(22%))
  draw.line(P(228, 394), P(472, 258), stroke: 1.5pt + luma(70%))
  // 线圈圆环（沿杆的三个环）
  for (cx, cy, r) in ((300, 330, 22), (355, 300, 20), (410, 285, 20)) {
    draw.circle(P(cx, cy), radius: r * u, stroke: 2pt + luma(18%), fill: none)
  }

  // ---------- 中央支架与夹具 ----------
  shade(270, 80, 286, 380, 0.55, stroke: 1pt + luma(25%))
  // 横向夹臂
  shade(230, 190, 360, 202, 0.65, stroke: 1pt + luma(25%))
  shade(255, 228, 355, 240, 0.60, stroke: 1pt + luma(25%))
  // 顶部圆形调节轮
  draw.circle(P(335, 110), radius: 20 * u, fill: luma(72%), stroke: 1.5pt + luma(25%))
  draw.circle(P(335, 110), radius: 7 * u, fill: luma(40%), stroke: none)
  // 竖直杆件
  shade(300, 30, 320, 120, 0.68, stroke: 1pt + luma(25%))
  shade(360, 120, 372, 210, 0.45, stroke: 1pt + luma(20%))
  // 小旋钮
  draw.circle(P(300, 180), radius: 12 * u, fill: luma(55%), stroke: 1pt + luma(20%))

  // ---------- 黑色电缆（两条弯曲线） ----------
  let c1 = ()
  for i in range(0, 13) {
    let t = i / 12
    c1.push(P(95 + 170 * t, 60 + 330 * t * t + 60 * calc.sin(calc.pi * t)))
  }
  draw.line(..c1, stroke: 3pt + luma(15%), smooth: true)
  let c2 = ()
  for i in range(0, 13) {
    let t = i / 12
    c2.push(P(60 + 120 * t, 30 + 40 * calc.sin(calc.pi * t) + 380 * t))
  }
  draw.line(..c2, stroke: 2.5pt + luma(15%), smooth: true)
})
