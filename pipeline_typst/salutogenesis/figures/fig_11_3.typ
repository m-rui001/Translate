// =====================================================================
// 图 11.3 —— 健康感（SOC）三种因子解法示意（CeTZ 手工重绘）
// 原图 1500×763 px；蓝/米/灰色方框与双向箭头分层排列。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 15.0
#let PW = 1500
#let PH = 763
#let U = W / PW
#let P(x, y) = (x * U, -y * U)
#let c-blue = rgb("#3F7EA6")
#let c-pale = rgb("#E3EBC9")
#let c-gray = rgb("#D5D5D5")
#set page(width: W * 1cm, height: PH * U * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial"), size: 7.5pt, lang: "zh")
#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  let bx(x0, y0, x1, y1, body, fill: c-gray, tc: black, sz: 7.5pt, bold: false) = {
    draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: stroke(paint: rgb("#777"), thickness: 0.5pt))
    draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: sz, fill: tc, weight: if bold {"bold"} else {"regular"}, body))
  }
  let darr(x, y0, y1) = {
    draw.line(P(x, y0), P(x, y1), stroke: stroke(thickness: 0.7pt), mark: (start: "stealth", end: "stealth", fill: black, size: 3pt))
  }
  let harr(x0, x1, y) = draw.line(P(x0, y), P(x1, y), stroke: stroke(thickness: 0.7pt), mark: (start: "stealth", end: "stealth", fill: black, size: 3pt))
  bx(110, 55, 955, 120, [连贯感], fill: c-blue, tc: white, sz: 9pt, bold: true)
  bx(210, 155, 830, 200, [单因子解，含三个维度#super[a]], fill: white)
  darr(520, 120, 155)
  // 三种维度
  bx(140, 300, 370, 355, [可理解性], fill: c-blue, tc: white, sz: 8pt, bold: true)
  bx(430, 300, 660, 355, [可管理性], fill: c-blue, tc: white, sz: 8pt, bold: true)
  bx(720, 300, 950, 355, [意义], fill: c-blue, tc: white, sz: 8pt, bold: true)
  harr(372, 428, 328); harr(662, 718, 328)
  darr(255, 200, 298); darr(545, 200, 298); darr(835, 200, 298)
  bx(210, 415, 830, 460, [三因子解，含三个维度#super[b]], fill: white)
  darr(255, 357, 413); darr(545, 357, 413); darr(835, 357, 413)
  bx(140, 520, 370, 575, [宽容与不宽容], fill: c-pale)
  bx(430, 520, 660, 575, [信任与不信任], fill: c-pale)
  bx(720, 520, 950, 575, [热情与抑郁], fill: c-pale)
  for x in (255, 545, 835) { darr(x, 462, 518) }
  bx(210, 635, 830, 680, [两因子解，含两个维度#super[c]], fill: white)
  for x in (255, 545, 835) { darr(x, 577, 633) }
  bx(260, 700, 580, 755, [可理解性-可管理性], fill: c-gray)
  bx(640, 700, 960, 755, [意义], fill: c-gray)
  darr(420, 682, 698); darr(800, 682, 698)
})
