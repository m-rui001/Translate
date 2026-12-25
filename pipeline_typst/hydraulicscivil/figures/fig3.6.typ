// =====================================================================
// 图 3.6 —— 沿程高程/水位下降曲线（m.a.s.l. 对距离）
// 原图：figures/fig3.6.png（1141×659）
// 网格：横轴每 1000 m 一格、纵轴每 100 m 一格；深蓝曲线自约 1000 m 降至约 70 m。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1141
#let H = 659
#let k = kit(W, H, wcm: 14.0)
#let (P, txt, u) = (k.P, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let navy = rgb("#1d2257")
#let gray = rgb("#848484")
#let gridc = rgb("#c8c8c8")

// 绘图区
#let X0 = 72.0
#let X1 = 1096.0
#let YT = 32.0
#let YB = 560.0
#let xpx(v) = X0 + v / 20000 * (X1 - X0)
#let ypx(v) = YB - v / 1200 * (YB - YT)

// 实测曲线点（像素坐标，自原图逐列量取）
#let pts = ((75, 116), (100, 141), (125, 165), (150, 187), (175, 209), (200, 230),
  (225, 250), (250, 269), (275, 287), (300, 303), (325, 320), (350, 335),
  (375, 349), (400, 363), (425, 376), (450, 388), (475, 400), (500, 411),
  (525, 421), (550, 431), (575, 440), (600, 448), (625, 456), (650, 464),
  (675, 471), (700, 478), (725, 484), (750, 489), (775, 494), (800, 499),
  (825, 504), (850, 508), (875, 512), (900, 515), (925, 519), (950, 521),
  (975, 524), (1000, 527), (1025, 529), (1050, 531), (1075, 533), (1096, 535))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 网格线
  for i in range(0, 21) {
    draw.line(P(xpx(i * 1000), YT), P(xpx(i * 1000), YB), stroke: st(gridc, 0.6pt))
  }
  for j in range(0, 13) {
    draw.line(P(X0, ypx(j * 100)), P(X1, ypx(j * 100)), stroke: st(gridc, 0.6pt))
  }

  // 坐标轴
  draw.line(P(X0, YT), P(X0, YB), stroke: st(gray, 1.3pt))
  draw.line(P(X0, YB), P(X1 + 20, YB), stroke: st(gray, 1.3pt))

  // 刻度与数字
  for i in range(0, 11) {
    let v = i * 2000
    txt(xpx(v), YB + 18, str(v), size: 10pt)
  }
  for j in range(0, 7) {
    let v = j * 200
    txt(X0 - 12, ypx(v), str(v), size: 10pt, anchor: "east")
  }
  txt((X0 + X1) / 2, 618, [[m.a.s.l.]], size: 14pt)

  // 曲线
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(navy, 2.4pt))
})
