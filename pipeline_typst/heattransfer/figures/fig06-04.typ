// 图 6.4 具有锐利前缘的长平表面上的边界层
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15.64cm, height: 8.21cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 1745
#let ph = 953
#let u = 15.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.1pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // ============ 上半：层流区局部速度剖面 ============
  arrow((215, 285), (215, 35), stroke: 2.0pt)
  L(195, 40, [y], size: 12pt)
  // 平板与剖面线
  draw.line(P(150, 280), P(515, 280), stroke: 3.2pt)
  for k in range(0, 34) {
    let x = 155 + k * 11
    draw.line(P(x, 282), P(x - 12, 296), stroke: 1.2pt)
  }
  // 速度剖面曲线
  let prof = ()
  for i in range(0, 31) {
    let s = i / 30.0
    let yy = 280 - 200 * s
    let un = 1.5 * s - 0.5 * s * s * s
    prof = prof + (P(215 + 95 * un, yy),)
  }
  draw.line(..prof, stroke: 2.6pt)
  draw.line(P(310, 80), P(310, 210), stroke: 1.4pt)
  // 水平速度箭头
  for yy in (95, 125, 155, 185, 212, 238, 260) {
    let s = (280 - yy) / 200.0
    let un = calc.min(1.0, 1.5 * s - 0.5 * s * s * s)
    arrow((215, yy), (315 + 0 * un, yy), stroke: 1.8pt)
  }
  // y = δ 虚线
  draw.line(P(145, 185), P(345, 185), stroke: 1.3pt, dash: (12pt, 8pt))
  L(80, 185, $y = delta$, size: 13pt)
  // 轴标注
  L(215, 335, [0], size: 12pt)
  arrow((215, 315), (355, 315), stroke: 2.0pt)
  L(370, 318, [u], size: 12pt)
  L(310, 355, $u_infinity$, size: 12pt)
  arrow((505, 272), (565, 272), stroke: 2.6pt)
  L(600, 272, $"Re"_x$, size: 15pt)
  // 标题文字
  L(380, 100, [典型局部速度剖面], size: 16pt, anchor: "start")
  L(380, 150, [层流区], size: 16pt, anchor: "start")

  // ============ 下半：边界层沿 x 的发展 ============
  // 平板
  draw.line(P(275, 650), P(1455, 650), stroke: 3.6pt)
  for k in range(0, 82) {
    let x = 280 + k * 14.3
    draw.line(P(x, 652), P(x - 18, 672), stroke: 1.2pt)
  }
  // y 轴
  arrow((280, 650), (280, 430), stroke: 2.2pt)
  L(260, 430, [y], size: 12pt)
  L(195, 730, $"Re"_x = 0$, size: 15pt)
  // 来流 u∞ 箭头
  for yy in (490, 520, 550, 580) {
    arrow((40, yy), (155, yy), stroke: 2.4pt)
  }
  L(85, 470, $u_infinity$, size: 13pt)
  // 边界层外缘曲线：层流段缓升，转捩段起伏，湍流段增厚
  let bl = ()
  let samples = ((275, 648), (360, 628), (450, 606), (525, 584), (600, 566), (680, 552), (760, 540), (800, 548), (845, 530), (890, 522), (930, 500), (980, 498), (1030, 488), (1100, 482), (1180, 470), (1260, 472), (1340, 462), (1400, 460), (1455, 450))
  for p in samples { bl = bl + (P(p.at(0), p.at(1)),) }
  draw.line(..bl, stroke: 2.2pt)
  // 湍流区内的小涡线示意
  for k in range(0, 28) {
    let x = 900 + k * 20
    let y = 620 - k * 5.0 - 15 * calc.sin(k * 1.7)
    let r = 14
    draw.line(P(x - r, y), P(x, y - r * 0.7), P(x + r, y), P(x, y + r * 0.6), P(x - r * 0.7, y + 2), stroke: 1.3pt)
  }
  // 三条分界竖线（转捩起点、充分发展湍流、右侧标记）
  draw.line(P(532, 480), P(532, 650), stroke: 1.3pt)
  draw.line(P(890, 420), P(890, 650), stroke: 1.3pt)
  // 区间双向箭头与文字
  draw.line(P(560, 400), P(870, 400), stroke: 1.4pt)
  arrow((660, 400), (560, 400), stroke: 1.4pt)
  arrow((780, 400), (870, 400), stroke: 1.4pt)
  L(710, 350, [湍流斑], size: 13pt)
  L(710, 390, [生成并扩展], size: 13pt)
  L(1040, 350, [充分湍流], size: 13pt)
  L(1040, 390, [边界层], size: 13pt)
  // Laminar flow regime
  L(420, 470, [层流], size: 13pt)
  L(420, 510, [流态], size: 13pt)
  arrow((440, 525), (440, 610), stroke: 1.6pt)
  // 各 Re_x 条件
  L(570, 690, $"Re"_x >= 30,000$, size: 15pt)
  L(985, 690, $"Re"_x < 4 times 10^6$, size: 15pt)
  // δ 公式与引线
  draw.line(P(480, 708), P(470, 708), P(470, 760), P(560, 760), stroke: 1.4pt)
  arrow((470, 708), (470, 660), stroke: 1.4pt)
  L(690, 790, $delta = (4.92 x) \/ sqrt("Re"_x)$, size: 18pt)
  // 右侧 Re_x 公式
  arrow((1455, 650), (1505, 650), stroke: 2.2pt)
  L(1510, 650, $"Re"_x$, size: 15pt)
  L(1660, 635, $= (u_infinity x) \/ nu$, size: 16pt)
  // 粘性底层
  draw.circle(P(1020, 636), radius: 10 * u, fill: black, stroke: none)
  draw.line(P(1020, 640), P(1230, 760), P(1250, 760), stroke: 1.6pt)
  draw.line(P(1240, 740), P(1240, 880), stroke: 2.4pt)
  L(1120, 820, [黏性], size: 13pt)
  L(1120, 860, [底层], size: 13pt)
})
