// =====================================================================
// 图 5.14 —— 最大成形力（maximum force）的概率密度函数
// 原图：figures/fig05-14.png（997×833）
// 说明：横轴 3.5~4.3×10^4 N，纵轴 0~1.4×10^-3；单峰分布曲线按原图逐点量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 997
#let H = 833
#let wcm = 13.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 6.5pt, anchor: "center", fill: black) = draw.content(
  P(x, y), text(size: size, fill: fill, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
// 数据坐标 → 像素（绘图区内）
#let x0 = 102
#let x1 = 972
#let y0 = 720
#let y1 = 35
#let X(v) = x0 + (v - 3.5) / 0.8 * (x1 - x0)
#let Y(v) = y0 - (v / 1.4) * (y0 - y1)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 坐标轴 ----------
  draw.line(P(x0, y0), P(x1, y0), stroke: st(1pt, black))
  draw.line(P(x0, y0), P(x0, y1), stroke: st(1pt, black))
  // x 轴刻度与标签
  for i in range(9) {
    let v = 3.5 + i * 0.1
    let px = X(v)
    draw.line(P(px, y0), P(px, y0 + 9), stroke: st(0.8pt, black))
    txt(px, y0 + 24, str(v), size: 7pt)
  }
  // y 轴刻度与标签
  for i in range(8) {
    let v = i * 0.2
    let py = Y(v)
    draw.line(P(x0, py), P(x0 - 9, py), stroke: st(0.8pt, black))
    let label = if i == 0 { "0" } else if calc.fract(v * 10) == 0 { str(int(v)) } else { str(v) }
    txt(x0 - 18, py, label, size: 7pt)
  }
  txt(148, 32, [×10#super[-3]], size: 8pt)
  txt(940, 806, [×10#super[4]], size: 8pt)

  // ---------- 概率密度曲线（按像素量取）----------
  let pts = (
    (3.70, 0.0), (3.73, 0.006), (3.745, 0.025), (3.755, 0.055), (3.765, 0.09),
    (3.775, 0.145), (3.785, 0.235), (3.795, 0.36), (3.805, 0.52), (3.815, 0.72),
    (3.825, 0.93), (3.835, 1.12), (3.845, 1.245), (3.85, 1.27), (3.858, 1.255),
    (3.865, 1.19), (3.875, 1.05), (3.885, 0.87), (3.895, 0.63), (3.905, 0.38),
    (3.915, 0.19), (3.925, 0.07), (3.932, 0.018), (3.94, 0.0),
  )
  for i in range(pts.len() - 1) {
    let a = pts.at(i)
    let b = pts.at(i + 1)
    draw.line(P(X(a.at(0)), Y(a.at(1))), P(X(b.at(0)), Y(b.at(1))), stroke: st(0.9pt, black))
  }

  // ---------- 轴标题 ----------
  txt(537, 806, [最大力（N）], size: 8.5pt)
  // 纵轴标题旋转 90°（自下向上）
  draw.content(P(34, 378), text(size: 8.5pt, style: "italic", rotate(-90deg, reflow: true)[概率密度函数]), anchor: "center")
})
