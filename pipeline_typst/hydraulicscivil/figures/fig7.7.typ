// =====================================================================
// 图 7.7 —— 斜闸门上的总压力与分力（F_horizontal、F_vertical、F_pressure）
// 原图：figures/fig7.7.png（1060×365）
// 左：闸门上的压强分布与底部合力作用点；右：力三角形（水平+竖直=总压力）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1060
#let H = 365
#let k = kit(W, H, wcm: 14.0)
#let (P, arr, txt, u) = (k.P, k.arr, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let blue = rgb("#1f77b4")
#let red = rgb("#e02020")

#let wtri(x, y) = {
  draw.line(P(x - 13, y - 12), P(x + 13, y - 12), P(x, y + 4), close: true,
    fill: blue, stroke: st(blue, 0.8pt))
  draw.line(P(x - 9, y + 8), P(x + 9, y + 8), stroke: st(blue, 1.1pt))
  draw.line(P(x - 6, y + 13), P(x + 6, y + 13), stroke: st(blue, 1.1pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左图：斜闸门 =================
  draw.line(P(95, 297), P(430, 297), stroke: st(ink, 2.6pt))
  let x = 100
  while x < 380 {
    draw.line(P(x, 300), P(x + 22, 322), stroke: st(ink, 2.0pt))
    draw.line(P(x + 22, 300), P(x, 322), stroke: st(ink, 2.0pt))
    x += 28
  }
  draw.line(P(110, 104), P(110, 297), stroke: st(ink, 1.4pt))
  draw.line(P(102, 112), P(122, 96), stroke: st(ink, 1.8pt))
  draw.line(P(102, 305), P(122, 289), stroke: st(ink, 1.8pt))

  // 水面与闸门
  draw.line(P(110, 104), P(487, 104), stroke: st(blue, 2.0pt))
  wtri(215, 104)
  draw.line(P(387, 297), P(512, 58), stroke: st(ink, 5.0pt))

  // 蓝色压强分布：斜线 + 水平箭头
  draw.line(P(100, 290), P(360, 104), stroke: st(blue, 2.0pt))
  for (yy, xa, xb) in ((140, 275, 328), (185, 240, 322), (230, 205, 318), (272, 172, 315)) {
    draw.line(P(xa, yy), P(xb, yy), stroke: st(blue, 2.6pt),
      mark: (end: "triangle", scale: 1.1, fill: blue))
  }
  // 红色竖直向下压力箭头
  for (xx, ya, yb) in ((305, 110, 152), (352, 110, 200), (412, 110, 252)) {
    draw.line(P(xx, ya), P(xx, yb), stroke: st(red, 2.6pt),
      mark: (end: "triangle", scale: 1.1, fill: red))
  }
  // 底部合力作用点（圆圈）
  draw.circle(P(335, 288), radius: 34 * u, stroke: st(ink, 1.8pt))
  draw.line(P(335, 262), P(368, 285), stroke: st(ink, 1.6pt),
    mark: (end: "triangle", scale: 1.0, fill: ink))
  txt(600, 290, [$p = rho g 4.0$], size: 18pt)

  // 尺寸 4.0 m、3.0 m、L
  txt(50, 180, [4.0 m], size: 22pt)
  draw.line(P(310, 58), P(478, 58), stroke: st(ink, 2.2pt))
  draw.line(P(300, 68), P(320, 48), stroke: st(ink, 2.4pt))
  draw.line(P(468, 68), P(488, 48), stroke: st(ink, 2.4pt))
  txt(400, 32, [3.0 m], size: 22pt)
  draw.line(P(455, 112), P(402, 286), stroke: st(ink, 2.0pt))
  draw.line(P(443, 104), P(463, 116), stroke: st(ink, 2.2pt))
  draw.line(P(395, 278), P(413, 292), stroke: st(ink, 2.2pt))
  txt(470, 180, [$L$], size: 22pt)
  draw.line(P(160, 108), P(160, 164), stroke: st(ink, 2.8pt),
    mark: (end: "triangle", scale: 1.3, fill: ink))
  txt(186, 124, [$h'$], size: 22pt)
  // 底部尺寸界线
  draw.line(P(387, 297), P(425, 320), stroke: st(ink, 1.4pt, dash: (2pt, 3pt)))

  // ================= 右图：力三角形 =================
  // 顶点
  let A = (725, 50)
  let B = (900, 50)
  let C = (900, 215)
  // 水平分力（向右）
  draw.line(P(A.at(0), A.at(1)), P(B.at(0), B.at(1)), stroke: st(ink, 2.6pt),
    mark: (end: "triangle", scale: 1.1, fill: ink))
  txt(762, 34, [$F#sub["horizontal"]$], size: 16pt)
  // 竖直分力（向下）
  draw.line(P(B.at(0), B.at(1)), P(C.at(0), C.at(1)), stroke: st(ink, 2.6pt),
    mark: (end: "triangle", scale: 1.1, fill: ink))
  txt(905, 86, [$F#sub["vertical"]$], size: 16pt)
  // 总压力（斜边）
  draw.line(P(A.at(0), A.at(1)), P(C.at(0), C.at(1)), stroke: st(ink, 2.6pt),
    mark: (end: "triangle", scale: 1.1, fill: ink))
  txt(742, 158, [$F#sub["pressure"]$], size: 16pt)
  // 角度 α 与直角符号
  txt(758, 78, [$alpha$], size: 15pt)
  draw.line(P(748, 50), P(730, 74), stroke: st(ink, 1.4pt))
  // 底部圆弧与斜线延长
  draw.line(P(900, 215), P(868, 228), stroke: st(ink, 2.0pt))
  draw.line(P(900, 215), P(852, 200), stroke: st(ink, 2.0pt))
  // 直角标记
  draw.line(P(882, 215), P(882, 197), P(900, 197), stroke: st(ink, 1.4pt))
})
