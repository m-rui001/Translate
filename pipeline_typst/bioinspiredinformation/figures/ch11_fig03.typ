// =====================================================================
//  图 ch11_fig03 —— CO2 激光直写柔性 ZnO/CNT 气体传感器
//  (a)-(c) 制备过程照片；(d) 激光扫描与功能分区截面示意；
//  (e)-(f) 柔性器件弯折与叉指电极实物照片（照片以矢量示意近似）
//  原图：figures/ch11_fig03.png（685×749）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray

#let kit = kit(685, 749, wcm: 14.0)
#let (P, rect, circle, ln, arr, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.curve, kit.txt, kit.u)
#set page(width: 14.0cm, height: 749 * u * 1cm, margin: 0pt)
#let poly(pts, fill: none, stroke: none) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let photo-bg = rgb("#c8c8c8")
#let mesh = rgb("#3a3a3a")
#let dark = rgb("#383838")
#let purple = rgb("#5b2c83")

// 用短乱线簇示意 CNT 网络
#let cnt-net(x0, y0, x1, y1, n: 90, seed: 1) = {
  let rf(k) = calc.rem((k + 1) * (seed * 37 + 11) * 1103515245 + 12345, 2147483647) / 2147483647
  for i in range(n) {
    let x = x0 + rf(i * 4) * (x1 - x0)
    let y = y0 + rf(i * 4 + 1) * (y1 - y0)
    let a = rf(i * 4 + 2) * 6.28
    let l = 5 + rf(i * 4 + 3) * 9
    draw.line(P(x, y), P(x + l * calc.cos(a), y + l * calc.sin(a) * 0.55), stroke: st(mesh, 0.45pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(685, 749), fill: white, stroke: none)

  // ---------- (a) 玻璃基底上的 ZnO 薄膜 ----------
  txt(6, 24, [(a)], size: 15pt)
  rect(20, 28, 112, 272, fill: photo-bg, stroke: st(gray, 0.6pt))
  rect(38, 40, 94, 256, fill: rgb("#f2f2f2"), stroke: st(rgb("#555555"), 2pt))
  rect(50, 150, 90, 250, fill: rgb("#e4e4e4"), stroke: none)

  // ---------- (b) 培养皿中薄膜样品 ----------
  txt(142, 24, [(b)], size: 15pt)
  rect(170, 35, 430, 262, fill: rgb("#b8c4d4"), stroke: st(gray, 0.6pt))
  draw.circle(P(300, 155), radius: 108 * u, fill: rgb("#d8dce4"), stroke: st(rgb("#666666"), 1.2pt))
  draw.circle(P(300, 155), radius: 96 * u, fill: rgb("#c9d0dc"), stroke: st(rgb("#888888"), 0.6pt))
  draw.line(P(255, 110), P(345, 150), stroke: st(rgb("#eeeeee"), 14pt))
  txt(288, 196, [t-ZnO], size: 9pt, fill: rgb("#555555"), angle: -8deg)
  txt(292, 214, [10%], size: 9pt, fill: rgb("#555555"), angle: -8deg)

  // ---------- (c) 烧杯中分散液 ----------
  txt(462, 24, [(c)], size: 15pt)
  rect(455, 32, 678, 286, fill: rgb("#8a8a8a"), stroke: st(gray, 0.6pt))
  draw.circle(P(566, 125), radius: 86 * u, fill: rgb("#d9d9d9"), stroke: st(rgb("#eeeeee"), 2pt))
  draw.circle(P(566, 125), radius: 72 * u, fill: rgb("#efefef"), stroke: st(rgb("#aaaaaa"), 1pt))
  rect(514, 96, 618, 154, fill: rgb("#f7f7f7"), stroke: st(rgb("#bbbbbb"), 0.6pt))

  // ---------- (d) 截面示意 ----------
  txt(6, 306, [(d)], size: 15pt)
  // 激光与扫描箭头
  poly(((44, 340), (78, 340), (61, 372)), fill: rgb("#f2d21a"), stroke: st(ink, 0.6pt))
  txt(61, 348, [!], size: 10pt, weight: "bold")
  draw.line(P(110, 376), P(110, 310), stroke: st(rgb("#e06060"), 12pt))
  arr((110, 400), (20, 400), col: ink, t: 0.8pt, scale: 0.5)
  txt(65, 389, [扫描], size: 9pt, fill: rgb("#b02020"))
  txt(66, 304, [CO₂ 激光], size: 12pt, weight: "bold")
  // 功能分区大括号
  txt(325, 296, [功能 ZnO], size: 12pt, weight: "bold", fill: purple)
  txt(325, 313, [传感区], size: 12pt, weight: "bold", fill: purple)
  draw.line(P(265, 322), P(265, 338), stroke: st(purple, 1.6pt))
  draw.line(P(265, 338), P(385, 338), stroke: st(purple, 1.6pt))
  draw.line(P(385, 338), P(385, 322), stroke: st(purple, 1.6pt))
  txt(540, 316, [功能性 CNT 布线], size: 12pt, weight: "bold", fill: dark)
  draw.line(P(470, 328), P(470, 344), stroke: st(dark, 1.6pt))
  draw.line(P(470, 344), P(610, 344), stroke: st(dark, 1.6pt))
  draw.line(P(610, 344), P(610, 328), stroke: st(dark, 1.6pt))
  // 三层基底
  rect(15, 410, 688, 480, fill: rgb("#4a4a4a"), stroke: none, radius: 12pt)
  rect(218, 408, 500, 482, fill: rgb("#e6e6e6"), stroke: st(rgb("#999999"), 0.5pt), radius: 10pt)
  // 表面 CNT 与 ZnO 网络
  cnt-net(20, 388, 215, 412, n: 80, seed: 7)
  cnt-net(500, 388, 686, 412, n: 80, seed: 19)
  cnt-net(218, 392, 500, 412, n: 45, seed: 31)
  // 中间竖直 ZnO 棒堆
  for i in range(12) {
    let x = 300 + i * 9
    draw.line(P(x, 400), P(x + 3, 372 + calc.rem(i, 3) * 5), stroke: st(gray, 1.1pt))
  }
  txt(100, 448, [CNTs +], size: 12pt, weight: "bold", fill: white)
  txt(100, 466, [聚合物基座], size: 12pt, weight: "bold", fill: white)
  txt(355, 448, [T-ZnO +], size: 12pt, weight: "bold")
  txt(355, 466, [聚合物基座], size: 12pt, weight: "bold")
  txt(602, 448, [CNTs +], size: 12pt, weight: "bold", fill: white)
  txt(602, 466, [聚合物基座], size: 12pt, weight: "bold", fill: white)

  // ---------- (e) 弯折薄膜照片 ----------
  txt(6, 512, [(e)], size: 15pt)
  rect(20, 520, 330, 742, fill: rgb("#c4c4c4"), stroke: st(gray, 0.6pt))
  poly(((65, 680), (285, 560), (305, 610), (95, 710)), fill: rgb("#e8e8e8"), stroke: st(rgb("#999999"), 0.6pt))
  poly(((110, 650), (165, 615), (185, 645), (130, 672)), fill: rgb("#2a2a2a"), stroke: st(rgb("#111111"), 0.6pt))

  // ---------- (f) 叉指电极照片 ----------
  txt(350, 512, [(f)], size: 15pt)
  rect(360, 520, 678, 745, fill: rgb("#b0b8c0"), stroke: st(gray, 0.6pt))
  poly(((405, 560), (560, 600), (545, 710), (390, 660)), fill: rgb("#f2f2f2"), stroke: st(rgb("#999999"), 0.6pt))
  // 黑色叉指电极
  for i in range(4) {
    draw.line(P(425 + i * 28, 590 + i * 6), P(445 + i * 28, 692 + i * 3), stroke: st(rgb("#222222"), 5pt))
  }
  draw.line(P(415, 582), P(530, 612), stroke: st(rgb("#222222"), 4pt))
  draw.line(P(400, 658), P(520, 696), stroke: st(rgb("#222222"), 4pt))
  draw.line(P(520, 566), P(590, 530), stroke: st(rgb("#aaaaaa"), 3pt))
})