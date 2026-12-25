// =====================================================================
// nonlinearalgebra 图组公共绘图辅助（CeTZ 0.5.3）
// 坐标约定：原图像素坐标（左上原点，y 向下），P(x,y) 转换为画布坐标。
// =====================================================================
#import "@preview/cetz:0.5.3": draw

#let ink = rgb("#000000")
#let gray = rgb("#c0c0c0")
#let red = rgb("#e01020")
#let bluegray = rgb("#7080a0")

// 多边形填充（像素坐标数组）
#let poly(P, pts, fill: none, stroke: none, close: true) = {
  if pts.len() < 2 { return }
  let q = pts.map(p => P(p.at(0), p.at(1)))
  draw.line(..q, close: close, fill: fill, stroke: stroke)
}

// 平滑曲线（Catmull-Rom 通过给定控制点）
#let smooth(P, pts, col: ink, w: 1.2pt, close: false, fill: none) = {
  if pts.len() < 2 { return }
  let q = pts.map(p => P(p.at(0), p.at(1)))
  draw.catmull(..q, close: close, fill: fill, stroke: (paint: col, thickness: w))
}

// 实心圆点（散点/端点）
#let dot(P, x, y, r, col: ink) = {
  draw.circle(P(x, y), radius: r, fill: col, stroke: none)
}
