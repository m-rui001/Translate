// =====================================================================
// 图 8.15 —— 彩陶罐与器物纹饰摹本（1–5）
// 原图：figures/fig_8.15.jpg（1041×743）
// 上部为 5 件陶器（1–5）的器形与纹饰展开/剖面，下部为局部纹饰
// 细部（a–e）、纹样展开图与 0–10 cm 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1041
#let H = 743
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.6pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let thin = (paint: ink, thickness: 0.55pt)
#let lw = (paint: ink, thickness: 1.0pt)
#let gray = rgb("#ededed")

#let lab(x, y, s, sz: 8.0pt) = draw.content(P(x, y), text(size: sz)[#s], anchor: "center")
// 罐/碗轮廓（左右对称）：给定半宽函数点
#let vase_sym(pts, fill: gray) = {
  // pts 为右半轮廓 (x, y)；镜像生成完整闭合
  let full = pts + pts.rev().map(p => (2 * pts.first().at(0) - p.at(0), p.at(1)))
  draw.line(..full.map(((x, y)) => P(x, y)), fill: fill, stroke: lw, close: true)
}
// 纹饰带（水平黑带 + 白色三角/锯齿）
#let band(x1, x2, y, h, kind: "tri") = {
  draw.rect(P(x1, y), P(x2, y + h), fill: ink, stroke: none)
  let n = int((x2 - x1) / 14)
  for i in range(n) {
    let xx = x1 + i * 14 + 4
    if kind == "tri" { draw.line(P(xx, y + h), P(xx + 7, y + 2), P(xx + 14, y + h), fill: white, stroke: none, close: true) }
    else if kind == "dia" { draw.line(P(xx + 7, y), P(xx + 14, y + h / 2), P(xx + 7, y + h), P(xx, y + h / 2), fill: white, stroke: none, close: true) }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上排：5 件陶器 =================
  // 1 号双耳罐（左）
  draw.line(P(70, 70), P(54, 90), P(44, 150), P(48, 220), P(64, 270), P(100, 280), P(136, 270), P(152, 220), P(156, 150), P(146, 90), P(130, 70), stroke: lw, fill: gray, close: true)
  draw.line(P(70, 70), P(60, 58), P(66, 44), P(80, 40), P(100, 40), P(120, 40), P(134, 44), P(140, 58), P(130, 70), stroke: lw, fill: rgb("#fafafa"))
  // 双耳
  draw.line(P(54, 92), P(30, 84), P(24, 118), P(46, 132), stroke: lw)
  draw.line(P(146, 92), P(170, 84), P(176, 118), P(154, 132), stroke: lw)
  // 纹饰：横带 + 菱形
  band(50, 150, 140, 14, kind: "dia"); band(48, 152, 200, 10, kind: "tri")
  for (x, y) in ((80, 170), (120, 170)) { draw.line(P(x, y), P(x + 10, y + 10), P(x, y + 20), P(x - 10, y + 10), close: true, fill: ink, stroke: none) }
  draw.line(P(66, 246), P(134, 246), stroke: thin)
  lab(100, 296, "1")

  // 2 号高颈罐
  draw.line(P(300, 48), P(280, 60), P(270, 80), P(276, 100), P(290, 112), P(286, 150), P(280, 220), P(292, 262), P(320, 272), P(348, 262), P(360, 220), P(354, 150), P(350, 112), P(364, 100), P(370, 80), P(360, 60), P(340, 48), stroke: lw, fill: gray, close: true)
  draw.line(P(300, 48), P(306, 34), P(320, 28), P(334, 34), P(340, 48), stroke: lw)
  band(288, 352, 150, 12, kind: "tri"); band(284, 356, 210, 12, kind: "dia")
  lab(320, 292, "2")

  // 3 号碗（带足）
  draw.line(P(430, 120), P(420, 130), P(416, 155), P(430, 180), P(470, 196), P(510, 180), P(524, 155), P(520, 130), P(510, 120), stroke: lw, fill: gray, close: true)
  draw.line(P(450, 196), P(456, 220), P(484, 220), P(490, 196), stroke: lw, fill: gray)
  band(422, 518, 150, 10, kind: "tri")
  lab(470, 240, "3")

  // 4 号鼓腹罐
  draw.line(P(610, 80), P(580, 100), P(560, 150), P(556, 210), P(580, 280), P(620, 300), P(680, 280), P(704, 210), P(700, 150), P(680, 100), P(650, 80), stroke: lw, fill: gray, close: true)
  draw.line(P(610, 80), P(604, 62), P(620, 52), P(640, 52), P(656, 62), P(650, 80), stroke: lw)
  // 两耳
  draw.line(P(580, 104), P(552, 96), P(544, 136), P(560, 150), stroke: lw)
  draw.line(P(680, 104), P(708, 96), P(716, 136), P(700, 150), stroke: lw)
  band(568, 692, 170, 14, kind: "dia"); band(560, 700, 230, 10, kind: "tri")
  lab(630, 320, "4")

  // 5 号小碗/杯
  draw.line(P(800, 90), P(786, 98), P(780, 130), P(792, 170), P(830, 190), P(868, 170), P(880, 130), P(874, 98), P(860, 90), stroke: lw, fill: gray, close: true)
  draw.line(P(820, 190), P(824, 214), P(836, 214), P(840, 190), stroke: lw)
  band(786, 874, 132, 8, kind: "tri")
  lab(830, 232, "5")

  // ================= 下排：纹饰细部与展开 =================
  // a–e 小图（左侧与右侧）
  // a: 菱形网纹
  draw.rect(P(40, 360), P(160, 440), fill: gray, stroke: lw)
  for i in range(4) { for j in range(3) { draw.line(P(52 + i * 26, 370 + j * 22), P(66 + i * 26, 382 + j * 22), P(52 + i * 26, 394 + j * 22), P(38 + i * 26, 382 + j * 22), close: true, stroke: thin) } }
  lab(100, 456, "a")
  // b: 三角波带
  draw.rect(P(40, 480), P(160, 540), fill: gray, stroke: lw)
  for i in range(7) { draw.line(P(42 + i * 17, 538), P(50 + i * 17, 486), P(58 + i * 17, 538), stroke: lw) }
  lab(100, 556, "b")
  // c: 同心圆/眼纹
  draw.rect(P(40, 580), P(160, 650), fill: gray, stroke: lw)
  for i in range(3) { draw.circle(P(66 + i * 34, 615), radius: 12 * u, stroke: lw); draw.circle(P(66 + i * 34, 615), radius: 5 * u, fill: ink, stroke: none) }
  lab(100, 666, "c")
  // d: 斜线/叶纹
  draw.rect(P(200, 360), P(330, 430), fill: gray, stroke: lw)
  for i in range(5) { draw.line(P(210 + i * 24, 426), P(226 + i * 24, 364), stroke: lw); draw.line(P(222 + i * 24, 426), P(238 + i * 24, 364), stroke: thin) }
  lab(265, 446, "d")
  // e: 网格
  draw.rect(P(200, 480), P(330, 550), fill: gray, stroke: lw)
  for i in range(6) { draw.line(P(204 + i * 22, 482), P(210 + i * 22, 548), stroke: thin); draw.line(P(202, 494 + i * 10), P(328, 490 + i * 10), stroke: thin) }
  lab(265, 566, "e")

  // 大型纹饰展开/对合图（中右）
  draw.rect(P(380, 340), P(720, 620), fill: rgb("#f7f7f7"), stroke: lw)
  // 中央竖轴
  draw.line(P(550, 344), P(550, 616), stroke: (paint: ink, thickness: 0.6pt, dash: (6pt, 4pt)))
  // 左半：大菱形 + 三角
  for (y, s) in ((360, 42), (450, 52), (540, 44)) {
    draw.line(P(420, y), P(475, y - 18), P(530, y), P(475, y + 18), close: true, stroke: lw)
    draw.line(P(442, y), P(475, y - 9), P(508, y), P(475, y + 9), close: true, fill: ink, stroke: none)
  }
  for i in range(4) { draw.line(P(392 + i * 8, 592), P(400 + i * 8, 620), stroke: lw) }
  // 右半：连续菱形与眼纹
  for (x, y) in ((610, 390), (670, 390), (640, 450), (610, 510), (670, 510), (640, 570)) {
    draw.line(P(x - 26, y), P(x, y - 30), P(x + 26, y), P(x, y + 30), close: true, stroke: lw)
    draw.circle(P(x, y), radius: 8 * u, stroke: lw); draw.circle(P(x, y), radius: 3 * u, fill: ink, stroke: none)
  }
  draw.rect(P(440, 378), P(520, 420), fill: ink, stroke: none)
  for i in range(5) { draw.line(P(446 + i * 14, 418), P(453 + i * 14, 380), P(460 + i * 14, 418), fill: white, stroke: none, close: true) }

  // 右侧独立纹饰块（f–h）
  draw.rect(P(780, 360), P(940, 440), fill: gray, stroke: lw)
  for i in range(6) { draw.line(P(790 + i * 24, 438), P(800 + i * 24, 362), P(810 + i * 24, 438), stroke: lw) }
  lab(860, 456, "f")
  draw.rect(P(780, 480), P(940, 560), fill: gray, stroke: lw)
  for i in range(5) { draw.line(P(790 + i * 28, 558), P(802 + i * 28, 482), P(814 + i * 28, 558), stroke: lw) }
  lab(860, 576, "g")
  draw.rect(P(780, 600), P(940, 660), fill: gray, stroke: lw)
  for i in range(4) { draw.circle(P(810 + i * 36, 630), radius: 12 * u, stroke: lw) }
  lab(860, 676, "h")

  // 比例尺 0–10 cm
  for i in range(0, 3) {
    draw.rect(P(380 + i * 30, 710), P(410 + i * 30, 716), fill: if calc.even(i) { ink } else { white }, stroke: thin)
    draw.content(P(380 + i * 30, 702), text(size: 6.0pt)[#(i * 5)], anchor: "center")
  }
  draw.content(P(470, 714), text(size: 6.2pt)[cm], anchor: "west")
})