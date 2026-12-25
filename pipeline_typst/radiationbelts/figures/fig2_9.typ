// =====================================================================
// 图 2.9 —— 压缩昼侧偶极场中局地磁场极小值的分岔（CeTZ 重绘）
// 原图：pipeline_typst/radiationbelts/figures/fig2_9.png（974×1028 px）
// 正午–午夜子午面：横轴 X (SM)、纵轴 Z (SM)（单位 R_E）；
// 虚线为未受扰动的偶极 L 壳层；实线为受太阳风压缩的磁力线
// （昼侧 X>0 压扁为密集闭合环，夜侧 X<0 拉长为磁尾瓣）；
// 蓝色十字标出昼侧最外层磁力线与赤道面上的局地磁场极小值。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 974
#let H = 1028
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)

#canvas({
  bg(W, H, u)

  let sc = 50
  let cx = 480
  let cy = 520
  let X(xr) = cx + xr * sc
  let Z(zr) = cy - zr * sc
  let x0 = X(-8.2)
  let x1 = X(8.6)
  let y0 = Z(8.2)
  let y1 = Z(-8.2)

  // 外框与刻度（原图为完整矩形坐标框）
  draw.rect(P(x0, y0, u), P(x1, y1, u), fill: none, stroke: (paint: ink, thickness: lw(1.3, u)))
  for k in (-8, -6, -4, -2, 0, 2, 4, 6, 8) {
    draw.line(P(X(k), y1, u), P(X(k), y1 - 8 * u, u), stroke: (paint: ink, thickness: lw(1.0, u)))
    draw.line(P(X(k), y0, u), P(X(k), y0 + 8 * u, u), stroke: (paint: ink, thickness: lw(1.0, u)))
    if calc.rem(k, 5) == 0 or k == 0 {
      if k != 0 {
        draw.content(P(X(k), y1 + 24, u), anchor: "center", text(font: sfont, size: 8pt)[#k])
      }
    }
    draw.line(P(x0, Z(k), u), P(x0 + 8 * u, Z(k), u), stroke: (paint: ink, thickness: lw(1.0, u)))
    draw.line(P(x1, Z(k), u), P(x1 - 8 * u, Z(k), u), stroke: (paint: ink, thickness: lw(1.0, u)))
    if calc.rem(k, 5) == 0 or k == 0 {
      if k != 0 {
        draw.content(P(x0 - 16, Z(k), u), anchor: "east", text(font: sfont, size: 8pt)[#k])
      }
    }
  }
  draw.line(P(X(-8.2), Z(0), u), P(X(8.6), Z(0), u), stroke: (paint: ink, thickness: lw(1.0, u)))
  draw.line(P(X(0), Z(-8.2), u), P(X(0), Z(8.2), u), stroke: (paint: ink, thickness: lw(1.0, u)))
  draw.content(P((x0 + x1) / 2, y1 + 58, u), anchor: "center", text(font: sfont, size: 10pt)[X (SM)])
  rtxt(x0 - 26, (y0 + y1) / 2, u, text(font: sfont, size: 10pt)[Z (SM)])

  // 未受扰动的偶极 L 壳层（虚线，参考圆/椭圆）
  for L in (2, 3, 4, 5, 6, 7, 8) {
    let ps = ()
    for k in range(-89, 90) {
      let lam = k * 2 * calc.pi / 180
      let c = calc.cos(lam)
      let xr = L * c * c * c
      let zr = L * c * c * calc.sin(lam)
      // 仅保留在坐标框内的点
      if calc.abs(xr) <= 8.25 and calc.abs(zr) <= 8.25 { ps.push((X(xr), Z(zr))) }
    }
    if ps.len() > 1 { draw.line(..tr(ps, u), stroke: (paint: rgb("#555555"), thickness: lw(1.2, u), dash: (7pt, 4pt))) }
  }

  // 受压缩的磁力线（实线，整条闭合）：昼侧(X>0)压缩 0.70，夜侧(X<0)拉长 2.1 并压扁 z
  for i in range(0, 64) {
    let L = 1.45 + i * 0.168
    let ps = ()
    for k in range(-90, 90) {
      let lam = k * 2 * calc.pi / 180
      let c = calc.cos(lam)
      let xr0 = L * c * c * c
      let zr0 = L * c * c * calc.sin(lam)
      let xr = if xr0 > 0 { xr0 * 0.70 } else { xr0 * 0.42 }
      let zr = if xr0 > 0 { zr0 * 0.96 } else { zr0 * 0.55 }
      if calc.abs(xr) <= 8.35 and calc.abs(zr) <= 8.35 { ps.push((X(xr), Z(zr))) }
    }
    if ps.len() > 1 { draw.line(..tr(ps, u), stroke: (paint: ink, thickness: lw(0.72, u))) }
  }

  // 蓝色十字：昼侧最外层压缩磁力线与赤道面上的局地极小值
  let mk(xr, zr) = {
    let xx = X(xr)
    let yy = Z(zr)
    draw.line(P(xx - 7, yy, u), P(xx + 7, yy, u), stroke: (paint: rgb("#2f5fb5"), thickness: lw(1.7, u)))
    draw.line(P(xx, yy - 7, u), P(xx, yy + 7, u), stroke: (paint: rgb("#2f5fb5"), thickness: lw(1.7, u)))
  }
  // 沿右半椭圆弧（最外层压缩磁力线上的局地极小值）
  for k in range(-80, 81) {
    let t = k * calc.pi / 180
    let xr = 0.35 + 8.2 * calc.cos(t)
    let zr = 7.8 * calc.sin(t)
    mk(xr, zr)
  }
  // 赤道面上的局地极小值
  for k in range(0, 16) {
    mk(0.7 + k * 0.48, 0)
  }

  // 地球：半黑半白圆
  circ(cx, cy, 52, u, fill: white, color: ink, w: lw(1.4, u))
  let half = ()
  for k in range(0, 19) {
    let a = -90deg + k * 10deg
    half.push((cx + 52 * calc.cos(a), cy + 52 * calc.sin(a)))
  }
  poly(half, u, fill: ink, color: ink, w: 0.1pt)
})
