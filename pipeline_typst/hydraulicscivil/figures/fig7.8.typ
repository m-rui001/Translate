// =====================================================================
// 图 7.8 —— 曲面堰上的静水总压力：三角形分布与等效合力 F_h 的位置
// 原图：figures/fig7.8.png（1014×377）
// 左：水深 h 的三角形压强分布作用于堰体；右：合力 F_h 作用于 1/3 h 高度处。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1014
#let H = 377
#let k = kit(W, H, wcm: 14.0)
#let (P, arr, txt, curve, u) = (k.P, k.arr, k.txt, k.curve, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let blue = rgb("#1f77b4")

#let wtri(x, y) = {
  draw.line(P(x - 13, y - 12), P(x + 13, y - 12), P(x, y + 4), close: true,
    fill: blue, stroke: st(blue, 0.8pt))
  draw.line(P(x - 9, y + 8), P(x + 9, y + 8), stroke: st(blue, 1.1pt))
  draw.line(P(x - 6, y + 13), P(x + 6, y + 13), stroke: st(blue, 1.1pt))
}

// 坝体轮廓（原点 x0 为顶点，y0 为堰顶高程）
#let weir(x0, y0) = {
  let pts = ((x0, y0), (x0 + 28, y0 + 2), (x0 + 55, y0 + 30), (x0 + 85, y0 + 68),
    (x0 + 120, y0 + 95), (x0 + 160, y0 + 102), (x0 + 200, y0 + 118),
    (x0 + 225, y0 + 152), (x0 + 240, y0 + 190), (x0 + 250, y0 + 218),
    (x0 + 265, y0 + 240), (x0 + 280, y0 + 255))
  curve(pts, stroke: st(ink, 2.6pt))
  // 底部水平段与地面
  draw.line(P(x0 + 280, y0 + 255), P(x0 + 280, y0 + 330), stroke: st(ink, 2.6pt))
  draw.line(P(x0 - 150, y0 + 265), P(x0 + 280, y0 + 265), stroke: st(ink, 2.6pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左图 =================
  draw.line(P(0, 65), P(185, 65), stroke: st(blue, 2.0pt))
  wtri(50, 65)
  weir(185, 65)
  // 三角形压强分布
  draw.line(P(0, 330), P(185, 65), stroke: st(blue, 2.4pt))
  draw.line(P(185, 65), P(185, 330), stroke: st(blue, 2.0pt))
  draw.line(P(0, 330), P(185, 330), stroke: st(blue, 2.0pt))
  for yy in (100, 160, 220, 280) {
    let xa = (yy - 65) * 185 / 265
    draw.line(P(xa, yy), P(178, yy), stroke: st(blue, 2.2pt),
      mark: (end: "triangle", scale: 1.0, fill: blue))
  }

  // 等价号
  txt(510, 205, [=], size: 30pt)

  // ================= 右图 =================
  draw.line(P(530, 65), P(700, 65), stroke: st(blue, 2.0pt))
  wtri(610, 65)
  weir(725, 55)
  // 竖向尺寸
  draw.line(P(580, 65), P(580, 330), stroke: st(ink, 2.0pt))
  draw.line(P(568, 74), P(592, 56), stroke: st(ink, 2.2pt))
  draw.line(P(568, 338), P(592, 320), stroke: st(ink, 2.2pt))
  txt(600, 190, [$h$], size: 17pt)
  txt(720, 140, [$2/3 h$], size: 16pt)
  txt(720, 275, [$1/3 h$], size: 16pt)
  // 1/3 h 分界
  draw.line(P(680, 255), P(740, 255), stroke: st(ink, 1.4pt))
  // 合力 F_h
  draw.line(P(683, 235), P(830, 235), stroke: st(ink, 2.6pt),
    mark: (end: "triangle", scale: 1.15, fill: ink))
  draw.line(P(600, 235), P(683, 235), stroke: st(ink, 1.2pt, dash: (2pt, 3pt)))
  draw.line(P(830, 235), P(910, 235), stroke: st(ink, 1.2pt, dash: (2pt, 3pt)))
  txt(772, 212, [$F#sub[h]$], size: 17pt)
})
