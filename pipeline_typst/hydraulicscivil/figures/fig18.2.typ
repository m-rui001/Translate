// =====================================================================
// 图 18.2 —— 闸墩/曲面剖面的静水压力、浮力与合力几何分析
// 原图：figures/fig18.2.png（1215×673）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1215
#let H = 673
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.5pt, lang: "zh", region: "cn")

#let wblue = rgb("#1a5fc1")
#let green = rgb("#1a9a3a")
#let red = rgb("#e00000")
#let ddot = (6pt, 3pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 底部基线
  draw.line(P(10, 610), P(780, 610), stroke: st(ink, 3.0pt))

  // ---------------- 左侧水压力分布 ----------------
  draw.line(P(165, 85), P(165, 610), stroke: st(ink, 1.4pt))
  let yy-list = (95, 140, 185, 230, 275, 320, 365, 410, 455, 500, 545, 585)
  let len-list = (72, 80, 86, 92, 98, 102, 104, 100, 92, 80, 66, 50)
  for i in range(12) {
    let yy = yy-list.at(i)
    let x1 = 165 - len-list.at(i)
    arr((x1, yy), (162, yy), col: wblue, t: 1.2pt, scale: 0.5)
  }
  txt(45, 612, [$ρ g h$], size: 14pt, fill: wblue)
  txt(110, 360, [0.887m], size: 13pt)
  txt(88, 392, [$F_w$], size: 15pt, fill: wblue)
  draw.line(P(150, 380), P(150, 430), stroke: st(wblue, 1.5pt))
  draw.line(P(175, 375), P(175, 435), stroke: st(wblue, 1.5pt))
  // 2.440m 竖向尺寸
  draw.line(P(220, 410), P(220, 610), stroke: st(ink, 1.3pt))
  draw.line(P(210, 420), P(230, 400), stroke: st(ink, 1.3pt))
  draw.line(P(210, 618), P(230, 598), stroke: st(ink, 1.3pt))
  txt(200, 510, [2.440m], size: 13pt, anchor: "east")

  // ---------------- 中间几何剖面（x≈310） ----------------
  draw.line(P(385, 55), P(385, 650), stroke: st(ink, 1.2pt, dash: (5pt, 4pt)))
  draw.line(P(512, 130), P(512, 650), stroke: st(ink, 1.2pt, dash: (5pt, 4pt)))
  // 外轮廓（黑）
  draw.catmull(P(385, 65), P(370, 160), P(370, 250), P(340, 285),
    P(290, 310), P(270, 380), P(255, 430), P(285, 520), P(330, 610),
    stroke: st(ink, 1.8pt))
  // 内轮廓（绿）
  draw.catmull(P(305, 285), P(270, 300), P(252, 360), P(250, 420),
    P(280, 510), P(340, 610), stroke: st(green, 1.8pt))
  // 红色弧（荷载）
  draw.catmull(P(250, 420), P(275, 520), P(310, 570), P(340, 610),
    stroke: st(red, 2.0pt))
  // 半径线
  draw.line(P(255, 420), P(315, 250), stroke: st(ink, 1.4pt))
  draw.line(P(250, 420), P(500, 395), stroke: st(ink, 1.4pt))
  draw.line(P(340, 610), P(505, 400), stroke: st(red, 1.8pt))
  txt(190, 300, [$r_"oo" = 1.548"m"$], size: 12pt)
  txt(190, 360, [$r = 1.60"m"$], size: 12pt, fill: green)
  txt(245, 400, [0.936m], size: 12pt)
  txt(360, 430, [$R_"oo" = 2.085"m"$], size: 12pt)
  txt(395, 500, [$R = 3.262"m"$], size: 12pt, fill: red)
  txt(285, 318, [46.5°], size: 12pt)
  txt(465, 385, [48.8°], size: 12pt)
  // 顶部与右侧尺寸
  txt(200, 48, [0.683m], size: 13pt)
  txt(332, 28, [0.501m], size: 13pt)
  txt(378, 48, [0.127m], size: 13pt)
  txt(345, 100, [0.374m], size: 13pt)
  txt(345, 170, [0.662m], size: 13pt)
  txt(335, 235, [0.902m], size: 13pt)
  txt(330, 320, [1.236m], size: 13pt)
  txt(520, 375, [0.457m], size: 13pt)
  txt(535, 520, [2.301m], size: 13pt)
  // 底部尺寸 2.312m
  draw.line(P(300, 640), P(510, 640), stroke: st(ink, 1.3pt))
  draw.line(P(300, 640), P(310, 630), stroke: st(ink, 1.3pt))
  draw.line(P(510, 640), P(500, 630), stroke: st(ink, 1.3pt))
  txt(405, 660, [2.312m], size: 13pt)

  // ---------------- 右侧几何剖面（x≈700） ----------------
  draw.line(P(752, 50), P(752, 610), stroke: st(ink, 1.2pt, dash: (5pt, 4pt)))
  draw.catmull(P(752, 65), P(705, 170), P(675, 260), P(668, 340),
    P(680, 450), P(712, 560), P(728, 610), stroke: st(ink, 1.8pt))
  draw.catmull(P(675, 470), P(700, 545), P(720, 600), P(728, 610),
    stroke: st(red, 2.0pt))
  txt(730, 35, [0.084m], size: 13pt)
  txt(740, 108, [0.417m], size: 13pt)
  txt(720, 212, [0.855m], size: 13pt)
  txt(700, 282, [1.515m], size: 13pt)
  txt(710, 342, [0.969m], size: 13pt)
  txt(710, 405, [0.940m], size: 13pt)
  txt(705, 490, [1.192m], size: 13pt)

  // ---------------- 最右荷载/浮力面积 ----------------
  // 红色荷载三角
  pl(((1030, 78), (1105, 78), (1035, 175)), fill: red, stroke: st(ink, 1.2pt), close: true)
  // 绿色浮力面积
  let green-pts = ((950, 610), (948, 560), (942, 500), (940, 430), (945, 360),
    (958, 300), (978, 250), (1002, 210), (1025, 180), (1035, 175),
    (1035, 610))
  pl(green-pts, fill: rgb("#3ba64a"), stroke: st(ink, 1.4pt), close: true)
  // 水平分界线与 × 标记
  for yy in (180, 220, 340, 440, 560) {
    draw.line(P(940, yy), P(1030, yy), stroke: st(ink, 1.1pt))
  }
  for (xx, yy) in ((1010, 105), (1005, 155), (960, 270), (990, 320), (980, 400), (990, 470), (960, 550)) {
    draw.line(P(xx - 6, yy - 6), P(xx + 6, yy + 6), stroke: st(ink, 1.2pt))
    draw.line(P(xx - 6, yy + 6), P(xx + 6, yy - 6), stroke: st(ink, 1.2pt))
  }
  txt(900, 62, [$A = 0.024"m"^2$], size: 12pt)
  txt(1000, 105, [荷载], size: 12pt, fill: red)
  txt(920, 145, [浮力], size: 12pt, fill: green)
  txt(890, 100, [$A = 0.353"m"^2$], size: 12pt)
  txt(960, 190, [$A = 0.308"m"^2$], size: 12pt)
  txt(835, 292, [$A = 0.077"m"^2$], size: 12pt)
  txt(1035, 292, [$A = 1.001"m"^2$], size: 12pt)
  txt(1030, 400, [$A = 1.142"m"^2$], size: 12pt)
  txt(860, 490, [$A = 0.337"m"^2$], size: 12pt)
})
