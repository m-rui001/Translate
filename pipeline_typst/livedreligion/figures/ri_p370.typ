// =====================================================================
// 图（第 17 章 图版）—— 四幅石刻浮雕与铭文照片（Rieger 章）
// 原图：pipeline_typst/livedreligion/figures/ri_p370.jpg（638×946）
// 矢量重绘：2×2 四格图版（左上：双语铭文碑 + 跪像浮雕；右上：女性
// 半身像 + 拉丁铭文；左下：拉丁/希腊铭文块；右下：双狮拱卫人物浮雕）。
// 以灰色石刻形体 + 可辨识铭文行重现版面。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11
#let u = W / 638
#set page(width: W * 1cm, height: 946 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let P(x, y) = (x * u, -y * u)
#let stone = rgb("#c8c8c4")
#let stone_d = rgb("#8f8f8b")
#let stone_l = rgb("#e2e2dc")
#let ink = rgb("#55554f")

#context canvas({
  draw.rect(P(0, 0), P(638, 946), fill: white, stroke: none)

  // ---- 左上：石碑（双语铭文 + 跪像） ----
  draw.rect(P(16, 10), P(316, 470), fill: rgb("#3c3c3c"), stroke: none)
  draw.line(P(44, 50), P(120, 22), P(268, 36), P(292, 120), P(300, 400), P(270, 456), P(70, 452), P(44, 410), close: true, fill: stone, stroke: 1pt + ink)
  draw.line(P(120, 120), P(196, 108), P(280, 118), P(286, 256), P(196, 268), P(116, 250), close: true, fill: stone_l, stroke: 0.8pt + ink)
  // 铭文
  let lines1 = ("SEGOMAT", "VIRVM", "DE...", "MAT...", "CARA...", "QV...")
  for (k, t) in lines1.enumerate() {
    draw.content(P(132, 132 + k * 19), text(size: 7pt, fill: ink)[#t], anchor: "west")
    draw.content(P(214, 132 + k * 19), text(size: 7pt, fill: ink)[#t], anchor: "west")
  }
  // 跪像
  draw.line(P(158, 264), P(176, 240), P(196, 256), P(214, 244), P(232, 266), P(250, 262), P(256, 286), P(160, 290), close: true, fill: stone_d, stroke: 0.8pt + ink)
  draw.circle(P(204, 232), radius: 6pt, fill: stone_d, stroke: 0.8pt + ink)
  // 底部基座
  draw.line(P(36, 414), P(296, 408), P(306, 452), P(46, 460), close: true, fill: stone_l, stroke: 0.8pt + ink)

  // ---- 右上：女性半身像碑 ----
  draw.rect(P(324, 10), P(624, 470), fill: rgb("#3c3c3c"), stroke: none)
  draw.line(P(380, 90), P(430, 44), P(520, 50), P(556, 96), P(566, 420), P(530, 456), P(400, 448), P(372, 400), close: true, fill: stone, stroke: 1pt + ink)
  draw.line(P(386, 120), P(552, 116), P(558, 380), P(378, 384), close: true, fill: stone_l, stroke: 0.8pt + ink)
  draw.content(P(400, 70), text(size: 7.5pt, fill: ink)[HOC · IVLIA · ...], anchor: "west")
  for (k, t) in ("HOC · H...", "HOC · ...").enumerate() {
    draw.content(P(438, 100 + k * 14), text(size: 8pt, fill: ink)[#t], anchor: "west")
  }
  // 头部与衣褶
  draw.line(P(440, 200), P(430, 170), P(452, 140), P(500, 136), P(520, 162), P(512, 200), close: true, fill: stone, stroke: 1pt + ink)
  draw.line(P(444, 180), P(466, 176), P(500, 178), stroke: 0.8pt + ink)
  draw.line(P(420, 208), P(456, 216), P(498, 210), P(536, 222), P(536, 320), P(470, 344), P(410, 320), close: true, fill: stone, stroke: 0.8pt + ink)
  for k in range(0, 6) {
    draw.line(P(432 + k * 15, 236), P(424 + k * 15, 306), stroke: 0.6pt + ink)
  }
  // 下方碑座
  draw.line(P(340, 372), P(592, 368), P(610, 444), P(350, 452), close: true, fill: stone_l, stroke: 0.8pt + ink)
  for k in range(0, 18) {
    draw.line(P(356 + k * 13, 426), P(368 + k * 13, 434), stroke: 0.7pt + stone_d)
  }

  // ---- 左下：铭文石板 ----
  draw.rect(P(10, 510), P(304, 772), fill: rgb("#4a4a4a"), stroke: none)
  draw.line(P(18, 532), P(290, 528), P(298, 730), P(24, 738), close: true, fill: stone, stroke: 1pt + ink)
  let lines3 = (
    ("...SALLVSTIVS", "..."), ("...", ""), ("...", ""), ("...", ""),
    ("...SECIT", ""), ("...", ""), ("...", ""), ("...", ""),
  )
  let l3 = ("...SALLVSTIVS", "D...", "D...", "D...", "SECIT", "D...", "D...", "D...")
  for (k, t) in l3.enumerate() {
    draw.content(P(44, 548 + k * 22), text(size: 7.5pt, fill: ink)[#t], anchor: "west")
    draw.line(P(44, 560 + k * 22), P(278, 558 + k * 22), stroke: 0.4pt + stone_d)
  }
  draw.line(P(60, 700), P(270, 692), stroke: 1.6pt + ink)
  draw.line(P(60, 712), P(270, 704), stroke: 1.2pt + ink)

  // ---- 右下：双狮拱卫人物 ----
  draw.rect(P(310, 492), P(624, 936), fill: rgb("#c2c2be"), stroke: none)
  // 顶部檐口
  draw.line(P(356, 520), P(590, 512), P(610, 548), P(340, 558), close: true, fill: stone_l, stroke: 1pt + ink)
  for k in range(0, 8) {
    draw.line(P(370 + k * 28, 524), P(366 + k * 28, 548), stroke: 0.7pt + ink)
  }
  // 中央人物
  draw.circle(P(482, 606), radius: 14pt, fill: stone, stroke: 1.2pt + ink)
  draw.line(P(456, 632), P(508, 632), P(524, 760), P(520, 860), P(448, 860), P(442, 760), close: true, fill: stone, stroke: 1.2pt + ink)
  for k in range(0, 5) {
    draw.line(P(464 + k * 10, 660), P(462 + k * 10, 840), stroke: 0.7pt + ink)
  }
  draw.line(P(512, 648), P(552, 626), P(558, 660), stroke: 2pt + ink)
  // 左狮
  draw.line(P(352, 600), P(380, 574), P(430, 590), P(440, 660), P(432, 790), P(400, 850), P(362, 842), P(346, 740), close: true, fill: stone, stroke: 1.2pt + ink)
  draw.circle(P(392, 626), radius: 5pt, fill: ink, stroke: none)
  draw.line(P(386, 640), P(410, 660), P(400, 682), P(380, 668), close: true, fill: stone_d, stroke: 0.8pt + ink)
  for k in range(0, 7) {
    draw.circle(P(366 + calc.rem(k, 2) * 24, 700 + k * 18), radius: 8pt, fill: none, stroke: 0.8pt + ink)
  }
  // 右狮
  draw.line(P(590, 596), P(608, 580), P(620, 610), P(612, 720), P(600, 840), P(566, 850), P(540, 790), P(536, 660), P(552, 590), close: true, fill: stone, stroke: 1.2pt + ink)
  draw.circle(P(578, 626), radius: 5pt, fill: ink, stroke: none)
  draw.line(P(560, 644), P(586, 660), P(580, 684), P(558, 670), close: true, fill: stone_d, stroke: 0.8pt + ink)
  for k in range(0, 7) {
    draw.circle(P(560 + calc.rem(k, 2) * 24, 700 + k * 18), radius: 8pt, fill: none, stroke: 0.8pt + ink)
  }
  // 底座
  draw.line(P(330, 860), P(620, 852), P(624, 936), P(326, 936), close: true, fill: stone_l, stroke: 1pt + ink)
})
