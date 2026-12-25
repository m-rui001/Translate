// =====================================================================
// 插图 shadow_dexterous_hand —— Shadow 灵巧手（持灯泡）照片简化矢量示意
// 原图：figures/shadow_dexterous_hand.jpg（170×400 px，白底）
// 语义：黑色五指灵巧手安装在黑色圆柱形前臂上（前臂有散热孔阵列），
//   手掌与手腕处有金属线缆；右上方悬着一只白色螺口灯泡。示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 170
#let H = 400
#let u = 9.0 / W
#set page(width: 9.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#1b1c1e")
#let gray = rgb("#44474b")
#let dgray = rgb("#2a2c2f")

#let poly(pts, fill: none, s: (paint: ink, thickness: 1.0pt)) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: s)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 右上：白色螺口灯泡 ----------
  draw.circle(P(133, 72), radius: 30 * u, fill: rgb("#f0f0f0"), stroke: (paint: rgb("#b8b8b8"), thickness: 1.2pt))
  // 玻璃泡高光
  draw.circle(P(124, 64), radius: 14 * u, fill: white, stroke: none)
  draw.arc(P(133, 72), start: -60deg, stop: 60deg, radius: 27 * u, stroke: (paint: rgb("#d0d0d0"), thickness: 1.4pt))
  // 螺口金属灯头
  draw.rect(P(125, 22), P(146, 46), fill: rgb("#bfc3c6"), stroke: (paint: rgb("#7a7e82"), thickness: 1pt))
  for yy in (26, 31, 36, 41) {
    draw.line(P(125, yy), P(146, yy), stroke: (paint: rgb("#7a7e82"), thickness: 1.2pt))
  }
  draw.circle(P(135, 20), radius: 6 * u, fill: rgb("#5a5e62"), stroke: none)

  // ---------- 前臂：黑色圆柱 + 顶部圆角盖 ----------
  draw.line(P(38, 225), P(38, 380), P(56, 395), P(114, 395), P(132, 380), P(132, 225), close: true, fill: ink, stroke: (paint: ink, thickness: 1.2pt))
  // 圆柱侧高光
  draw.rect(P(46, 240), P(62, 385), fill: gray, stroke: none)
  // 顶部斜面盖（黑色、带散热槽纹）
  draw.line(P(36, 222), P(48, 200), P(120, 200), P(134, 222), close: true, fill: dgray, stroke: (paint: ink, thickness: 1.2pt))
  for gx in range(52, step: 9, 120) {
    draw.line(P(gx, 208), P(gx + 5, 220), stroke: (paint: rgb("#55585c"), thickness: 1pt))
  }
  // 前臂侧面点阵散热孔
  for iy in range(4) {
    for ix in range(4) {
      let px = 84 + ix * 8
      let py = 300 + iy * 8
      draw.circle(P(px, py), radius: 2.2 * u, fill: rgb("#55585c"), stroke: none)
    }
  }
  // 前臂轮廓接缝
  draw.line(P(38, 235), P(132, 235), stroke: (paint: rgb("#55585c"), thickness: 1.2pt))
  draw.line(P(38, 270), P(132, 270), stroke: (paint: rgb("#55585c"), thickness: 1.0pt))

  // ---------- 手腕（细颈 + 白色金属线缆） ----------
  draw.line(P(72, 200), P(82, 172), P(104, 172), P(112, 200), close: true, fill: dgray, stroke: (paint: ink, thickness: 1.0pt))
  // 线缆弧线
  draw.catmull(P(78, 190), P(70, 172), P(84, 158), P(96, 168), stroke: (paint: rgb("#c8ccd0"), thickness: 2pt))
  draw.catmull(P(104, 190), P(114, 174), P(104, 160), P(96, 170), stroke: (paint: rgb("#a8acb0"), thickness: 1.8pt))

  // ---------- 手掌（黑色） ----------
  draw.line(P(48, 138), P(64, 112), P(112, 108), P(124, 130), P(116, 178), P(96, 192), P(64, 188), P(48, 165), close: true, fill: ink, stroke: (paint: ink, thickness: 1.1pt))
  // 掌心金属板
  draw.line(P(64, 132), P(90, 122), P(108, 134), P(100, 168), P(74, 172), close: true, fill: rgb("#505358"), stroke: (paint: rgb("#2a2c2f"), thickness: 1pt))
  // 掌心小螺丝点
  for (sx, sy) in ((72, 142), (92, 136), (96, 158), (76, 162)) {
    draw.circle(P(sx, sy), radius: 2.2 * u, fill: rgb("#b8bcbf"), stroke: none)
  }

  // ---------- 四根手指（黑色分节，向上伸展） ----------
  // 指 1（最左）
  poly(((40, 122), (34, 60), (42, 40), (54, 42), (58, 66), (60, 122)), fill: ink, s: (paint: ink, thickness: 1pt))
  for yy in (78, 98, 112) { draw.line(P(37, yy), P(58, yy), stroke: (paint: rgb("#55585c"), thickness: 1pt)) }
  // 指 2
  poly(((60, 116), (58, 48), (66, 26), (80, 28), (82, 54), (82, 116)), fill: ink, s: (paint: ink, thickness: 1pt))
  for yy in (70, 92, 108) { draw.line(P(60, yy), P(82, yy), stroke: (paint: rgb("#55585c"), thickness: 1pt)) }
  // 指 3
  poly(((84, 114), (84, 56), (90, 34), (104, 34), (106, 60), (104, 114)), fill: ink, s: (paint: ink, thickness: 1pt))
  for yy in (74, 94, 108) { draw.line(P(84, yy), P(105, yy), stroke: (paint: rgb("#55585c"), thickness: 1pt)) }
  // 指 4（右侧）
  poly(((106, 116), (108, 64), (114, 48), (126, 48), (128, 70), (124, 120)), fill: ink, s: (paint: ink, thickness: 1pt))
  for yy in (78, 96, 110) { draw.line(P(107, yy), P(126, yy), stroke: (paint: rgb("#55585c"), thickness: 1pt)) }
  // 拇指（右下斜向）
  poly(((118, 130), (140, 116), (150, 126), (142, 146), (124, 152)), fill: ink, s: (paint: ink, thickness: 1pt))
})
