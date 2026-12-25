// =====================================================================
// 图 39.2 —— 健康生成群体氛围与集体/个体健康感（CeTZ 手工重绘）
// 原图 1004×767 px。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 13.0
#let PW = 1004
#let PH = 767
#let U = W / PW
#let P(x, y) = (x * U, -y * U)
#set page(width: W * 1cm, height: PH * U * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial"), size: 7.5pt, lang: "zh")
#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  let blue = rgb("#1F4E8C")
  let ell(cx, cy, rx, ry, sw: 1.6pt) = draw.circle(P(cx, cy), radius: (rx * U, ry * U), stroke: stroke(paint: blue, thickness: sw), fill: none)
  let lbl(x, y, body, sz: 9pt, fill: blue, bold: true) = draw.content(P(x, y), text(size: sz, fill: fill, weight: if bold {"bold"} else {"regular"}, body))
  let darr(x0, y0, x1, y1, both: true) = draw.line(P(x0, y0), P(x1, y1), stroke: stroke(paint: blue, thickness: 1.4pt), mark: (start: "stealth", end: "stealth", fill: blue, size: 4pt))
  // 外环与中环
  ell(502, 400, 355, 275)
  ell(502, 400, 270, 210, sw: 1.2pt)
  ell(502, 400, 110, 105, sw: 1.2pt)
  lbl(250, 35, [背景], sz: 10pt); lbl(760, 35, [背景], sz: 10pt)
  lbl(250, 750, [背景], sz: 10pt); lbl(760, 750, [背景], sz: 10pt)
  lbl(502, 155, [有益的群体气候], sz: 8pt, bold: false)
  lbl(502, 665, [有益的群体气候], sz: 8pt, bold: false)
  lbl(325, 245, [社交\\ 支持], sz: 9pt)
  lbl(675, 245, [身份], sz: 9pt)
  lbl(502, 360, [张力], sz: 9pt)
  lbl(502, 455, [活跃\\ 适应], sz: 8.5pt, bold: false)
  lbl(315, 540, [集体\\ SOC], sz: 9pt)
  lbl(690, 540, [个人\\ SOC], sz: 9pt)
  darr(360, 245, 635, 245)
  darr(375, 510, 620, 510)
  draw.line(P(502, 380), P(502, 435), stroke: stroke(paint: blue, thickness: 1.4pt), mark: (start: "stealth", end: "stealth", fill: blue, size: 4pt))
  // 向外箭头
  darr(150, 400, 45, 400); darr(855, 400, 960, 400)
})
