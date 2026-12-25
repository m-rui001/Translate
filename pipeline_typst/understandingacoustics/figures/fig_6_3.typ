// =====================================================================
// 图 6.3 —— 矩形膜上的点激励位置及尺寸标注（Lx/4, Ly/2）
// 原图：pipeline_typst/understandingacoustics/figures/fig_6_3.png（543×490 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 543
#let Hp = 490
#let Wc = 11
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "en")

#let ink = luma(20)
#let xL = 114
#let xR = 531
#let yT = 6
#let yB = 396
#let px = 191     // 激励点 x（= Lx/4）
#let py = 199     // 激励点 y（= Ly/2）

// 双箭头尺寸线
#let dim(x0, y0, x1, y1) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: 0.6pt + ink)
  let dx = x1 - x0
  let dy = y1 - y0
  let L = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / L
  let uy = dy / L
  for (sx, sy, ex, ey) in ((x0, y0, x0 + ux, y0 + uy), (x1, y1, x1 - ux, y1 - uy)) {
    let k = 8
    draw.line(P(ex, ey), P(ex - (ux * k + uy * 5) * 0.5 + (if sx == x0 { 0 } else { 0 }), ey), stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 板的外框
  draw.rect(P(xL, yT), P(xR, yB), stroke: 1.0pt + ink, fill: white)
  // 中心线：竖直虚线 Lx/2，水平点划线 Ly/2
  draw.line(P((xL + xR) / 2, yT), P((xL + xR) / 2, yB), stroke: (paint: ink, thickness: 0.7pt, dash: (6pt, 4pt)))
  draw.line(P(xL, py), P(xR, py), stroke: (paint: ink, thickness: 0.7pt, dash: (8pt, 4pt, 1.5pt, 4pt)))

  // 激励点
  draw.circle(P(px, py), radius: 9 * u, fill: black, stroke: none)

  // 左侧竖向尺寸：Ly
  draw.line(P(20, yT), P(20, yB), stroke: 0.6pt + ink)
  draw.line(P(14, yT), P(34, yT), stroke: 0.6pt + ink)
  draw.line(P(14, yB), P(34, yB), stroke: 0.6pt + ink)
  draw.line(P(20, yT), P(12, yT + 12), stroke: 0.6pt + ink)
  draw.line(P(20, yT), P(28, yT + 12), stroke: 0.6pt + ink)
  draw.line(P(20, yB), P(12, yB - 12), stroke: 0.6pt + ink)
  draw.line(P(20, yB), P(28, yB - 12), stroke: 0.6pt + ink)
  draw.content(P(38, 196), text(size: 12pt)[$L_y$], anchor: "west")

  // 左侧 Ly/2 尺寸
  draw.line(P(70, py), P(72, py), stroke: 0.6pt + ink)
  draw.line(P(72, yB), P(72, py), stroke: 0.6pt + ink)
  draw.line(P(72, py), P(64, py + 12), stroke: 0.6pt + ink)
  draw.line(P(72, py), P(80, py + 12), stroke: 0.6pt + ink)
  draw.line(P(72, yB), P(64, yB - 12), stroke: 0.6pt + ink)
  draw.line(P(72, yB), P(80, yB - 12), stroke: 0.6pt + ink)
  draw.content(P(62, 305), text(size: 12pt)[$L_y slash 2$], anchor: "east")

  // 底部 Lx/4 尺寸
  draw.line(P(xL, 418), P(px, 418), stroke: 0.6pt + ink)
  draw.line(P(xL, 440), P(xL, 420), stroke: 0.6pt + ink)
  draw.line(P(px, 440), P(px, 420), stroke: 0.6pt + ink)
  draw.line(P(108, 418), P(128, 412), stroke: 0.6pt + ink)
  draw.line(P(108, 418), P(128, 424), stroke: 0.6pt + ink)
  draw.line(P(px + 6, 418), P(px + 26, 412), stroke: 0.6pt + ink)
  draw.line(P(px + 6, 418), P(px + 26, 424), stroke: 0.6pt + ink)
  draw.content(P(154, 424), text(size: 12pt)[$L_x slash 4$], anchor: "center")

  // 底部 Lx 尺寸
  draw.line(P(xL, 458), P(xR, 458), stroke: 0.6pt + ink)
  draw.line(P(xL, 452), P(xL, 486), stroke: 0.6pt + ink)
  draw.line(P(xR, 452), P(xR, 486), stroke: 0.6pt + ink)
  draw.line(P(xL, 458), P(xL + 14, 451), stroke: 0.6pt + ink)
  draw.line(P(xL, 458), P(xL + 14, 465), stroke: 0.6pt + ink)
  draw.line(P(xR, 458), P(xR - 14, 451), stroke: 0.6pt + ink)
  draw.line(P(xR, 458), P(xR - 14, 465), stroke: 0.6pt + ink)
  draw.content(P(335, 462), text(size: 12pt)[$L_x$], anchor: "center")
})
