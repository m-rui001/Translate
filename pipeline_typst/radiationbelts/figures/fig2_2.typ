// =====================================================================
// 图 2.2 —— 赤道平面内对流电场与共转电场的等势线（CeTZ 重绘）
// 原图：pipeline_typst/radiationbelts/figures/fig2_2.png（1161×512 px）
// 左：对流电场，水平等势线终止于弯曲的磁层顶；右：共转电场，近圆形闭合等势线。
// 两图均标出地方时 06/12/18/00 与场方向 E。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 1161
#let H = 512
#let u = 16 / W
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)

#canvas({
  bg(W, H, u)

  // ---------- 左面板：对流电场 ----------
  let lx0 = 99
  let lx1 = 447
  let ly0 = 61
  let ly1 = 386
  draw.rect(P(lx0, ly0, u), P(lx1, ly1, u), fill: none, stroke: (paint: ink, thickness: lw(0.9, u)))
  // 中央十字线
  draw.line(P((lx0 + lx1) / 2, ly0, u), P((lx0 + lx1) / 2, ly1, u), stroke: (paint: gray, thickness: lw(0.7, u)))
  draw.line(P(lx0, (ly0 + ly1) / 2, u), P(lx1, (ly0 + ly1) / 2, u), stroke: (paint: gray, thickness: lw(0.7, u)))

  // 磁层顶边界：左侧圆弧
  curve(((lx0, ly0), (lx0 + 24, ly0 + 5), (lx0 + 46, ly0 + 38), (lx0 + 52, (ly0 + ly1) / 2),
         (lx0 + 46, ly1 - 38), (lx0 + 24, ly1 - 5), (lx0, ly1)), u, color: ink, w: lw(0.9, u))

  // 水平等势线（被磁层顶截断）
  let cx = (lx0 + lx1) / 2
  let cy = (ly0 + ly1) / 2
  for k in range(1, 12) {
    let yy = ly0 + k * (ly1 - ly0) / 12
    // 在该高度处磁层顶的 x 位置（圆弧近似）
    let dy = (yy - cy) / ((ly1 - ly0) / 2)
    let xb = if calc.abs(dy) >= 1 { lx0 } else { lx0 + 52 - 52 * (1 - calc.sqrt(1 - dy * dy)) }
    let xedge = calc.min(xb, lx0 + 30)
    draw.line(P(xedge, yy, u), P(lx1, yy, u), stroke: (paint: ink, thickness: lw(0.7, u)))
  }
  // 地球（半黑半白）
  circ(cx, cy, 17, u, fill: white, color: ink, w: lw(1.0, u))
  draw.line(P(cx, cy - 17, u), P(cx, cy + 17, u), stroke: (paint: ink, thickness: lw(0.8, u)))
  // 右半圆填黑
  let half = ()
  for k in range(0, 19) {
    let a = -90deg + k * 10deg
    half.push((cx + 17 * calc.cos(a), cy + 17 * calc.sin(a)))
  }
  poly(half, u, fill: ink, color: ink, w: 0.1pt)

  // 场方向 E（向下）
  arrow((cx + 62, cy - 95), (cx + 62, cy - 15), u, color: ink, w: lw(1.2, u), scale: 0.9)
  draw.content(P(cx + 88, cy - 62, u), anchor: "center", text(font: pfont, size: 15pt)[E])
  // 磁层顶标注
  draw.content(P(95, 20, u), anchor: "center", text(font: pfont, size: 15pt)[磁层顶])
  arrow((113, 34), (lx0 + 14, ly0 + 23), u, color: ink, w: lw(1.0, u), scale: 0.8)

  // 地方时标注
  draw.content(P(cx, ly0 - 24, u), anchor: "center", text(font: pfont, size: 15pt)[06])
  draw.content(P(cx, ly1 + 28, u), anchor: "center", text(font: pfont, size: 15pt)[18])
  draw.content(P(lx0 - 32, cy, u), anchor: "center", text(font: pfont, size: 15pt)[12])
  draw.content(P(lx1 + 32, cy, u), anchor: "center", text(font: pfont, size: 15pt)[00])
  draw.content(P(cx, ly1 + 72, u), anchor: "center", text(font: pfont, size: 15pt)[对流电场])

  // ---------- 右面板：共转电场 ----------
  let rx0 = 657
  let rx1 = 1011
  let ry0 = 61
  let ry1 = 386
  let rcx = (rx0 + rx1) / 2
  let rcy = (ry0 + ry1) / 2
  draw.rect(P(rx0, ry0, u), P(rx1, ry1, u), fill: none, stroke: (paint: ink, thickness: lw(0.9, u)))
  draw.line(P(rcx, ry0, u), P(rcx, ry1, u), stroke: (paint: gray, thickness: lw(0.7, u)))
  draw.line(P(rx0, rcy, u), P(rx1, rcy, u), stroke: (paint: gray, thickness: lw(0.7, u)))
  // 磁层顶边界（上尖下伸）
  curve(((rx0 + 85, ry0), (rx0 + 35, ry0 + 60), (rx0 + 6, rcy - 20), (rx0 + 10, rcy + 50),
         (rx0 + 45, ry1), (rx1 - 55, ry1), (rx1 - 12, rcy + 45), (rx1 - 10, rcy - 30),
         (rx1 - 75, ry0)), u, color: ink, w: lw(0.9, u))
  // 同心圆等势线
  for rr in (35, 55, 78, 103, 130, 160) {
    oval(rcx, rcy, rr, rr, u, fill: none, color: ink, w: lw(0.7, u))
  }
  // 地球
  circ(rcx, rcy, 17, u, fill: white, color: ink, w: lw(1.0, u))
  let half2 = ()
  for k in range(0, 19) {
    let a = -90deg + k * 10deg
    half2.push((rcx + 17 * calc.cos(a), rcy + 17 * calc.sin(a)))
  }
  poly(half2, u, fill: ink, color: ink, w: 0.1pt)
  // 场方向标注
  draw.content(P(rx1 + 45, rcy - 105, u), anchor: "center", text(font: pfont, size: 15pt)[E])
  arrow((rx1 + 30, rcy - 105), (rx1 - 55, rcy - 75), u, color: ink, w: lw(1.1, u), scale: 0.8)
  // 地方时
  draw.content(P(rcx, ry0 - 24, u), anchor: "center", text(font: pfont, size: 15pt)[06])
  draw.content(P(rcx, ry1 + 28, u), anchor: "center", text(font: pfont, size: 15pt)[18])
  draw.content(P(rx0 - 35, rcy, u), anchor: "center", text(font: pfont, size: 15pt)[12])
  draw.content(P(rx1 + 35, rcy, u), anchor: "center", text(font: pfont, size: 15pt)[00])
  draw.content(P(rcx, ry1 + 72, u), anchor: "center", text(font: pfont, size: 15pt)[共转电场])
})
