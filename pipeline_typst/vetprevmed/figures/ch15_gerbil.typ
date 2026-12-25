// =====================================================================
// 图 ch15_gerbil —— 沙鼠（照片）简化矢量插画：奶油色、长尾、大耳
// 原图：ch15_gerbil.png（300 × 150 px，无文字）
// =====================================================================
#set page(width: 8cm, height: 4cm, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 8 / 300
#let P(x, y) = (x * u, -y * u)

// 配色
#let body-col = rgb("#e9dcc8")
#let body-shade = rgb("#d6c3a8")
#let body-light = rgb("#f4ecdf")
#let ear-pink = rgb("#e0a8a0")
#let nose-pink = rgb("#d98f88")
#let foot-pink = rgb("#e0a8a0")
#let eye = rgb("#1a1412")
#let tail-col = rgb("#b09070")
#let tail-dark = rgb("#8f6f50")

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(300, 150), fill: white, stroke: none)

  // 尾巴（向左延伸，细长）
  draw.catmull(P(126, 110), P(84, 96), P(46, 84), P(24, 82), P(10, 70), P(14, 66), P(30, 74), P(52, 76), P(92, 88), P(128, 98), close: true, fill: tail-col, stroke: none)
  draw.catmull(P(126, 110), P(84, 100), P(46, 88), P(24, 86), P(12, 76), stroke: (paint: tail-dark, thickness: 2.0pt))

  // 身体（圆润，朝右）
  draw.catmull(P(132, 92), P(136, 60), P(158, 36), P(194, 26), P(230, 34), P(252, 58), P(256, 88), P(240, 118), P(200, 136), P(160, 132), close: true, fill: body-col, stroke: none)
  // 腹部浅色
  draw.catmull(P(150, 112), P(180, 128), P(220, 130), P(244, 112), P(236, 132), P(196, 140), P(158, 136), close: true, fill: body-light, stroke: none)
  // 背部阴影
  draw.catmull(P(146, 64), P(170, 40), P(204, 32), P(232, 44), P(214, 44), P(182, 48), P(160, 64), close: true, fill: body-shade, stroke: none)

  // 头（朝右，略低）
  draw.catmull(P(206, 40), P(232, 30), P(254, 36), P(266, 54), P(270, 72), P(262, 88), P(246, 98), P(228, 96), P(214, 82), P(206, 62), close: true, fill: body-col, stroke: none)
  // 吻部
  draw.catmull(P(248, 60), P(266, 66), P(270, 76), P(260, 86), P(246, 86), close: true, fill: body-light, stroke: none)
  // 鼻
  draw.circle(P(266, 72), radius: 4.2 * u, fill: nose-pink, stroke: none)
  // 眼（黑亮）
  draw.circle(P(230, 54), radius: 6.0 * u, fill: eye, stroke: none)
  draw.circle(P(228, 52), radius: 1.8 * u, fill: rgb("#f0f0f0"), stroke: none)
  // 大耳（粉红内）
  draw.catmull(P(216, 40), P(214, 16), P(230, 8), P(246, 20), P(246, 36), close: true, fill: body-col, stroke: none)
  draw.catmull(P(220, 36), P(220, 18), P(230, 14), P(240, 24), P(240, 34), close: true, fill: ear-pink, stroke: none)
  // 另一只耳（后方）
  draw.catmull(P(250, 26), P(252, 8), P(264, 4), P(272, 16), P(266, 30), close: true, fill: body-shade, stroke: none)

  // 前爪（粉，朝前伸）
  draw.catmull(P(222, 112), P(242, 106), P(258, 114), P(256, 124), P(236, 122), P(220, 122), close: true, fill: foot-pink, stroke: none)
  draw.line(P(248, 116), P(260, 116), stroke: (paint: rgb("#b97070"), thickness: 1.0pt))
  draw.line(P(248, 120), P(260, 121), stroke: (paint: rgb("#b97070"), thickness: 1.0pt))
  // 后足
  draw.catmull(P(150, 126), P(180, 122), P(204, 130), P(200, 140), P(166, 138), P(148, 136), close: true, fill: foot-pink, stroke: none)
  // 另一前爪（小，胸前）
  draw.catmull(P(214, 96), P(230, 94), P(236, 104), P(226, 110), P(212, 106), close: true, fill: foot-pink, stroke: none)

  // 地面淡影
  draw.catmull(P(126, 140), P(180, 146), P(240, 144), P(264, 138), P(240, 150), P(170, 150), close: true, fill: rgb("#eaeaea"), stroke: none)
})
