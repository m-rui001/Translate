// =====================================================================
// 图 2.7 —— 不同能量辐射带电子的漂移周期随 L 的变化（CeTZ 重绘）
// 原图：pipeline_typst/radiationbelts/figures/fig2_7.png（974×840 px）
// 纵轴：漂移周期（秒，10^1–10^5 对数）；横轴：L（2–8）；
// 四条曲线：100 keV（绿）、1 MeV（蓝）、5 MeV（紫）、10 MeV（品红）。
// 曲线数据按原图像素位置量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 974
#let H = 840
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)

#canvas({
  bg(W, H, u)

  let x0 = 86
  let x1 = 800
  let y0 = 22
  let y1 = 632
  let X(L) = x0 + (L - 2) / 6 * (x1 - x0)
  let Y(dec) = y1 - (dec - 1) / 4 * (y1 - y0)   // dec = log10(T/s)

  // 坐标框
  draw.rect(P(x0, y0, u), P(x1, y1, u), fill: none, stroke: (paint: ink, thickness: lw(1.1, u)))
  for L in range(2, 9) {
    let xx = X(L)
    draw.line(P(xx, y1, u), P(xx, y1 - 10, u), stroke: (paint: ink, thickness: lw(1.0, u)))
    draw.line(P(xx, y0, u), P(xx, y0 + 10, u), stroke: (paint: ink, thickness: lw(1.0, u)))
    draw.content(P(xx, y1 + 22, u), anchor: "center", text(font: pfont, size: 12pt)[#L])
  }
  for e in range(1, 6) {
    let yy = Y(e)
    draw.line(P(x0, yy, u), P(x0 + 10, yy, u), stroke: (paint: ink, thickness: lw(1.0, u)))
    draw.line(P(x1, yy, u), P(x1 - 10, yy, u), stroke: (paint: ink, thickness: lw(1.0, u)))
    draw.content(P(x0 - 12, yy, u), anchor: "east", text(font: pfont, size: 12pt)[10#super[#e]])
  }
  draw.content(P((x0 + x1) / 2, y1 + 48, u), anchor: "center", text(font: pfont, size: 14pt)[L])
  rtxt(x0 - 58, (y0 + y1) / 2, u, text(font: pfont, size: 14pt)[漂移周期 \[s\]])

  // 四条曲线：T(L) 按原图点取值（log10）
  // (能量标签, 颜色, 采样点 (L, log10 T))
  let series = (
    ("100 keV", rgb("#2ca02c"), ((2, 4.08), (2.5, 3.97), (3, 3.90), (4, 3.79), (5, 3.72), (6, 3.65), (7, 3.59), (8, 3.53))),
    ("1 MeV",   rgb("#2b7fc4"), ((2, 3.34), (2.5, 3.22), (3, 3.14), (4, 3.02), (5, 2.93), (6, 2.84), (7, 2.77), (8, 2.72))),
    ("5 MeV",   rgb("#7a3fa6"), ((2, 2.63), (2.5, 2.50), (3, 2.41), (4, 2.28), (5, 2.18), (6, 2.10), (7, 2.02), (8, 1.95))),
    ("10 MeV",  rgb("#c43a92"), ((2, 2.39), (2.5, 2.25), (3, 2.16), (4, 2.03), (5, 1.93), (6, 1.85), (7, 1.77), (8, 1.70))),
  )
  for (name, col, pts) in series {
    curve(pts.map(p => (X(p.at(0)), Y(p.at(1)))), u, color: col, w: lw(1.9, u), seg: 6)
  }
  // 右上角图例（文字颜色与曲线一致，与原图一致）
  for (i, (name, col, _)) in series.enumerate() {
    draw.content(P(690, 60 + i * 42, u), anchor: "center", text(font: pfont, size: 15pt, fill: col)[#name])
  }
})
