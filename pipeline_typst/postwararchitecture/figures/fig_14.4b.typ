// =====================================================================
// 图 14.4b —— 埃塞克斯某学校校舍外景（黑白照片的矢量示意重绘）：
// 低矮横向展开的现代校舍（左侧砖砌体量 + 右侧带竖向窗棂的玻璃/混凝土
// 翼楼），前景为高草地与模糊的枝叶（左上角失焦树叶），天空中有数道
// 斜向电线，前景立有几株细高小树。
// 原图：figures/fig_14.4b.png（819×372 px）
// 说明：照片以灰阶色块、窗棂线条、失焦叶团与草叶笔触示意近似；无文字。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 819
#let H = 372
#let u = 14.0 / W
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 天空 ----------
  draw.rect(P(0, 0), P(W, 300), fill: luma(222), stroke: none)
  draw.line(P(0, 0), P(W, 0), P(W, 120), P(0, 90), close: true, fill: luma(228), stroke: none)

  // ---------- 斜向电线 ----------
  for (x0, y0, x1, y1, th) in ((90, 44, 819, 166, 0.7), (150, 28, 819, 128, 0.6), (0, 100, 500, 190, 0.6), (520, 34, 819, 108, 0.5)) {
    draw.line(P(x0, y0), P(x1, y1), stroke: th * 1pt + luma(110).transparentize(20%))
  }

  // ---------- 背景树林（右侧与远处） ----------
  draw.line(P(552, 300), P(560, 286), P(580, 292), P(600, 278), P(640, 280), P(670, 272), P(720, 276), P(760, 266), P(800, 272), P(819, 268), P(819, 320), P(552, 320), close: true, fill: luma(70), stroke: none)
  for i in range(0, 40) {
    let xx = 560 + calc.rem(i * 23, 255)
    let yy = 280 + calc.rem(i * 11, 26)
    draw.circle(P(xx, yy), radius: (3 + calc.rem(i * 5, 4)) * u, fill: luma(58).transparentize(20%), stroke: none)
  }

  // ---------- 校舍主体 ----------
  // 左侧砖砌体量（深灰）
  draw.rect(P(28, 252), P(150, 332), fill: luma(96), stroke: 0.4pt + luma(55))
  draw.rect(P(28, 252), P(150, 262), fill: luma(150), stroke: none)
  // 砖砌体量上的高窗（左上白色横窗）
  draw.rect(P(34, 240), P(146, 256), fill: luma(228), stroke: 0.5pt + luma(70))
  for i in range(0, 10) {
    draw.line(P(40 + i * 11, 240), P(40 + i * 11, 256), stroke: 0.6pt + luma(70))
  }
  draw.rect(P(34, 240), P(146, 256), stroke: 1.2pt + luma(55))
  // 右侧现代翼楼（浅灰混凝土带 + 连续窗带）
  draw.rect(P(150, 262), P(566, 326), fill: luma(178), stroke: 0.4pt + luma(75))
  // 屋面挑檐
  draw.line(P(150, 262), P(560, 256), P(566, 264), P(150, 270), close: true, fill: luma(110), stroke: 0.4pt + luma(50))
  // 上部连续白色窗带
  draw.rect(P(164, 274), P(558, 292), fill: luma(228), stroke: 0.6pt + luma(65))
  // 下部窗带/墙裙（深色）
  draw.rect(P(164, 300), P(558, 322), fill: luma(92), stroke: 0.4pt + luma(50))
  // 竖向窗棂与立柱
  for i in range(0, 22) {
    let xx = 164 + i * (394 / 21)
    draw.line(P(xx, 272), P(xx, 324), stroke: (if calc.rem(i, 4) == 0 { 2.2pt } else { 0.9pt }) + luma(60))
  }
  // 白色墙板（立面偶有实墙段）
  for (x0, x1) in ((280, 300), (360, 380), (480, 500)) {
    draw.rect(P(x0, 274), P(x1, 322), fill: luma(215), stroke: 0.4pt + luma(140))
  }
  // 屋顶小突出与烟囱
  draw.rect(P(336, 244), P(360, 260), fill: luma(160), stroke: 0.4pt + luma(80))
  draw.rect(P(390, 252), P(420, 264), fill: luma(130), stroke: 0.4pt + luma(70))

  // ---------- 校舍前活动的人物剪影（约 8 人，深灰） ----------
  for (px, py, hh) in ((262, 316, 30), (296, 322, 28), (330, 314, 32), (362, 320, 26), (392, 312, 30), (424, 318, 28), (458, 314, 32), (492, 320, 26), (706, 316, 24)) {
    draw.circle(P(px, py - hh + 4), radius: 4.5 * u, fill: luma(38), stroke: none)
    draw.line(P(px, py - hh + 8), P(px, py - 6), stroke: 6pt + luma(42))
    draw.line(P(px, py - 6), P(px - 4, py + 2), stroke: 1.8pt + luma(35))
    draw.line(P(px, py - 6), P(px + 4, py + 1), stroke: 1.8pt + luma(35))
  }

  // ---------- 细高小树（前景三株） ----------
  for (tx, ty0, ty1, ww) in ((290, 192, 300, 16), (410, 190, 300, 18), (730, 196, 300, 20)) {
    draw.line(P(tx, ty0), P(tx - 2, ty1), stroke: 1.6pt + luma(55))
    // 稀疏叶簇（横向小笔触）
    for i in range(0, 16) {
      let yy = ty0 + 4 + i * (ty1 - ty0) / 18
      let dir = if calc.even(i) { 1 } else { -1 }
      let ln = ww * (0.45 + 0.08 * calc.rem(i, 4))
      draw.line(P(tx, yy), P(tx + dir * ln, yy - 3), stroke: 1.8pt + luma(48).transparentize(10%))
    }
  }

  // ---------- 前景草地与植被 ----------
  draw.line(P(0, 318), P(250, 316), P(560, 320), P(819, 314), P(819, 372), P(0, 372), close: true, fill: luma(132), stroke: none)
  for i in range(0, 420) {
    let xx = calc.rem(i * 47 + calc.rem(i * 13, 7) * 7, W)
    let yy = 306 + calc.rem(i * 31 + calc.rem(i * 7, 5) * 13, 60)
    let ln = 5 + calc.rem(i * 11, 10)
    let lean = calc.rem(i * 19, 9) - 4
    draw.line(P(xx, yy), P(xx + lean, yy + ln), stroke: 0.5pt + luma(int(60 + calc.rem(i * 17, 70))).transparentize(20%))
  }
  // 前景深色灌木团（左下）
  for (cx, cy, r) in ((36, 342, 30), (86, 348, 20), (130, 350, 16), (190, 346, 14), (470, 330, 10), (500, 334, 12)) {
    draw.circle(P(cx, cy), radius: r * u, fill: luma(85).transparentize(25%), stroke: none)
  }
  // 底部草叶
  for i in range(0, 200) {
    let xx = calc.rem(i * 41, W)
    draw.line(P(xx, 356 + calc.rem(i * 7, 10)), P(xx + calc.rem(i * 11, 9) - 4, 370), stroke: 0.7pt + luma(55).transparentize(20%))
  }

  // ---------- 左上角失焦枝叶（浅灰模糊叶团） ----------
  let leaf-blobs = (
    (18, 30, 22, 14), (46, 52, 20, 16), (76, 30, 18, 12), (100, 66, 22, 15),
    (24, 86, 24, 16), (58, 104, 20, 14), (92, 120, 22, 16), (128, 92, 18, 13),
    (130, 148, 20, 14), (36, 150, 24, 16), (68, 176, 22, 14), (104, 190, 18, 13),
    (164, 130, 16, 12), (150, 208, 18, 12), (14, 212, 22, 14), (58, 236, 18, 12),
    (96, 246, 16, 11), (196, 168, 14, 10), (180, 236, 14, 10), (204, 110, 14, 10),
  )
  for (cx, cy, rx, ry) in leaf-blobs {
    draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: luma(176).transparentize(30%), stroke: none)
    draw.circle(P(cx + 4, cy + 3), radius: (rx * 0.6 * u, ry * 0.55 * u), fill: luma(150).transparentize(35%), stroke: none)
  }
  // 模糊枝干
  draw.line(P(0, 44), P(70, 92), P(130, 160), P(210, 180), stroke: 5pt + luma(164).transparentize(35%))
  draw.line(P(40, 0), P(110, 60), P(150, 140), stroke: 4pt + luma(168).transparentize(35%))
})
