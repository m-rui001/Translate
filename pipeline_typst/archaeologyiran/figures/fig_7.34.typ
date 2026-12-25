// =====================================================================
// 图 7.34 —— 原埃兰文字泥板与印章（MAI 2191、MAI 7469、MAI 120）
// 原图：figures/fig_7.34.jpg（1122×309）
// 说明：三幅照片的矢量示意：
//       MAI 2191（左）：深灰色不规则泥块，表面密布楔形/象形刻符与裂痕；
//       MAI 7469（中）：米黄/土黄色长方泥板（粉红背景），上缘刻符号，
//         中部下缘刻一只伏卧动物（牛/狮）轮廓；
//       MAI 120（右）：圆柱形印章残件（左）与长方形印痕（右），印痕为
//         两株高大芦苇/棕榈叶纹与基座横纹（灰阶示意）。
//       底部为三件的编号文字。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1122
#let H = 309
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let ink = rgb("#1e1e1e")
#let ln = (paint: rgb("#2a2a2a"), thickness: 0.5pt)

// 编号文字
#let tag(x, y, s) = draw.content(P(x, y), text(size: 12pt)[#s], anchor: "center")
// 表面颗粒/斑驳
#let mottle(x0, y0, x1, y1, n: 60, col: rgb("#8a8a8a")) = {
  for i in range(n) {
    let fx = calc.fract(i * 0.6180339 + 0.15)
    let fy = calc.fract(i * 0.7548776 + 0.39)
    draw.circle(P(x0 + (x1 - x0) * fx, y0 + (y1 - y0) * fy),
      radius: (1 + 1.4 * calc.fract(i * 0.43)) * u, fill: col, stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= MAI 2191（左侧深灰泥块） =================
  let s1 = ((20, 100), (44, 52), (94, 28), (158, 16), (220, 28), (268, 62), (284, 112),
    (282, 160), (260, 194), (214, 210), (166, 202), (124, 216), (78, 210), (38, 186),
    (18, 144))
  draw.line(..s1.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#6a6a6a"), stroke: ln)
  // 高光面与暗面
  draw.line(P(40, 62), P(94, 36), P(160, 24), P(220, 36), P(252, 62), P(212, 82), P(150, 74),
    P(86, 92), close: true, fill: rgb("#8e8e8e"), stroke: none)
  draw.line(P(42, 170), P(90, 196), P(150, 192), P(208, 188), P(256, 170), P(214, 200),
    P(150, 202), P(84, 202), close: true, fill: rgb("#4a4a4a"), stroke: none)
  mottle(30, 34, 270, 198, n: 70, col: rgb("#525252"))
  // 刻符：上方一排大楔形，中部横带符号，下部圆/眼形
  // 上排
  for k in range(5) {
    let x = 74 + k * 38
    draw.line(P(x, 40 + k * 2), P(x + 24, 34 + k * 2), stroke: (paint: rgb("#2a2a2a"), thickness: 3pt))
    draw.line(P(x + 8, 36 + k * 2), P(x + 10, 54 + k * 2), stroke: (paint: rgb("#2a2a2a"), thickness: 2.4pt))
    draw.line(P(x - 2, 50 + k * 2), P(x + 10, 60 + k * 2), stroke: (paint: rgb("#2a2a2a"), thickness: 2pt))
  }
  // 中部横带（网/曲纹）
  for k in range(3) {
    let y = 86 + k * 16
    draw.hobby(P(44, y), P(82, y - 6), P(120, y + 6), P(162, y - 2), P(204, y + 8), P(252, y),
      stroke: (paint: rgb("#2a2a2a"), thickness: 2pt))
  }
  // 右侧眼形/圆
  draw.circle(P(212, 96), radius: 12 * u, fill: none, stroke: (paint: rgb("#262626"), thickness: 2pt))
  draw.circle(P(212, 96), radius: 5 * u, fill: rgb("#2a2a2a"), stroke: none)
  // 下部刻符：竖划、角、三角
  for k in range(6) {
    let x = 58 + k * 30
    draw.line(P(x, 130 + calc.rem(k, 3) * 8), P(x + 2, 172 + calc.rem(k, 2) * 6), stroke: (paint: rgb("#2a2a2a"), thickness: 2.6pt))
    if calc.even(k) { draw.line(P(x, 144), P(x + 18, 136), stroke: (paint: rgb("#2a2a2a"), thickness: 2pt)) }
  }
  // 裂纹
  draw.line(P(148, 22), P(152, 80), P(140, 132), P(164, 196), stroke: (paint: rgb("#2a2a2a"), thickness: 1.4pt))
  draw.line(P(90, 60), P(110, 100), P(88, 140), stroke: (paint: rgb("#2a2a2a"), thickness: 1.2pt))
  // 右下缺口
  draw.line(P(214, 210), P(232, 180), P(262, 186), P(282, 160), stroke: rgb("#4a4a4a"), thickness: 2pt)
  tag(154, 274, "MAI 2191")

  // ================= MAI 7469（中间，粉红背景） =================
  draw.rect(P(324, 10), P(686, 248), fill: rgb("#f2d4de"), stroke: none)
  // 泥板：上边缘较平（有一排圆坑），下缘凹凸
  let s2 = ((356, 64), (374, 40), (410, 34), (500, 30), (590, 34), (640, 44), (668, 68),
    (664, 110), (670, 168), (650, 206), (604, 224), (540, 228), (480, 222), (430, 226),
    (392, 208), (362, 176), (352, 120))
  draw.line(..s2.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#c8b88a"), stroke: rgb("#6a5c3a"))
  // 高光与暗面（土黄/褐色）
  draw.line(P(376, 68), P(410, 44), P(500, 38), P(590, 42), P(634, 52), P(610, 80), P(520, 86),
    P(430, 82), P(390, 92), close: true, fill: rgb("#ded0a6"), stroke: none)
  draw.line(P(370, 168), P(410, 204), P(480, 216), P(560, 220), P(630, 204), P(664, 168),
    P(640, 190), P(560, 204), P(450, 198), P(390, 180), close: true, fill: rgb("#8e7c52"), stroke: none)
  mottle(360, 40, 668, 224, n: 80, col: rgb("#9a8a5e"))
  // 上缘圆坑/刻符行
  for k in range(7) {
    let x = 412 + k * 34
    draw.circle(P(x, 44 + calc.rem(k, 2) * 3), radius: 7 * u, fill: rgb("#7a6a44"), stroke: (paint: rgb("#3e3218"), thickness: 1.2pt))
    draw.circle(P(x, 44 + calc.rem(k, 2) * 3), radius: 3.5 * u, fill: rgb("#3e3218"), stroke: none)
  }
  for k in range(6) {
    let x = 430 + k * 36
    draw.line(P(x, 60), P(x + 18, 56), stroke: (paint: rgb("#4a3e20"), thickness: 2.2pt))
    draw.line(P(x + 8, 58), P(x + 10, 74), stroke: (paint: rgb("#4a3e20"), thickness: 1.8pt))
  }
  // 中部刻符：角、圈、划
  for k in range(4) {
    let x = 420 + k * 56
    draw.line(P(x, 102), P(x + 10, 90), P(x + 20, 104), P(x + 12, 116), close: true,
      stroke: (paint: rgb("#4a3e20"), thickness: 2pt))
    draw.line(P(x + 26, 100), P(x + 34, 114), stroke: (paint: rgb("#4a3e20"), thickness: 2pt))
  }
  // 中下部伏卧动物（牛/狮）：背线、头、腿
  draw.hobby(P(428, 158), P(468, 144), P(520, 148), P(566, 160), P(604, 176), stroke: (paint: rgb("#3e3218"), thickness: 3pt))
  draw.circle(P(598, 170), radius: 15 * u, fill: rgb("#cdbb90"), stroke: (paint: rgb("#3e3218"), thickness: 2.6pt))
  draw.line(P(606, 160), P(626, 154), P(628, 168), stroke: (paint: rgb("#3e3218"), thickness: 2.4pt))
  draw.line(P(448, 164), P(442, 198), P(462, 206), stroke: (paint: rgb("#3e3218"), thickness: 3pt))
  draw.line(P(470, 168), P(476, 200), stroke: (paint: rgb("#3e3218"), thickness: 2.4pt))
  draw.line(P(520, 170), P(516, 198), stroke: (paint: rgb("#3e3218"), thickness: 2.4pt))
  draw.line(P(560, 178), P(566, 200), stroke: (paint: rgb("#3e3218"), thickness: 2.4pt))
  // 点状眼/鼻
  draw.circle(P(602, 166), radius: 3.5 * u, fill: rgb("#2a2410"), stroke: none)
  // 右下角小圆
  draw.circle(P(624, 196), radius: 7 * u, fill: rgb("#b8a46e"), stroke: (paint: rgb("#4a3e20"), thickness: 1.6pt))
  tag(492, 274, "MAI 7469")

  // ================= MAI 120：印章残件（左） + 印痕（右） =================
  // 圆柱印章残件（灰）
  draw.line(P(730, 56), P(756, 44), P(762, 60), P(766, 150), P(752, 176), P(730, 170),
    P(724, 110), close: true, fill: rgb("#a8a8a8"), stroke: ln)
  // 残留纹：斜线带 + 菱形
  for k in range(5) { draw.line(P(736 + k * 5, 60 + k * 6), P(744 + k * 5, 96 + k * 6), stroke: (paint: rgb("#3e3e3e"), thickness: 1.6pt)) }
  for k in range(3) { draw.line(P(734 + k * 8, 110 + k * 8), P(748 + k * 6, 102 + k * 8), stroke: (paint: rgb("#3e3e3e"), thickness: 1.6pt)) }
  draw.line(P(740, 150), P(756, 164), stroke: (paint: rgb("#3e3e3e"), thickness: 2pt))

  // 长方形印痕（深灰板，浅色刻纹）
  draw.rect(P(816, 44), P(1088, 204), fill: rgb("#8a8a8a"), stroke: (paint: rgb("#3a3a3a"), thickness: 2pt))
  draw.rect(P(826, 54), P(1078, 194), fill: rgb("#9e9e9e"), stroke: (paint: rgb("#6e6e6e"), thickness: 1pt))
  // 上缘横线
  for k in range(3) { draw.line(P(832, 62 + k * 8), P(1072, 62 + k * 8), stroke: (paint: rgb("#c8c8c8"), thickness: 2pt)) }
  // 两株芦苇/棕榈（左大右小）与基座横纹
  // 左株：叶脉扇形（自顶点向下放射），茎干垂直带横纹
  let lx = 918
  for k in range(7) {
    let ang = (-70 + k * 23) * 1deg
    draw.line(P(lx, 132), P(lx + 46 * calc.sin(ang) * 1.1, 132 - 48 * calc.cos(ang)), stroke: (paint: rgb("#d8d8d8"), thickness: 3pt))
    // 侧叶小齿
    for j in range(3) {
      let t = 0.4 + j * 0.2
      let px = lx + 46 * t * calc.sin(ang) * 1.1
      let py = 132 - 48 * t * calc.cos(ang)
      draw.line(P(px, py), P(px + 8, py - 4), stroke: (paint: rgb("#d8d8d8"), thickness: 1.6pt))
    }
  }
  // 茎干
  draw.line(P(910, 136), P(914, 186), stroke: (paint: rgb("#d8d8d8"), thickness: 4pt))
  for k in range(6) { draw.line(P(896, 140 + k * 8), P(930, 138 + k * 8), stroke: (paint: rgb("#c0c0c0"), thickness: 1.6pt)) }
  // 右株：较小的芦苇（自右下向上放射）
  let rx = 1002
  for k in range(6) {
    let ang = (-64 + k * 24) * 1deg
    draw.line(P(rx, 138), P(rx + 40 * calc.sin(ang), 138 - 38 * calc.cos(ang)), stroke: (paint: rgb("#d8d8d8"), thickness: 2.4pt))
  }
  draw.line(P(1000, 140), P(1004, 188), stroke: (paint: rgb("#d8d8d8"), thickness: 3.4pt))
  for k in range(5) { draw.line(P(982, 146 + k * 8), P(1020, 144 + k * 8), stroke: (paint: rgb("#c0c0c0"), thickness: 1.4pt)) }
  // 中部叶片/菱形（两株之间）
  draw.line(P(950, 110), P(966, 70), P(982, 112), P(966, 136), close: true, fill: rgb("#b0b0b0"), stroke: (paint: rgb("#6e6e6e"), thickness: 1.4pt))
  draw.line(P(966, 78), P(966, 128), stroke: (paint: rgb("#6e6e6e"), thickness: 1.4pt))
  // 基座横纹（底部一排）
  for k in range(5) { draw.line(P(838, 172 + k * 5), P(1068, 170 + k * 5), stroke: (paint: rgb("#c0c0c0"), thickness: 1.6pt)) }
  // 左端竖纹（印章残件印出的竖条）
  for k in range(4) { draw.line(P(846 + k * 8, 84), P(846 + k * 8, 166), stroke: (paint: rgb("#d0d0d0"), thickness: 2.2pt)) }
  // 右端斜纹
  for k in range(4) { draw.line(P(1042 + k * 7, 84), P(1036 + k * 7, 166), stroke: (paint: rgb("#d0d0d0"), thickness: 2pt)) }
  // 杂质点
  mottle(828, 56, 1076, 192, n: 30, col: rgb("#7a7a7a"))
  tag(940, 274, "MAI 120")
})
