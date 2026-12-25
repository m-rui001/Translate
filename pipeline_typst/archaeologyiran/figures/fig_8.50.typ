// =====================================================================
// 图 8.50 —— 遗址大型建筑平面（编号 1–25）
// 原图：figures/fig_8.50.jpg（1092×363）
// 带网格坐标（10–14 / JG–KH）的斜向建筑群：粗斜线填充墙体、
// 石铺庭院、柱础与编号 1–25；附指北针和 0–10 m 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1092
#let H = 363
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.0pt, lang: "zh", region: "cn")

#let ink = rgb("#222222")
#let thin = (paint: ink, thickness: 0.45pt)
#let grid = (paint: rgb("#777777"), thickness: 0.45pt)

// 粗墙（黑灰填充 + 斜线纹理）
#let hwall(x1, y1, x2, y2, th: 8) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: rgb("#3d3d3d"), thickness: th * u * 1cm, cap: "butt"))
  let len = calc.sqrt((x2 - x1) * (x2 - x1) + (y2 - y1) * (y2 - y1))
  let n = int(len / 7)
  for i in range(n) {
    let t = (i + 0.5) / n
    let x = x1 + (x2 - x1) * t; let y = y1 + (y2 - y1) * t
    draw.line(P(x - 2, y - 2), P(x + 2, y + 2), stroke: (paint: rgb("#bdbdbd"), thickness: 0.5pt))
  }
}
#let lab(x, y, s, sz: 6.6pt) = draw.content(P(x, y), text(size: sz)[#s], anchor: "center")
#let column(x, y, r: 7) = { draw.circle(P(x, y), radius: r * u, fill: white, stroke: (paint: ink, thickness: 0.9pt)); draw.circle(P(x, y), radius: (r - 3) * u, fill: rgb("#666666"), stroke: none) }

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 网格与坐标 =================
  for x in (90, 290, 520, 760, 1010) { draw.line(P(x, 8), P(x, 340), stroke: grid) }
  for y in (85, 205, 335) { draw.line(P(20, y), P(1070, y), stroke: grid) }
  // 网格编号
  for (x, s) in ((90, "10"), (290, "11"), (520, "12"), (760, "13"), (1010, "14")) { draw.content(P(x + 14, 16), text(size: 5.4pt)[#s], anchor: "center") }
  for (y, s) in ((85, "JG"), (205, "KG"), (335, "LH")) { draw.content(P(70, y - 6), text(size: 5.4pt)[#s], anchor: "center") }
  for (x, s) in ((250, "JH"), (480, "KH"), (720, "KJ"), (960, "LH")) { draw.content(P(x, 205), text(size: 5.2pt)[#s], anchor: "center") }

  // ================= 外围虚线轮廓 =================
  draw.line(P(340, 35), P(450, 12), P(560, 22), P(710, 70), P(850, 120), P(980, 200), P(940, 290), P(760, 340), P(560, 345), P(420, 300), P(360, 210), close: true, stroke: (paint: rgb("#888888"), thickness: 0.6pt, dash: (5pt, 3pt)))

  // ================= 主要墙体 =================
  // 中央斜向长方形院落
  hwall(520, 160, 700, 270, th: 8)
  hwall(700, 270, 800, 190, th: 8)
  hwall(800, 190, 640, 80, th: 7)
  hwall(640, 80, 520, 160, th: 7)
  // 内院柱列
  for (x, y) in ((590, 160), (630, 185), (670, 210), (710, 225), (745, 210), (720, 175), (680, 150), (640, 125)) { column(x, y) }
  // 西北房间群（6,7,8,9）
  hwall(340, 120, 480, 70, th: 7)
  hwall(480, 70, 540, 60, th: 6)
  hwall(480, 70, 470, 180, th: 6)
  hwall(340, 120, 350, 210, th: 6)
  hwall(350, 210, 470, 180, th: 6)
  // 小房间 5,15,16,17
  hwall(430, 30, 500, 22, th: 5); hwall(500, 22, 520, 50, th: 5); hwall(520, 50, 450, 70, th: 5); hwall(450, 70, 430, 30, th: 5)
  hwall(390, 60, 450, 70, th: 4); hwall(390, 60, 380, 100, th: 4); hwall(380, 100, 430, 110, th: 4)
  // 东北房间群（10,11,12,13,14）
  hwall(700, 50, 780, 30, th: 6); hwall(780, 30, 830, 80, th: 6)
  hwall(830, 80, 900, 150, th: 6); hwall(900, 150, 940, 140, th: 6)
  hwall(780, 30, 800, 110, th: 5); hwall(800, 110, 890, 150, th: 5)
  // 东侧房间 2,24,23
  hwall(830, 120, 960, 150, th: 6); hwall(960, 150, 990, 230, th: 6)
  hwall(990, 230, 900, 310, th: 6); hwall(900, 310, 760, 330, th: 6)
  hwall(830, 120, 830, 190, th: 5)
  // 南侧房间 19,20,21,22
  hwall(640, 240, 760, 310, th: 7); hwall(760, 310, 760, 340, th: 5); hwall(640, 240, 600, 310, th: 5)
  hwall(600, 310, 760, 330, th: 6)
  // 西南房间 3,4,25
  hwall(170, 175, 330, 160, th: 6); hwall(330, 160, 320, 260, th: 6); hwall(320, 260, 170, 280, th: 6); hwall(170, 175, 160, 250, th: 6)
  hwall(160, 250, 200, 320, th: 5); hwall(200, 320, 330, 310, th: 5)
  // 门道缺口
  for (x, y, dx, dy) in ((500, 160, 18, 8), (650, 250, 16, -14), (750, 200, 14, -12), (430, 110, 16, -6), (820, 160, 0, 16), (700, 300, 18, -6)) { draw.line(P(x, y), P(x + dx, y + dy), stroke: (paint: white, thickness: 4pt)) }

  // 石铺区（点状）
  for (x1, y1, x2, y2) in ((560, 180, 700, 260), (760, 240, 850, 300), (410, 170, 450, 230), (680, 280, 740, 320)) {
    let st = int(x1) + int(y1)
    for i in range(55) {
      st = calc.rem(st * 1103515245 + 12345, 2147483648)
      let fx = calc.rem(st, 1000) / 1000
      st = calc.rem(st * 1103515245 + 12345, 2147483648)
      let fy = calc.rem(st, 1000) / 1000
      draw.circle(P(x1 + (x2 - x1) * fx, y1 + (y2 - y1) * fy), radius: 3 * u, stroke: (paint: rgb("#555555"), thickness: 0.45pt))
    }
  }

  // 编号 1–25
  for (x, y, s) in ((650, 180, "1"), (860, 210, "2"), (250, 230, "3"), (220, 280, "4"), (470, 45, "5"), (430, 85, "6"), (390, 160, "7"), (430, 210, "8"), (470, 245, "9"), (750, 70, "10"), (820, 100, "11"), (870, 120, "12"), (860, 150, "13"), (780, 110, "14"), (470, 30, "15"), (430, 45, "16"), (390, 70, "17"), (350, 120, "18"), (660, 285, "19"), (700, 320, "20"), (820, 320, "21"), (850, 290, "22"), (950, 270, "23"), (950, 180, "24"), (330, 300, "25")) { lab(x, y, s) }

  // 剖面线 A–A', B–B'
  draw.line(P(440, 80), P(1000, 150), stroke: (paint: ink, thickness: 0.6pt, dash: (6pt, 3pt)))
  draw.content(P(430, 80), text(size: 6.0pt)[A], anchor: "east"); draw.content(P(1010, 152), text(size: 6.0pt)[A′], anchor: "west")
  draw.line(P(600, 50), P(760, 340), stroke: (paint: ink, thickness: 0.6pt, dash: (6pt, 3pt)))
  draw.content(P(600, 42), text(size: 6.0pt)[B], anchor: "center"); draw.content(P(770, 342), text(size: 6.0pt)[B′], anchor: "center")

  // 指北针（左侧）
  draw.line(P(20, 240), P(20, 180), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(20, 180), P(12, 205), P(20, 198), P(28, 205), close: true, fill: ink, stroke: thin)
  draw.content(P(20, 160), text(size: 6.4pt)[N], anchor: "center")

  // 比例尺 0–10 m
  draw.line(P(1000, 345), P(1070, 345), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(1000, 340), P(1000, 350), stroke: thin); draw.line(P(1070, 340), P(1070, 350), stroke: thin)
  draw.content(P(1000, 332), text(size: 5.6pt)[0], anchor: "center")
  draw.content(P(1070, 332), text(size: 5.6pt)[10 m], anchor: "center")
})