// =====================================================================
// 图 4.36 —— 石英谐振器夹具实物照片（黑白照片，灰度矢量示意近似）
// 原图：pipeline_typst/understandingacoustics/figures/fig_4_36.png（543×610 px）
// 顶部竖立支座与多孔圆盘（谐振器封装）、中部层叠压板、底部夹块与螺钉。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 543
#let Hp = 610
#let Wc = 10.5
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "en")

// 灰度块
#let shade(x0, y0, x1, y1, g, stroke: none) = draw.rect(P(x0, y0), P(x1, y1), fill: luma(g), stroke: stroke)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: luma(28%), stroke: none)

  // ---------- 底部浅灰台面 ----------
  draw.line(..(P(0, 490), P(260, 450), P(543, 520), P(543, 610), P(0, 610)), close: true,  fill: luma(72%), stroke: none)
  draw.line(P(0, 560), P(260, 500), P(543, 560), stroke: 1.5pt + luma(50%))

  // ---------- 顶部竖立支座（白/浅灰块面） ----------
  shade(206, 12, 328, 190, 0.90)
  shade(328, 12, 372, 150, 0.72)
  shade(206, 150, 328, 200, 0.80)
  shade(180, 175, 235, 205, 0.90)
  draw.line(P(210, 15), P(210, 190), stroke: 1.2pt + luma(40%))
  draw.line(P(328, 15), P(328, 190), stroke: 1.2pt + luma(35%))
  // 顶部横向螺钉
  draw.line(P(100, 195), P(200, 195), stroke: 2.5pt + luma(60%))

  // ---------- 多孔圆盘（朝右前方） ----------
  draw.circle(P(392, 108), radius: 50 * u, fill: luma(40%), stroke: 2pt + luma(15%))
  draw.circle(P(400, 112), radius: 46 * u, fill: luma(88%), stroke: 2pt + luma(20%))
  // 圆盘上的阵列小孔（5 行错列）
  for row in range(0, 6) {
    for col in range(0, 6) {
      let px = 376 + col * 11 - calc.rem(row, 2) * 5
      let py = 84 + row * 11
      let dx = px - 400
      let dy = py - 112
      if dx * dx + dy * dy < 40 * 40 {
        draw.circle(P(px, py), radius: 2.4 * u, fill: luma(20%), stroke: none)
      }
    }
  }

  // ---------- 中部层叠压板（倾斜的明暗条带） ----------
  draw.line(..(P(20, 230), P(520, 250), P(520, 282), P(105, 268)), close: true,  fill: luma(92%), stroke: 1pt + luma(30%))
  draw.line(..(P(105, 268), P(520, 282), P(510, 315), P(150, 305)), close: true,  fill: luma(30%), stroke: none)
  draw.line(..(P(140, 305), P(510, 315), P(500, 355), P(175, 345)), close: true,  fill: luma(92%), stroke: 1pt + luma(30%))
  draw.line(..(P(175, 345), P(500, 355), P(488, 395), P(195, 385)), close: true,  fill: luma(38%), stroke: none)
  draw.line(..(P(190, 385), P(488, 395), P(475, 425), P(210, 418)), close: true,  fill: luma(85%), stroke: 1pt + luma(30%))
  // 左侧阴影三角
  draw.line(..(P(20, 230), P(105, 268), P(140, 305), P(60, 285)), close: true,  fill: luma(55%), stroke: none)

  // 压板上的小螺钉
  for sx in (240, 300, 355) {
    draw.line(P(sx, 278), P(sx, 292), stroke: 2pt + luma(15%))
  }

  // ---------- 底部夹块与调节螺钉 ----------
  shade(260, 425, 400, 575, 0.32, stroke: 1pt + luma(10%))
  shade(285, 500, 400, 580, 0.42, stroke: 1pt + luma(10%))
  // 球头螺钉
  draw.circle(P(352, 468), radius: 26 * u, fill: luma(55%), stroke: 1.5pt + luma(15%))
  draw.circle(P(345, 462), radius: 10 * u, fill: luma(78%), stroke: none)
  // 两个带螺纹小螺钉
  for sx in (248, 392) {
    draw.line(P(sx, 400), P(sx, 458), stroke: 5pt + luma(65%))
    draw.line(P(sx, 400), P(sx, 458), stroke: 1.2pt + luma(25%))
    draw.line(P(sx - 8, 420), P(sx + 8, 420), stroke: 0.9pt + luma(25%))
    draw.line(P(sx - 8, 436), P(sx + 8, 436), stroke: 0.9pt + luma(25%))
  }
})
