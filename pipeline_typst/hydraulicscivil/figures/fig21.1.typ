// =====================================================================
// 图 21.1 —— 区域水系与输水线路示意（Isar、AWK、MK、basin、UP1）
// 原图：figures/fig21.1.png（1018×782）为谷歌地图风格示意图。
// 红线：AWK（Alter Werkkanal，L=2275 m、L=1600 m、aqueduct）；
// 蓝线/青线：MK 与 basin；标出 Isar Weir 与 UP1。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1018
#let H = 782
#let k = kit(W, H, wcm: 13.0)
#let (P, txt, curve, u) = (k.P, k.txt, k.curve, k.u)

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let blue = rgb("#4d9fe6")
#let cyan = rgb("#18a6d8")
#let red = rgb("#d81c24")
#let green = rgb("#cfe0c8")
#let yellow = rgb("#eec84a")
#let bg = rgb("#f2efe6")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: bg, stroke: none)

  // 绿色地块（示意）
  draw.line(P(300, 25), P(620, 40), P(700, 90), P(760, 210), P(650, 140), P(520, 120),
    P(430, 70), close: true, fill: green, stroke: none)
  draw.line(P(720, 380), P(940, 340), P(1000, 520), P(990, 720), P(860, 760), P(760, 620),
    close: true, fill: green, stroke: none)
  // 水域/水塘（蓝色块）
  for (cx, cy, rx, ry) in (
    (515, 460, 165, 170), (950, 530, 55, 75), (760, 700, 45, 35),
    (650, 760, 40, 20), (860, 690, 30, 20), (215, 405, 22, 35),
  ) {
    draw.line(..range(25).map(i => {
      let a = 2 * calc.pi * i / 24
      P(cx + rx * calc.cos(a), cy + ry * calc.sin(a))
    }), close: true, fill: rgb("#a9c9f5"), stroke: none)
  }
  // 黄色道路
  draw.line(P(230, 760), P(320, 700), P(450, 640), P(620, 560), P(760, 480), P(900, 420),
    P(990, 390), stroke: st(yellow, 5.0pt))
  draw.line(P(660, 740), P(720, 640), P(780, 560), P(820, 500), P(880, 415),
    P(890, 320), stroke: st(yellow, 5.0pt))
  draw.line(P(730, 560), P(790, 520), P(830, 520), stroke: st(yellow, 5.0pt))

  // Isar 河道（左侧浅蓝带）
  curve(((15, 100), (40, 160), (55, 260), (45, 380), (30, 470), (50, 590),
    (65, 690), (40, 735), (25, 750)), stroke: st(blue, 10.0pt))
  // MK（深蓝 + 青）
  draw.line(P(410, 725), P(395, 620), P(370, 520), P(390, 460), P(470, 370),
    P(505, 310), P(525, 285), stroke: st(rgb("#1b7ec0"), 6.0pt))
  draw.line(P(520, 290), P(480, 320), P(430, 400), P(395, 470), P(380, 540),
    P(395, 640), P(410, 725), stroke: st(cyan, 3.6pt))

  // AWK 红线
  draw.line(P(75, 720), P(140, 690), P(250, 590), P(360, 480), P(450, 360),
    P(500, 305), P(560, 290), P(600, 265), P(700, 180), P(800, 130), P(900, 85),
    P(930, 65), stroke: st(red, 7.0pt))

  // Isar Weir
  draw.line(P(30, 692), P(98, 682), stroke: st(ink, 7.0pt))
  draw.line(P(85, 670), P(115, 700), stroke: st(ink, 5.0pt))
  // UP1
  draw.line(P(928, 58), P(948, 84), stroke: st(ink, 2.4pt))
  draw.line(P(938, 52), P(958, 78), stroke: st(ink, 2.4pt))

  // 箭头与斜尺寸线
  draw.line(P(282, 492), P(330, 428), stroke: st(ink, 2.2pt),
    mark: (end: "triangle", scale: 0.9, fill: ink))
  draw.line(P(690, 130), P(742, 96), stroke: st(ink, 2.2pt),
    mark: (end: "triangle", scale: 0.9, fill: ink))
  draw.line(P(432, 422), P(468, 380), stroke: st(ink, 2.2pt),
    mark: (end: "triangle", scale: 0.9, fill: ink))

  // 文字标注
  txt(50, 426, [伊萨尔], size: 15pt)
  txt(80, 640, [伊萨尔], size: 14pt)
  txt(80, 668, [堰], size: 14pt)
  txt(280, 570, [AWK], size: 15pt)
  txt(285, 402, [L=2275m], size: 15pt)
  txt(465, 258, [渡槽], size: 14pt)
  txt(775, 165, [L=1600m], size: 15pt)
  txt(585, 390, [水池], size: 15pt)
  txt(945, 58, [UP1], size: 14pt, weight: "bold")
  txt(400, 705, [MK], size: 15pt)
  txt(890, 752, [www.maps.google.com], size: 13pt)
})
