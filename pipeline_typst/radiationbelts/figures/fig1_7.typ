// =====================================================================
// 图 1.7 —— 1997 年 5 月 15 日磁暴期间四个低纬台站的 H 分量（CeTZ 重绘）
// 原图：pipeline_typst/radiationbelts/figures/fig1_7.png（785×555 px）
// 内容：自上而下 San Juan、Hermanus、Honolulu、Kakioka 四个台站的地磁
//       水平分量时间序列；粗蓝线标出磁暴急始，实竖线为地方午夜，
//       虚线为其他时刻参考；左侧 100 nT 标尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 785
#let H = 555
#let u = 16 / W
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)

// 时间（0–24 h 的两天）→ 原图像素 x：左框 28、右框 772
#let xt(t) = 28 + t / 48 * (772 - 28)

// 生成基线 + 局部扰动的曲线控制点（每个台站一条，按原图走向手绘）
#let base-trace(y0, pts) = pts.map(p => (xt(p.at(0)), y0 - p.at(1)))

#canvas({
  bg(W, H, u)

  // 外框
  draw.rect(P(28, 22, u), P(772, 528, u), fill: none, stroke: (paint: ink, thickness: lw(1.2, u)))

  // 时间轴刻度：每小时一小刻度；两天的主标注
  for i in range(0, 25) {
    let xx = xt(i * 2)
    draw.line(P(xx, 528, u), P(xx, 519, u), stroke: (paint: ink, thickness: lw(0.9, u)))
    draw.line(P(xx, 22, u), P(xx, 31, u), stroke: (paint: ink, thickness: lw(0.9, u)))
  }
  draw.content(P(xt(10.5), 546, u), anchor: "center", text(font: pfont, size: 10pt)[15.5.1997])
  draw.content(P(xt(37.5), 546, u), anchor: "center", text(font: pfont, size: 10pt)[16.5.1997])

  // 竖直参考线：实线（地方午夜）与虚线（其它整点）
  for t in (7.2, 29.0) {
    let xx = xt(t)
    draw.line(P(xx, 22, u), P(xx, 528, u), stroke: (paint: rgb("#6a6a6a"), thickness: lw(1.0, u)))
  }
  for t in (13.0, 19.0, 22.5, 28.0, 34.5, 40.5, 44.5) {
    let xx = xt(t)
    draw.line(P(xx, 22, u), P(xx, 528, u), stroke: (paint: rgb("#666666"), thickness: lw(0.9, u), dash: (1.6pt, 2.2pt)))
  }
  // 磁暴急始：粗蓝竖线
  draw.line(P(xt(9.4), 22, u), P(xt(9.4), 528, u), stroke: (paint: blue, thickness: lw(3.2, u)))

  // 四条台站曲线：时间以小时量（0–48），y 为原图像素（baseline 由 y0 给出）
  let traces = (
    // San Juan
    (y0: 118, name: "San Juan", pts: (
      (0, 0), (2, 6), (3.4, 14), (4.6, 2), (6, 0), (7.5, -2), (9, -4), (9.4, -4),
      (10, 8), (12, 20), (13.5, 12), (14.5, -30), (16, -22), (18, -55),
      (20, -50), (22, -70), (24, -62), (28, -58), (31, -40), (34, -34),
      (38, -30), (42, -32), (46, -42), (48, -50))),
    // Hermanus
    (y0: 232, name: "Hermanus", pts: (
      (0, 0), (2, 4), (4, 8), (6.5, 3), (8, 0), (9.4, 6), (11, 18), (13, 14),
      (14, -22), (15, -55), (16, -88), (18, -55), (19, -95), (21, -85),
      (23, -62), (26, -45), (30, -28), (34, -18), (38, -16), (42, -22), (46, -36), (48, -40))),
    // Honolulu
    (y0: 300, name: "Honolulu", pts: (
      (0, 0), (2, 12), (4, 8), (6, 2), (8, 0), (9.4, 6), (12, 10), (14, 5),
      (15.4, -20), (16.5, -80), (18, -95), (19.5, -88), (21.5, -55),
      (24, -25), (28, -18), (32, -14), (36, -10), (39, 2), (42, 8), (44, 22), (46, 20), (48, 8))),
    // Kakioka
    (y0: 430, name: "Kakioka", pts: (
      (0, 0), (2, 6), (4, 4), (6, -6), (8, 0), (9.4, 2), (11, 6), (13, 8),
      (15, -25), (16, -60), (16.8, -95), (18.5, -108), (20, -85), (22, -40),
      (25, -18), (29, -14), (33, -12), (36, -4), (39, 0), (41, 6), (43, 4),
      (46, 2), (48, -18))),
  )

  for tr in traces {
    let y0 = tr.y0
    let pts = tr.pts.map(p => (xt(p.at(0)), y0 - p.at(1)))
    curve(pts, u, color: ink, w: lw(1.5, u))
    draw.content(P(44, y0 - 34, u), anchor: "west", text(font: pfont, size: 11pt, tr.name))
  }

  // 100 nT 标尺
  draw.line(P(72, 448, u), P(72, 520, u), stroke: (paint: ink, thickness: lw(1.2, u)))
  draw.line(P(62, 448, u), P(82, 448, u), stroke: (paint: ink, thickness: lw(1.2, u)))
  draw.line(P(62, 520, u), P(82, 520, u), stroke: (paint: ink, thickness: lw(1.2, u)))
  rtxt(44, 484, u, text(font: pfont, size: 10pt)[100 nT])
})
