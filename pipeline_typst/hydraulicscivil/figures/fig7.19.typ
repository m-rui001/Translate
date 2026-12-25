// =====================================================================
// 图 7.19 —— 加速运动容器中液面倾斜（α、a、g）与质量-滑轮装置
// 原图：figures/fig7.19.png（953×555）
// 左：带轮小车上的容器，液面倾角 α；右：隔离体加速度分解及悬挂质量。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 953
#let H = 555
#let k = kit(W, H, wcm: 13.5)
#let (P, arr, txt, u) = (k.P, k.arr, k.txt, k.u)

#set page(width: 13.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let blue = rgb("#1f77b4")
#let red = rgb("#e01010")
#let tankc = rgb("#d6d6d6")
#let wheelc = rgb("#8c8c8c")

#let wtri(x, y) = {
  draw.line(P(x - 11, y - 10), P(x + 11, y - 10), P(x, y + 3), close: true,
    fill: blue, stroke: st(blue, 0.8pt))
  draw.line(P(x - 8, y + 6), P(x + 8, y + 6), stroke: st(blue, 1.0pt))
  draw.line(P(x - 5, y + 10), P(x + 5, y + 10), stroke: st(blue, 1.0pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 小车上的容器 ============
  draw.rect(P(105, 62), P(448, 370), fill: tankc, stroke: st(ink, 2.2pt))
  // 倾斜液面
  draw.line(P(105, 198), P(448, 282), stroke: st(blue, 2.4pt))
  // 蓝色小三角（倾斜）
  draw.line(P(262, 208), P(286, 214), P(266, 230), close: true, fill: blue, stroke: st(blue, 1pt))
  draw.line(P(258, 226), P(280, 232), stroke: st(blue, 1.2pt))
  // α 角标注
  txt(168, 232, [$alpha$], size: 15pt)
  // 局部坐标 x-z
  draw.line(P(310, 242), P(342, 232), stroke: st(ink, 1.8pt),
    mark: (end: "triangle", scale: 0.8, fill: ink))
  txt(318, 226, [$x$], size: 12pt)
  draw.line(P(310, 242), P(310, 272), stroke: st(ink, 1.8pt),
    mark: (end: "triangle", scale: 0.8, fill: ink))
  txt(294, 278, [$z$], size: 12pt)
  // h0 尺寸
  draw.line(P(198, 215), P(198, 452), stroke: st(ink, 2.0pt))
  draw.line(P(188, 221), P(208, 205), stroke: st(ink, 2.2pt))
  draw.line(P(188, 460), P(208, 444), stroke: st(ink, 2.2pt))
  txt(214, 318, [$h#sub[0]$], size: 15pt)

  // 红色传送带
  draw.rect(P(20, 415), P(542, 450), fill: red, stroke: none)
  // 车轮
  for cx in (105, 458) {
    draw.circle(P(cx, 432), radius: 44 * u, fill: wheelc, stroke: st(ink, 3.0pt))
  }
  // 底部尺寸 L=0.10m
  draw.line(P(105, 490), P(484, 490), stroke: st(ink, 2.2pt))
  draw.line(P(96, 499), P(114, 481), stroke: st(ink, 2.4pt))
  draw.line(P(475, 499), P(493, 481), stroke: st(ink, 2.4pt))
  txt(290, 472, [L=0.10m], size: 19pt)

  // ============ 右侧：隔离体图 ============
  draw.line(P(583, 55), P(583, 520), stroke: st(ink, 1.8pt, dash: (6pt, 4pt)))
  // 倾斜容器（蓝色液面 + 虚线轮廓）
  draw.line(P(485, 108), P(760, 240), stroke: st(blue, 2.6pt))
  draw.line(P(505, 275), P(720, 300), stroke: st(blue, 2.6pt))
  draw.line(P(640, 160), P(755, 215), stroke: st(blue, 1.4pt))
  // 蓝色三角
  draw.line(P(660, 190), P(682, 200), P(668, 214), close: true, fill: blue, stroke: st(blue, 1pt))
  draw.line(P(658, 206), P(676, 214), stroke: st(blue, 1.2pt))
  // 点划线轴与角弧
  draw.line(P(545, 165), P(650, 75), stroke: st(ink, 1.8pt, dash: (6pt, 3pt)))
  draw.line(P(520, 290), P(610, 190), stroke: st(ink, 1.8pt, dash: (6pt, 3pt)))
  draw.line(P(585, 178), P(500, 290), stroke: st(ink, 1.6pt))
  draw.line(P(555, 150), P(600, 120), stroke: st(ink, 1.4pt))
  draw.circle(P(603, 130), radius: 3 * u, fill: ink)

  // 加速度分解（红箭头）
  draw.line(P(583, 178), P(538, 178), stroke: st(red, 2.6pt),
    mark: (end: "triangle", scale: 1.1, fill: red))
  txt(520, 152, [$a#sub[x]$], size: 15pt)
  draw.line(P(583, 178), P(508, 235), stroke: st(red, 2.6pt),
    mark: (end: "triangle", scale: 1.1, fill: red))
  txt(505, 190, [$a$], size: 15pt)
  draw.line(P(583, 178), P(583, 250), stroke: st(red, 2.6pt),
    mark: (end: "triangle", scale: 1.1, fill: red))
  txt(592, 238, [$g$], size: 15pt)

  // 滑轮与配重
  draw.circle(P(808, 30), radius: 20 * u, stroke: st(ink, 2.4pt))
  draw.circle(P(808, 470), radius: 22 * u, stroke: st(ink, 2.4pt))
  draw.line(P(808, 50), P(808, 448), stroke: st(ink, 1.8pt, dash: (6pt, 4pt)))
  draw.line(P(808, 492), P(600, 500), stroke: st(ink, 2.0pt))
  // 配重盒
  draw.rect(P(832, 140), P(885, 275), stroke: st(ink, 2.4pt))
  txt(858, 206, [m], size: 16pt, angle: -90deg)
  txt(868, 206, [重力], size: 9pt, angle: -90deg)
  draw.line(P(808, 50), P(832, 50), stroke: st(ink, 2.0pt))
  draw.line(P(832, 50), P(832, 140), stroke: st(ink, 2.0pt))
})
