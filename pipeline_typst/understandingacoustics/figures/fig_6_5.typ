// =====================================================================
// 图 6.5 —— 矩形声腔的二维波数格点（k 空间）与 K 矢量示意
// 原图：pipeline_typst/understandingacoustics/figures/fig_6_5.png（717×655 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 717
#let Hp = 655
#let Wc = 13
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "en")

#let ink = luma(20)
#let ox = 38          // 原点 x
#let oy = 560         // 原点 y（屏幕向下坐标）
#let sx = 96          // 每个 x 单位（π/Lx）像素
#let sy = 92          // 每个 y 单位（π/Ly）像素
#let X(v) = ox + v * sx
#let Y(v) = oy - v * sy

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 晶格单元：9 列 × 5 行，中心有圆点
  for i in range(0, 9) {
    let xc = 0.67 + i * 0.665
    for j in range(1, 6) {
      let yc = j
      // 单元矩形（宽 0.55 x 单位，高 0.62 y 单位）
      let x0 = X(xc - 0.30)
      let x1 = X(xc + 0.30)
      let y0 = Y(yc + 0.32)
      let y1 = Y(yc - 0.32)
      draw.rect(P(x0, y0), P(x1, y1), stroke: 0.5pt + luma(90), fill: none)
      // 中心十字虚线
      draw.line(P(x0, Y(yc)), P(x1, Y(yc)), stroke: (paint: luma(120), thickness: 0.5pt, dash: (4pt, 3pt)))
      draw.line(P(X(xc), y0), P(X(xc), y1), stroke: (paint: luma(120), thickness: 0.5pt, dash: (4pt, 3pt)))
      // 格点
      draw.circle(P(X(xc), Y(yc)), radius: 10 * u, fill: ink, stroke: none)
    }
  }

  // 坐标轴
  draw.line(P(X(0), 14), P(X(0), oy + 10), stroke: 0.9pt + ink)
  draw.line(P(X(0), 14), P(X(0) - 6, 25), stroke: 0.9pt + ink)
  draw.line(P(X(0), 14), P(X(0) + 6, 25), stroke: 0.9pt + ink)
  draw.line(P(X(0) - 8, oy), P(Wp - 6, oy), stroke: 0.9pt + ink)
  draw.line(P(Wp - 6, oy), P(Wp - 17, oy - 7), stroke: 0.9pt + ink)
  draw.line(P(Wp - 6, oy), P(Wp - 17, oy + 7), stroke: 0.9pt + ink)
  // x 刻度标签 0, 0.67, 1.33, 2.00, 2.66, 3.33, 4.00, 4.66, 5.33, 5.99
  for i in range(0, 10) {
    let v = i * 0.665
    draw.line(P(X(v), oy - 5), P(X(v), oy + 5), stroke: 0.6pt + luma(120))
    let lab = ("0.00", "0.67", "1.33", "2.00", "2.66", "3.33", "4.00", "4.66", "5.33", "5.99").at(i)
    draw.content(P(X(v), oy + 18), text(size: 8.5pt, fill: luma(70))[#lab], anchor: "center")
  }
  // y 刻度 1..5
  for j in range(1, 6) {
    draw.line(P(X(0) - 5, Y(j)), P(X(0) + 5, Y(j)), stroke: 0.6pt + luma(120))
    draw.content(P(X(0) - 10, Y(j)), text(size: 8.5pt, fill: luma(70))[#j], anchor: "east")
  }
  draw.content(P(ox + 12, 22), text(size: 11pt)[$k_y$], anchor: "west")
  draw.content(P(Wp - 8, Y(-0.55)), text(size: 10pt)[$k_x$], anchor: "east")
  // 左侧 π/L_y 尺寸标尺（y=2..3 间距）
  draw.line(P(18, Y(2)), P(18, Y(3)), stroke: 0.7pt + luma(90))
  draw.line(P(12, Y(2)), P(24, Y(2)), stroke: 0.7pt + luma(90))
  draw.line(P(12, Y(3)), P(24, Y(3)), stroke: 0.7pt + luma(90))
  draw.line(P(18, Y(3)), P(13, Y(3) + 10), stroke: 0.7pt + luma(90))
  draw.line(P(18, Y(3)), P(23, Y(3) + 10), stroke: 0.7pt + luma(90))
  draw.line(P(18, Y(2)), P(13, Y(2) - 10), stroke: 0.7pt + luma(90))
  draw.line(P(18, Y(2)), P(23, Y(2) - 10), stroke: 0.7pt + luma(90))
  draw.content(P(6, (Y(2) + Y(3)) / 2), text(size: 10pt)[$pi \/ L_y$], anchor: "east")
  // 底部 π/L_x 尺寸标尺（x=0.67..1.33）
  draw.line(P(X(0.67), oy + 44), P(X(0.67), oy + 60), stroke: 0.7pt + luma(90))
  draw.line(P(X(1.33), oy + 44), P(X(1.33), oy + 60), stroke: 0.7pt + luma(90))
  draw.line(P(X(0.67), oy + 52), P(X(1.33), oy + 52), stroke: 0.7pt + luma(90))
  draw.content(P((X(0.67) + X(1.33)) / 2, oy + 52), text(size: 10pt)[$pi \/ L_x$], anchor: "center")

  // 外层粗圆弧（半径 4.95，四分之一圆）
  let R = 4.95
  let n = 80
  for i in range(0, n) {
    let t1 = calc.pi / 2 * i / n
    let t2 = calc.pi / 2 * (i + 1) / n
    draw.line(
      P(X(R * calc.cos(t1)), Y(R * calc.sin(t1))),
      P(X(R * calc.cos(t2)), Y(R * calc.sin(t2))),
      stroke: 2.6pt + ink,
    )
  }

  // 从原点沿对角线指向圆弧的 K 矢量箭头
  let k = 3.42
  draw.line(P(X(0), Y(0)), P(X(k), Y(k)), stroke: 1.8pt + ink)
  // 箭头（沿 45° 方向的两翼）
  draw.line(P(X(k), Y(k)), P(X(k - 0.28), Y(k + 0.04)), stroke: 1.8pt + ink)
  draw.line(P(X(k), Y(k)), P(X(k - 0.04), Y(k - 0.30)), stroke: 1.8pt + ink)
  // 对角线上短斜杠标记 K（与原图的两道斜线一致）
  draw.line(P(X(1.90), Y(2.30)), P(X(2.32), Y(2.06)), stroke: 1.2pt + ink)
  draw.line(P(X(2.02), Y(2.38)), P(X(2.44), Y(2.14)), stroke: 1.2pt + ink)
  draw.content(P(X(1.72), Y(2.58)), text(size: 12pt, style: "italic")[K], anchor: "east")
})
