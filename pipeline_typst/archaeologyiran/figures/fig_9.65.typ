// =====================================================================
// 图 9.65 —— 戈哈尔遗址（Gohar Tappe）地形与发掘探沟分布图
// 原图：figures/fig_9.65.jpg（831×845）
// 等高线地形图：中央 Gohar Tappe 土丘、左下 Göldar Tappe、北部高地；
// 蓝色方块为 2003–2008 年探沟，红色方块为 2009 年探沟；
// 底部为 Sāri–Gorgān 公路，附 0–200 m 比例尺与指北针。
// 等高线为示意简化，位置与主要高程标注对应原图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 831
#let H = 845
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.0pt, lang: "zh", region: "cn")

#let ink = rgb("#222222")
#let cont = rgb("#8a8a8a")
#let blue = rgb("#27348b")
#let red = rgb("#d33a3a")
#let thin = (paint: cont, thickness: 0.5pt)
#let lw = (paint: ink, thickness: 0.8pt)

// 闭合等高线（用平滑折线近似）
#let contour(pts, col: cont, th: 0.5) = draw.line(..pts.map(((x, y)) => P(x, y)), close: true, stroke: (paint: col, thickness: th))
// 椭圆等高线
#let oval(cx, cy, rx, ry, col: cont, th: 0.5, n: 24) = {
  let pts = ()
  for i in range(n) {
    let a = i / n * 360deg
    pts.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  contour(pts, col: col, th: th)
}
// 沟/谷线
#let valley(pts) = draw.line(..pts.map(((x, y)) => P(x, y)), stroke: (paint: rgb("#9a9a9a"), thickness: 0.55pt, dash: (5pt, 2.5pt)))
// 高程标注
#let elev(x, y, s) = draw.content(P(x, y), text(size: 5.6pt)[#s], anchor: "center")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 等高线：北部高地 =================
  for (i, r) in range(0, 6).enumerate() { oval(390, 62 + i * 2, 190 - i * 28, 48 - i * 6) }
  for (i, r) in range(0, 5).enumerate() { oval(545, 70, 110 - i * 18, 38 - i * 5) }
  for (i, r) in range(0, 4).enumerate() { oval(275, 90, 52 - i * 9, 26 - i * 4) }
  elev(390, 30, "17"); elev(548, 34, "17"); elev(600, 70, "19.5"); elev(440, 84, "19.5")

  // ================= 等高线：中央 Gohar Tappe =================
  // 多圈不规则闭合线（同心，略偏移）
  for (i, r) in range(0, 9).enumerate() {
    let rx = 132 - i * 12
    let ry = 158 - i * 14
    let cx = 470 + i * 2
    let cy = 322 - i * 3
    let pts = ()
    for k in range(0, 32) {
      let a = k / 32 * 360deg
      let wob = 1 + 0.08 * calc.sin(a * 3 + i * 1deg) + 0.05 * calc.cos(a * 2)
      pts.push((cx + rx * wob * calc.cos(a), cy + ry * wob * calc.sin(a)))
    }
    contour(pts, col: if calc.rem(i, 2) == 0 { ink } else { cont }, th: if calc.rem(i, 2) == 0 { 0.6 } else { 0.4 })
  }
  // 中央坡面附加脊线
  valley(((350, 260), (390, 290), (420, 330), (450, 380), (500, 420)))
  valley(((420, 200), (450, 230), (470, 280), (480, 330), (520, 380)))
  valley(((560, 240), (540, 280), (520, 330), (500, 380), (470, 430)))
  // 坡面高程标注
  for (x, y, s) in ((390, 220, "29.5"), (360, 260, "27"), (350, 300, "29.5"), (370, 340, "32"), (420, 300, "35"), (410, 360, "35"), (440, 390, "32"), (520, 250, "27"), (560, 290, "29.5"), (580, 330, "29.5"), (550, 390, "29.5"), (600, 380, "27"), (410, 440, "29.5"), (420, 470, "27"), (480, 480, "24.5"), (540, 480, "24.5"), (500, 540, "24.5"), (580, 460, "27"), (640, 480, "24.5"), (300, 360, "27"), (260, 380, "24.5"), (240, 340, "22"), (320, 420, "24.5")) { elev(x, y, s) }
  // 中央山名
  draw.content(P(470, 290), text(size: 9.2pt, weight: "bold")[Gohar], anchor: "center")
  draw.content(P(470, 310), text(size: 9.2pt, weight: "bold")[Tappe], anchor: "center")

  // ================= 西山：Göldar Tappe =================
  for (i, r) in range(0, 5).enumerate() { oval(130, 450, 82 - i * 13, 46 - i * 7) }
  elev(130, 420, "22"); elev(150, 432, "22.5")
  draw.content(P(120, 470), text(size: 8.0pt, weight: "bold")[Göldar], anchor: "center")
  draw.content(P(120, 488), text(size: 8.0pt, weight: "bold")[Tappe], anchor: "center")

  // ================= 南部/东部边缘等高线 =================
  for (i, r) in range(0, 4).enumerate() { oval(170, 600, 70 - i * 12, 40 - i * 6) }
  for (i, r) in range(0, 4).enumerate() { oval(680, 260, 60 - i * 10, 90 - i * 14) }
  for (i, r) in range(0, 4).enumerate() { oval(740, 420, 60 - i * 9, 80 - i * 12) }
  for (i, r) in range(0, 3).enumerate() { oval(520, 650, 180 - i * 35, 70 - i * 12) }
  for (i, r) in range(0, 3).enumerate() { oval(300, 720, 130 - i * 25, 42 - i * 8) }
  // 外围高程标注
  for (x, y, s) in ((640, 200, "17"), (650, 170, "19.5"), (700, 320, "22"), (760, 400, "24.5"), (640, 620, "24.5"), (590, 670, "27"), (520, 690, "24.5"), (430, 700, "27"), (340, 720, "27"), (250, 700, "27"), (180, 640, "24.5"), (120, 570, "22.5"), (200, 540, "24.5"), (260, 500, "24.5"), (70, 520, "24.5"), (110, 620, "22.5")) { elev(x, y, s) }
  // 边缘零散曲线
  valley(((40, 330), (100, 350), (160, 330), (230, 360), (270, 410)))
  valley(((680, 480), (740, 520), (780, 560)))
  valley(((760, 360), (780, 420), (790, 480)))
  valley(((60, 600), (100, 650), (130, 700)))
  valley(((600, 760), (700, 740), (790, 690)))

  // ================= 探沟（蓝色/红色） =================
  // 蓝色（2003–2008）
  let btrenches = ((398, 145, 14, 14), (408, 162, 12, 16), (456, 116, 14, 12), (468, 102, 12, 12), (312, 350, 12, 12), (322, 360, 12, 12), (94, 446, 14, 12), (108, 442, 14, 12), (600, 240, 12, 16), (610, 250, 12, 14))
  for (x, y, w, h) in btrenches { draw.rect(P(x, y), P(x + w, y + h), fill: blue, stroke: (paint: ink, thickness: 0.4pt)) }
  // 红色（2009）
  let rtrenches = ((532, 148, 14, 24), (556, 176, 14, 14), (620, 236, 14, 14), (640, 214, 12, 12), (650, 184, 14, 14))
  for (x, y, w, h) in rtrenches { draw.rect(P(x, y), P(x + w, y + h), fill: red, stroke: (paint: ink, thickness: 0.4pt)) }
  // 探沟编号
  draw.content(P(560, 140), text(size: 6.6pt)[ST-S? VI], anchor: "center")
  draw.content(P(536, 196), text(size: 6.4pt)[AG2IV], anchor: "center")
  draw.content(P(684, 210), text(size: 6.4pt)[AGXXX], anchor: "center")
  draw.content(P(560, 222), text(size: 6.4pt)[AJ2XX], anchor: "center")
  draw.content(P(608, 222), text(size: 6.4pt)[AJ2XXI], anchor: "center")

  // ================= 左上标题与图例 =================
  draw.content(P(44, 86), text(size: 9.0pt, weight: "bold")[Gohar Tappe], anchor: "west")
  draw.content(P(44, 114), text(size: 9.0pt, weight: "bold")[Māzandarān], anchor: "west")
  draw.content(P(44, 164), text(size: 8.2pt, weight: "bold")[探沟], anchor: "west")
  draw.rect(P(40, 186), P(58, 204), fill: blue, stroke: (paint: ink, thickness: 0.6pt))
  draw.content(P(68, 195), text(size: 7.8pt)[2003-2008], anchor: "west")
  draw.rect(P(40, 218), P(58, 236), fill: red, stroke: (paint: ink, thickness: 0.6pt))
  draw.content(P(68, 227), text(size: 7.8pt)[2009], anchor: "west")

  // ================= 公路 =================
  draw.line(P(240, 780), P(700, 700), P(820, 670), stroke: lw)
  draw.line(P(250, 790), P(700, 712), P(820, 684), stroke: (paint: ink, thickness: 0.5pt))
  draw.content(P(600, 730), rotate(-11deg, reflow: true, text(size: 7.6pt)[Sāri-Gorgān 道路]), anchor: "center")

  // 外框
  draw.rect(P(6, 6), P(825, 839), stroke: lw)

  // 比例尺 + 指北针
  for (i, s) in ((0, "0 m"), (1, ""), (2, ""), (3, "200 m")) {
    draw.rect(P(540 + i * 50, 800), P(590 + i * 50, 810), fill: if calc.even(i) { ink } else { white }, stroke: (paint: ink, thickness: 0.6pt))
  }
  draw.content(P(540, 792), text(size: 7.0pt)[0 m], anchor: "center")
  draw.content(P(690, 792), text(size: 7.0pt)[200 m], anchor: "center")
  // 指北针
  draw.line(P(782, 806), P(782, 770), stroke: lw)
  draw.line(P(782, 770), P(774, 784), P(782, 780), P(790, 784), close: true, fill: ink, stroke: lw)
  draw.circle(P(782, 800), radius: 9 * u, stroke: lw)
  draw.content(P(782, 800), text(size: 6.4pt)[N], anchor: "center")
})