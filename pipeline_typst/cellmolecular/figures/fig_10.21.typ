// =====================================================================
// 图 10.21 —— 45S rDNA 转录单元加工为 3 种成熟 rRNA（CeTZ 手工重绘）
// 原图：fig_10.21.png（1358×878 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1358
#let H = 878
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let blue = rgb("#1A1AE8")
#let green = rgb("#0A8A1A")
#let step(n, y) = draw.content(P(45, y), text(size: 7.81pt, weight: "bold", fill: blue, str(n)), anchor: "center")
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(679, 42), text(size: 8.25pt, weight: "bold", fill: ink)[45S rDNA #emph[转录单位] transcribed as], anchor: "center")
  draw.content(P(679, 112), text(size: 8.25pt, weight: "bold", fill: ink)[前体被加工成3种成熟的rRNA：], anchor: "center")
  // ---- 第 1 行：串联 45S 单元 ----
  step(1, 218)
  for x in (160, 465, 770, 1075) {
    draw.rect(P(x, 185), P(x + 150, 237), fill: white, stroke: rgb("#4A4A8A"))
    draw.content(P(x + 75, 211), text(size: 6.51pt, weight: "bold", fill: ink)[45S], anchor: "center")
  }
  for x0 in (120, 610, 920, 1235) {
    draw.line(P(x0, 211), P(x0 + 35, 211), stroke: 2pt)
  }
  draw.line(P(215, 211), P(385, 211), stroke: 4pt)
  draw.line(P(520, 211), P(690, 211), stroke: 4pt)
  draw.line(P(825, 211), P(995, 211), stroke: 4pt)
  // 展开线
  draw.line(P(470, 245), P(90, 355), stroke: 2pt)
  draw.line(P(620, 245), P(1280, 355), stroke: 2pt)
  // ---- 第 2 行：45S 前体 ----
  step(2, 405)
  draw.content(P(625, 300), text(size: 7.81pt, weight: "bold", fill: ink)[转录的间隔区RNA], anchor: "center")
  draw.line(P(410, 335), P(540, 335), stroke: 2pt)
  draw.line(P(540, 345), P(600, 345), stroke: 2pt)
  draw.line(P(780, 345), P(855, 345), stroke: 2pt)
  draw.content(P(600, 332), text(size: 7.81pt, weight: "bold", fill: ink)[5.8S], anchor: "center")
  for x in (800, 1180) {
    draw.rect(P(x, 372), P(x + 250, 428), stroke: stroke(paint: blue, thickness: 2.4pt), fill: white)
  }
  draw.rect(P(90, 372), P(405, 428), stroke: stroke(paint: blue, thickness: 2.4pt), fill: white)
  draw.rect(P(610, 372), P(770, 428), stroke: stroke(paint: blue, thickness: 2.4pt), fill: white)
  draw.line(P(405, 400), P(610, 400), stroke: stroke(paint: blue, thickness: 4pt))
  draw.line(P(770, 400), P(800, 400), stroke: stroke(paint: blue, thickness: 4pt))
  draw.line(P(1050, 400), P(1180, 400), stroke: stroke(paint: blue, thickness: 4pt))
  draw.content(P(248, 400), text(size: 6.95pt, weight: "bold", fill: ink)[18S], anchor: "center")
  draw.content(P(690, 400), text(size: 6.95pt, weight: "bold", fill: ink)[5.8S], anchor: "center")
  draw.content(P(955, 400), text(size: 6.95pt, weight: "bold", fill: ink)[28S], anchor: "center")
  // 虚线延伸
  for x in (38, 1320) {
    draw.line(P(x, 400), P(x + 18, 400), stroke: 1.6pt)
  }
  // 转录箭头
  draw.line(P(625, 445), P(625, 565), stroke: 3pt)
  draw.line(P(610, 545), P(625, 567), P(640, 545), stroke: 3pt)
  draw.content(P(680, 520), text(size: 7.81pt, weight: "bold", fill: ink)[转录], anchor: "west")
  // ---- 第 3 行：未加工前体 ----
  step(3, 618)
  draw.rect(P(85, 595), P(400, 650), stroke: stroke(paint: green, thickness: 2.4pt))
  draw.rect(P(605, 595), P(705, 650), stroke: stroke(paint: green, thickness: 2.4pt))
  draw.rect(P(815, 595), P(1310, 650), stroke: stroke(paint: green, thickness: 2.4pt))
  draw.line(P(400, 622), P(605, 622), stroke: stroke(paint: green, thickness: 4pt))
  draw.line(P(705, 622), P(815, 622), stroke: stroke(paint: green, thickness: 4pt))
  // 三条切割箭头
  draw.line(P(260, 660), P(260, 800), stroke: 3pt)
  draw.line(P(245, 780), P(260, 802), P(275, 780), stroke: 3pt)
  draw.line(P(640, 660), P(640, 800), stroke: 3pt)
  draw.line(P(625, 780), P(640, 802), P(655, 780), stroke: 3pt)
  draw.line(P(1050, 660), P(1050, 800), stroke: 3pt)
  draw.line(P(1035, 780), P(1050, 802), P(1065, 780), stroke: 3pt)
  draw.content(P(650, 735), text(size: 7.81pt, weight: "bold", fill: ink)[特异性rRNA核酸内切酶], anchor: "center")
  // ---- 第 4 行：三种成熟 rRNA ----
  step(4, 835)
  // 18S rRNA
  draw.bezier(P(175, 828), P(230, 820), P(280, 848), P(340, 832), stroke: stroke(paint: green, thickness: 4pt))
  draw.bezier(P(340, 832), P(390, 822), P(430, 842), P(475, 835), stroke: stroke(paint: green, thickness: 4pt))
  draw.content(P(320, 862), text(size: 7.38pt, weight: "bold", fill: ink)[18S rRNA], anchor: "center")
  // 5.8S rRNA
  draw.bezier(P(610, 832), P(625, 826), P(640, 838), P(655, 830), stroke: stroke(paint: green, thickness: 4pt))
  draw.content(P(635, 862), text(size: 7.38pt, weight: "bold", fill: ink)[5.8S rRNA], anchor: "center")
  // 28S rRNA
  draw.bezier(P(745, 835), P(800, 810), P(860, 828), P(920, 820), stroke: stroke(paint: green, thickness: 4pt))
  draw.bezier(P(920, 820), P(1000, 810), P(1080, 835), P(1150, 828), stroke: stroke(paint: green, thickness: 4pt))
  draw.bezier(P(1150, 828), P(1200, 822), P(1250, 840), P(1290, 825), stroke: stroke(paint: green, thickness: 4pt))
  draw.content(P(1020, 862), text(size: 7.38pt, weight: "bold", fill: ink)[28S rRNA], anchor: "center")
})
