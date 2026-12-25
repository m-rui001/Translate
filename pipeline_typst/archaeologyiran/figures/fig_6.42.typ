// =====================================================================
// 图 6.42 —— 墓葬平面图：人骨、随葬陶器、串珠与苇席痕迹
// 原图：figures/fig_6.42.jpg（220×382）
// 说明：手绘线图；上中部为头骨，周围为 5 件彩陶器、串珠与石/骨器，
//       右下斜线为席痕/木炭痕，左上波浪线为墓圹边界。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 220
#let H = 382
#let u = 11.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let ln = (paint: ink, thickness: 0.7pt)
#let med = (paint: ink, thickness: 1.2pt)
#let bold = (paint: ink, thickness: 2pt)

// 短斜线填充（陶器条纹带）
#let stripes(x1, y1, x2, y2, n, dy) = {
  for k in range(0, n) {
    let t = k / (n - 1)
    let y = y1 + (y2 - y1) * t
    draw.line(P(x1, y), P(x2, y + dy), stroke: (paint: ink, thickness: 1.1pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 墓圹边界 ----------------
  draw.line(P(8, 42), P(14, 62), P(8, 78), P(14, 98), P(9, 118), P(15, 140), P(8, 162),
    P(14, 185), P(8, 205), P(12, 228), P(9, 252), P(16, 276), P(12, 300), P(22, 320),
    P(19, 344), P(28, 366), P(26, 380), stroke: ln)
  draw.line(P(28, 44), P(44, 34), P(62, 30), P(78, 24), P(96, 18), P(116, 17), P(136, 22),
    P(156, 20), P(172, 22), P(186, 28), P(200, 24), P(212, 30), P(218, 40), stroke: ln)

  // ---------------- 头骨 ----------------
  let skull = ((95, 82), (84, 88), (78, 100), (80, 112), (86, 118), (84, 130),
    (88, 138), (98, 140), (104, 148), (114, 154), (128, 155), (140, 158),
    (150, 152), (160, 148), (168, 140), (172, 128), (166, 118), (163, 106),
    (160, 94), (152, 86), (140, 80), (124, 79), (108, 80))
  draw.line(..skull.map(p => P(p.at(0), p.at(1))), close: true, stroke: ln)
  // 颅缝与裂纹
  draw.line(P(96, 92), P(110, 88), P(122, 92), P(130, 88), stroke: ln)
  draw.line(P(110, 88), P(108, 100), P(114, 106), stroke: ln)
  draw.line(P(130, 100), P(136, 108), P(132, 124), stroke: ln)
  draw.line(P(148, 96), P(154, 104), stroke: ln)
  draw.line(P(98, 118), P(106, 120), P(110, 126), stroke: ln)
  // 眼眶（黑）与鼻孔
  draw.circle(P(151, 112), radius: 7 * u, fill: ink, stroke: none)
  draw.line(P(140, 128), P(146, 126), P(144, 136), P(138, 132), close: true, fill: ink, stroke: none)
  // 牙列
  for k in range(0, 7) {
    draw.line(P(112 + k * 4.5, 148 + k * 0.5), P(112 + k * 4.5, 155 + k * 0.5), stroke: ln)
  }
  draw.line(P(108, 146), P(150, 153), stroke: ln)
  draw.line(P(106, 142), P(104, 150), stroke: ln)

  // ---------------- 上方斜置彩陶罐 ----------------
  draw.line(P(92, 58), P(104, 42), P(122, 40), P(150, 50), P(166, 66), P(188, 78),
    P(204, 100), P(210, 118), P(200, 132), P(186, 132), P(170, 112), P(160, 80),
    P(140, 66), P(110, 60), close: true, stroke: ln)
  // 口沿双线
  draw.line(P(96, 60), P(116, 48), P(146, 56), P(164, 72), stroke: med)
  draw.line(P(102, 66), P(120, 56), P(142, 62), P(158, 76), stroke: ln)
  // 纹样带（三角与网格）
  for k in range(0, 8) {
    let x = 116 + k * 7
    let y = 54 + k * 2.6
    draw.line(P(x, y), P(x + 8, y + 8), stroke: ln)
    draw.line(P(x + 8, y), P(x, y + 8), stroke: ln)
  }
  // 右侧黑彩带
  draw.line(P(178, 92), P(200, 100), P(208, 116), P(198, 128), P(186, 124), P(180, 106), close: true, stroke: ln)
  stripes(182, 96, 198, 102, 4, 8)
  // 底部椭圆口
  draw.line(P(190, 122), P(196, 134), P(210, 126), P(208, 114), stroke: ln)

  // ---------------- 左侧彩陶杯 ----------------
  draw.line(P(24, 88), P(92, 86), P(90, 100), P(34, 102), close: true, stroke: ln)
  draw.line(P(26, 96), P(88, 94), stroke: ln)
  for k in range(0, 12) {
    draw.line(P(30 + k * 5, 88), P(30 + k * 5, 100), stroke: ln)
  }
  // 杯身
  draw.line(P(28, 102), P(38, 150), P(36, 164), P(46, 174), P(70, 174), P(80, 162), P(86, 150), P(88, 102), stroke: ln)
  // 之字纹带
  for k in range(0, 5) {
    let x = 36 + k * 9
    draw.line(P(x, 108), P(x + 4.5, 158), P(x + 9, 108), stroke: med)
  }
  // 底部椭圆
  draw.line(P(42, 168), P(54, 176), P(72, 176), P(82, 164), stroke: ln)

  // ---------------- 中部小条纹杯 ----------------
  draw.line(P(72, 152), P(98, 148), P(102, 160), P(76, 164), close: true, stroke: ln)
  draw.line(P(76, 164), P(98, 178), P(102, 210), P(84, 212), P(70, 196), close: true, stroke: ln)
  for k in range(0, 6) {
    let y = 168 + k * 6
    draw.line(P(74 + k * 0.8, y), P(98 + k * 0.5, y - 4), stroke: ln)
  }

  // ---------------- 中圆腹彩陶壶（方格纹） ----------------
  draw.line(P(26, 198), P(40, 178), P(66, 176), P(82, 198), P(84, 222), P(70, 240),
    P(46, 246), P(28, 234), P(22, 216), close: true, stroke: ln)
  // 口沿
  draw.line(P(34, 184), P(48, 176), P(62, 180), P(66, 190), stroke: ln)
  for k in range(0, 10) {
    let a = calc.pi * (1.05 + k * 0.09)
    draw.line(P(49 + 14 * calc.cos(a), 198 + 6 * calc.sin(a)),
      P(49 + 10 * calc.cos(a), 196 + 4 * calc.sin(a)), stroke: ln)
  }
  // 方格纹（4 个小方块）
  for (dx, dy) in ((40, 204), (54, 204), (40, 220), (54, 220)) {
    draw.rect(P(dx, dy), P(dx + 11, dy + 12), stroke: (paint: ink, thickness: 1.3pt))
    draw.line(P(dx + 5, dy + 2), P(dx + 5, dy + 10), stroke: ln)
    draw.line(P(dx + 2, dy + 6), P(dx + 9, dy + 6), stroke: ln)
  }
  // 斜线纹边
  for k in range(0, 5) {
    draw.line(P(26 + k * 3, 196 + k * 7), P(34 + k * 3, 190 + k * 7), stroke: ln)
  }

  // ---------------- 下方大彩陶罐 ----------------
  draw.line(P(60, 238), P(80, 220), P(106, 220), P(124, 242), P(140, 268), P(140, 292),
    P(124, 310), P(98, 320), P(72, 312), P(56, 292), P(52, 264), close: true, stroke: ln)
  // 口沿
  draw.line(P(60, 244), P(72, 230), P(98, 230), P(112, 242), stroke: ln)
  draw.line(P(64, 248), P(76, 236), P(96, 236), P(108, 246), stroke: ln)
  for k in range(0, 10) {
    draw.line(P(66 + k * 4, 240 + calc.rem(k, 3)), P(66 + k * 4, 248), stroke: ln)
  }
  // 斜向条纹带
  let bands = ((64, 262, 116, 250), (58, 276, 128, 262), (52, 290, 136, 276),
    (54, 302, 138, 290), (64, 314, 132, 302))
  for b in bands {
    draw.line(P(b.at(0), b.at(1)), P(b.at(2), b.at(3)), stroke: (paint: ink, thickness: 1.6pt))
    // 每带短竖刻
    let n = 8
    for k in range(0, n) {
      let t = k / (n - 1)
      let x = b.at(0) + (b.at(2) - b.at(0)) * t
      let y = b.at(1) + (b.at(3) - b.at(1)) * t
      draw.line(P(x, y), P(x - 7, y + 4), stroke: ln)
    }
  }
  // 底部黑彩
  draw.line(P(72, 312), P(98, 320), P(126, 308), stroke: bold)

  // ---------------- 串珠（小圆） ----------------
  for c in ((148, 168), (160, 170), (152, 182), (162, 186), (170, 174)) {
    draw.circle(P(c.at(0), c.at(1)), radius: 4 * u, stroke: ln)
    draw.circle(P(c.at(0), c.at(1)), radius: 1.3 * u, fill: ink, stroke: none)
  }

  // ---------------- 石/骨器（右侧长方条） ----------------
  draw.line(P(154, 244), P(198, 236), P(208, 240), P(212, 252), P(206, 264),
    P(166, 270), P(154, 264), close: true, stroke: ln)
  for k in range(0, 6) {
    draw.line(P(166 + k * 8, 248), P(168 + k * 8, 256), stroke: ln)
  }

  // ---------------- 席痕/木炭痕（右下斜线） ----------------
  let reeds = (
    (30, 270, 130, 370), (38, 282, 134, 360), (42, 272, 140, 352), (52, 300, 128, 380),
    (60, 340, 100, 378), (110, 300, 138, 378), (118, 288, 146, 370), (100, 292, 136, 384),
    (80, 320, 120, 384), (130, 280, 160, 360), (140, 370, 170, 380),
  )
  for r in reeds {
    draw.line(P(r.at(0), r.at(1)), P(r.at(2), r.at(3)), stroke: (paint: ink, thickness: 1.3pt))
  }
  // 右上斜短线
  for k in range(0, 6) {
    draw.line(P(126 + k * 4, 154 + k * 2), P(130 + k * 4, 190 + k * 2), stroke: ln)
  }
})