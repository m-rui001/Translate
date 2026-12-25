// =====================================================================
// 图 1.11 —— 3D 打印卡扣式外壳零件（矢量示意）
// 原图：figures/fig1.11.jpg（510×388）。绿色塑料外壳的三个拆件：
// 左：敞口下壳（带螺柱与加强筋）；中前：黑色卡扣；右：带圆孔的盖板。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 510
#let H = 388
#let kit = kit(W, H, wcm: 11.0)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let g0 = rgb("#3f8f38")   // 深绿
#let g1 = rgb("#55a84a")   // 中绿
#let g2 = rgb("#7ec46f")   // 亮绿
#let g3 = rgb("#2e6e2a")   // 暗绿
#let bg = rgb("#f0f0ee")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: bg, stroke: none)

  // ============ 左：敞口下壳 ============
  // 下壳主体（圆角矩形，略带透视）
  pl(((60, 44), (250, 26), (300, 300), (92, 372)), close: true, fill: g1, stroke: st(g3, 0.9pt))
  // 内腔（暗绿）
  pl(((84, 70), (232, 54), (276, 286), (112, 344)), close: true, fill: g3, stroke: none)
  // 内腔底部（浅绿）
  pl(((112, 190), (250, 150), (272, 280), (128, 328)), close: true, fill: g0, stroke: none)
  // 四个螺柱（浅绿圆柱 + 深色孔）
  for (bx, by) in ((98, 96), (216, 78), (132, 312), (262, 276)) {
    circle(bx, by, 15, fill: g2, stroke: st(g3, 0.7pt))
    circle(bx, by, 7, fill: rgb("#2a5a26"), stroke: none)
  }
  // 加强筋（暗色细线）
  ln((130, 120), (150, 290), stroke: st(g3, 1.0pt))
  ln((180, 100), (210, 270), stroke: st(g3, 1.0pt))
  // 前缘卡扣凸台
  for k in range(3) {
    rect(120 + k * 46, 320 - k * 12, 146 + k * 46, 342 - k * 12, fill: g2, stroke: st(g3, 0.6pt), radius: 2pt)
  }

  // ============ 中前：黑色卡扣 ============
  pl(((150, 306), (272, 286), (288, 346), (168, 378)), close: true, fill: rgb("#2c2c2c"), stroke: st(rgb("#111111"), 0.9pt))
  pl(((160, 314), (262, 298), (270, 326), (170, 346)), close: true, fill: rgb("#444444"), stroke: none)
  // 卡扣钩部
  pl(((168, 378), (288, 346), (296, 360), (178, 390)), close: true, fill: rgb("#1c1c1c"), stroke: none)

  // ============ 右：带圆孔盖板 ============
  // 盖板主体（斜置圆角板）
  pl(((352, 40), (486, 26), (510, 190), (492, 300), (372, 318), (338, 208)), close: true, fill: g1, stroke: st(g3, 0.9pt))
  // 圆孔（透出背景）
  ell(438, 150, 30, 24, ang: 12, fill: rgb("#1e3a1c"), stroke: st(g3, 1pt))
  ell(438, 150, 24, 18, ang: 12, fill: bg, stroke: none)
  // 圆孔周围加强环
  ell(438, 150, 34, 28, ang: 12, fill: none, stroke: st(g2, 1.6pt))
  // 盖板下方小孔
  circle(456, 268, 5, fill: g3, stroke: none)
  circle(400, 280, 4, fill: g3, stroke: none)
  // 盖板高光
  ln((360, 62), (472, 46), stroke: st(g2, 1.4pt))

  // ============ 左上：分离的顶盖小件 ============
  pl(((8, 180), (78, 160), (108, 300), (96, 360), (20, 372), (2, 280)), close: true, fill: g1, stroke: st(g3, 0.9pt))
  ell(52, 262, 22, 28, ang: -8, fill: g3, stroke: st(g3, 0.8pt))
  ell(52, 262, 15, 20, ang: -8, fill: bg, stroke: none)
  // 竖条纹理
  ln((26, 200), (34, 348), stroke: st(g0, 1.2pt))
  ln((42, 194), (50, 342), stroke: st(g0, 1.2pt))
})
