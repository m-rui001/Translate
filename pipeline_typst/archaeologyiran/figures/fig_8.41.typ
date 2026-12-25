// =====================================================================
// 图 8.41 —— 石砌建筑残迹与彩陶、铜器
// 原图：figures/fig_8.41.jpg（846×757）
// 上部：石墙立面/平面（左）与石列（右）；中部：铜匙/针（1）、铜兽/
// 人俑（2）；下部：彩陶碗俯视与罐、器盖、大口罐及剖面（3–5）；
// 附 0–10 cm 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 846
#let H = 757
#let u = 13.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.6pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let gray = rgb("#e2e2e2")
#let thin = (paint: ink, thickness: 0.55pt)
#let lw = (paint: ink, thickness: 1.0pt)

#let lab(x, y, s, sz: 7.2pt) = draw.content(P(x, y), text(size: sz)[#s], anchor: "center")
// 不规则石块
#let stone(pts, col: gray) = draw.line(..pts.map(((x, y)) => P(x, y)), fill: col, stroke: thin, close: true)
// 石块组（确定性）
#let rocks(x1, y1, x2, y2, n: 40, seed: 3, rmax: 12) = {
  let st = seed
  for i in range(n) {
    st = calc.rem(st * 1103515245 + 12345, 2147483648)
    let fx = calc.rem(st, 1000) / 1000
    st = calc.rem(st * 1103515245 + 12345, 2147483648)
    let fy = calc.rem(st, 1000) / 1000
    st = calc.rem(st * 1103515245 + 12345, 2147483648)
    let r = 5 + (rmax - 5) * calc.rem(st, 100) / 100
    let px = x1 + (x2 - x1) * fx
    let py = y1 + (y2 - y1) * fy
    stone(((px - r, py + r * 0.3), (px - r * 0.6, py - r * 0.6), (px + r * 0.2, py - r * 0.8), (px + r, py - r * 0.2), (px + r * 0.8, py + r * 0.6), (px - r * 0.2, py + r * 0.8)), col: rgb("#d0d0d0"))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左上：石砌墙体立面 =================
  // 轮廓土坡
  draw.line(P(14, 150), P(40, 90), P(100, 40), P(180, 34), P(240, 60), P(262, 120), P(250, 170), P(14, 175), close: true, fill: rgb("#a8a8a8"), stroke: thin)
  // 墙体石块
  for j in range(0, 4) {
    for i in range(0, 6) {
      let x = 40 + i * 34 + (if calc.even(j) { 12 } else { 0 })
      let y = 100 + j * 18
      if x < 235 { stone(((x, y), (x + 26, y - 4), (x + 32, y + 12), (x + 4, y + 16)), col: rgb("#d8d8d8")) }
    }
  }
  // 顶部圆木/梁
  draw.line(P(70, 62), P(150, 40), P(220, 66), stroke: (paint: ink, thickness: 7pt))
  draw.line(P(70, 62), P(155, 40), stroke: (paint: rgb("#e8e8e8"), thickness: 2pt))
  // 墙体两侧深色立石
  for (x, y) in ((34, 96), (44, 112), (40, 132), (226, 84), (238, 104), (246, 124), (232, 144)) {
    stone(((x - 8, y), (x + 4, y - 10), (x + 10, y + 6), (x, y + 14)), col: rgb("#666666"))
  }

  // ================= 右上：石列（平面） =================
  draw.line(P(320, 50), P(520, 40), P(700, 50), P(820, 90), P(820, 150), P(650, 140), P(480, 130), P(330, 142), close: true, fill: rgb("#e8e8e8"), stroke: thin)
  rocks(330, 46, 815, 145, n: 95, seed: 7, rmax: 14)
  // 中央石块带（大块）
  for (x, y, w, h) in ((360, 70, 34, 24), (410, 64, 40, 28), (466, 68, 38, 26), (520, 66, 42, 28), (580, 70, 36, 28), (630, 74, 40, 26), (686, 78, 38, 28), (742, 86, 36, 26), (380, 110, 32, 22), (440, 108, 36, 24), (498, 104, 38, 24), (560, 108, 34, 24), (610, 112, 38, 24), (670, 116, 34, 24), (724, 120, 34, 24)) {
    draw.line(P(x, y + h), P(x + w * 0.2, y), P(x + w * 0.8, y), P(x + w, y + h * 0.4), P(x + w * 0.8, y + h), P(x + w * 0.2, y + h), close: true, fill: rgb("#f0f0f0"), stroke: thin)
  }

  // ================= 1 铜匙/针 =================
  draw.line(P(100, 240), P(240, 232), P(246, 242), P(100, 252), close: true, fill: gray, stroke: lw)
  draw.circle(P(238, 242), radius: 6 * u, stroke: thin)
  draw.line(P(160, 262), P(140, 310), P(150, 338), P(170, 340), P(176, 330), P(230, 330), P(236, 340), P(250, 340), P(252, 330), P(250, 250), stroke: lw)
  lab(262, 320, "1")

  // ================= 2 铜兽/人俑 =================
  draw.line(P(430, 226), P(440, 214), P(452, 218), P(462, 210), P(470, 214), P(478, 212), P(488, 220), P(486, 230), P(474, 234), P(470, 246), P(456, 248), P(448, 238), P(438, 238), close: true, fill: gray, stroke: lw)
  // 下方两个小俑
  for (x, y) in ((450, 270), (478, 272)) {
    draw.line(P(x - 7, y - 12), P(x, y - 18), P(x + 7, y - 12), P(x + 6, y + 10), P(x - 6, y + 10), close: true, fill: gray, stroke: lw)
    draw.circle(P(x, y - 4), radius: 3 * u, stroke: thin)
  }
  lab(496, 280, "2")

  // ================= 下部：彩陶碗/罐 =================
  // 3 碗（俯视 + 侧视）
  draw.circle(P(110, 470), radius: 72 * u, fill: gray, stroke: lw)
  draw.circle(P(110, 470), radius: 50 * u, fill: white, stroke: lw)
  draw.circle(P(110, 470), radius: 40 * u, fill: rgb("#f4f4f4"), stroke: thin)
  // 辐射纹（四组）
  for (a0, a1) in ((20, 70), (110, 160), (200, 250), (290, 340)) {
    for i in range(0, 8) {
      let a = (a0 + (a1 - a0) * i / 7) * 1deg
      draw.line(P(110 + 42 * calc.cos(a), 470 + 42 * calc.sin(a)), P(110 + 68 * calc.cos(a), 470 + 68 * calc.sin(a)), stroke: thin)
    }
  }
  // 侧视 3
  draw.line(P(70, 560), P(150, 560), P(168, 570), P(168, 592), P(152, 620), P(120, 640), P(88, 640), P(56, 620), P(40, 592), P(40, 570), close: true, fill: gray, stroke: lw)
  draw.line(P(68, 560), P(76, 540), P(142, 540), P(152, 560), stroke: lw)
  draw.line(P(42, 574), P(166, 574), stroke: thin); draw.line(P(44, 584), P(164, 584), stroke: thin)
  lab(180, 620, "3")

  // 4 碗（俯视）
  draw.circle(P(360, 470), radius: 72 * u, fill: gray, stroke: lw)
  draw.circle(P(360, 470), radius: 50 * u, fill: white, stroke: lw)
  draw.circle(P(360, 470), radius: 42 * u, fill: rgb("#f4f4f4"), stroke: thin)
  for ang in (0, 90, 180, 270) {
    let a = ang * 1deg
    draw.line(P(360 + 42 * calc.cos(a), 470 + 42 * calc.sin(a)), P(360 + 68 * calc.cos(a), 470 + 68 * calc.sin(a)), stroke: (paint: ink, thickness: 5pt))
  }
  // 4 侧视碗
  draw.line(P(320, 560), P(400, 560), P(430, 574), P(420, 610), P(390, 634), P(330, 634), P(300, 610), P(290, 574), close: true, fill: gray, stroke: lw)
  draw.line(P(320, 560), P(314, 545), P(372, 540), P(400, 560), stroke: lw)
  for y in (560, 572) { draw.line(P(308, y), P(414, y), stroke: thin) }
  lab(440, 610, "4")

  // 5 大口罐（右侧，剖面）
  draw.line(P(600, 580), P(560, 600), P(540, 640), P(550, 700), P(600, 740), P(680, 748), P(750, 735), P(790, 690), P(800, 630), P(780, 590), P(740, 570), close: true, fill: gray, stroke: lw)
  // 右半剖面（黑色实心壁）
  draw.line(P(700, 572), P(742, 570), P(782, 590), P(802, 632), P(792, 690), P(752, 736), P(700, 748), close: true, fill: ink, stroke: none)
  draw.line(P(600, 580), P(660, 566), P(700, 572), stroke: lw)
  // 纹饰（网格+斜线）
  draw.line(P(560, 600), P(700, 590), P(700, 660), P(540, 640), close: true, fill: rgb("#f0f0f0"), stroke: thin)
  for i in range(8) { draw.line(P(560 + i * 18, 600 - i * 1), P(548 + i * 21, 640), stroke: thin) }
  for j in range(4) { draw.line(P(544, 606 + j * 10), P(700, 598 + j * 20), stroke: thin) }
  // 口沿
  draw.line(P(640, 540), P(600, 552), P(604, 568), P(660, 566), stroke: lw)
  lab(560, 700, "5")

  // 比例尺 0–10 cm
  draw.line(P(470, 700), P(470, 740), stroke: lw)
  for i in range(0, 3) { draw.line(P(464, 700 + i * 20), P(474, 700 + i * 20), stroke: thin) }
  draw.content(P(480, 700), text(size: 6.0pt)[0], anchor: "west")
  draw.content(P(480, 740), text(size: 6.0pt)[10 cm], anchor: "west")
})