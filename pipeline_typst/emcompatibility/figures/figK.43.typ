// 图 K.43 IEC 61000-4-11 短时电压中断
// CeTZ 手绘：100% → 0% 中断梯形波，tt/ts/tr 标注与点划线。
#import "./_kit.typ": *

#fig(660, 340, 15, u => {
  let y0 = 278.0
  let y100 = 66.0
  let y0v = 278.0
  let xb = 155.0
  let xc = 184.0
  let xd = 515.0
  let xe = 544.0
  let xf = 615.0
  draw.line(P(u, 75, y0 + 14), P(u, 645, y0 + 14), stroke: 1pt + ink, mark: (end: "stealth", scale: 0.55, fill: ink))
  draw.line(P(u, 75, y0 + 8), P(u, 75, 16), stroke: 1pt + ink, mark: (end: "stealth", scale: 0.55, fill: ink))
  txt(u, 34, 10, [$U_T$ (r.m.s.)], size: 9pt)
  txt(u, 628, y0 + 22, [时间], size: 9pt)
  txt(u, 42, 66, [100%], size: 8pt, anchor: "right")
  txt(u, 42, y0v, [0%], size: 8pt, anchor: "right")
  txt(u, 340, 22, [短暂的中断。], size: 10pt)
  txt(u, 250, 150, [$t_s$ = 电压降低持续时间], size: 9pt, anchor: "left")
  txt(u, 250, 170, [$t_f$ = 电压下降时间], size: 9pt, anchor: "left")
  txt(u, 250, 190, [$t_r$ = 电压上升时间], size: 9pt, anchor: "left")
  let pts = ((78, y100), (xb, y100), (xc, y0v), (xd, y0v), (xe, y100), (xf, y100))
  pl(u, pts, stroke: 1.5pt + blue)
  for x in (xb, xc, xd, xe) {
    draw.line(P(u, x, y100), P(u, x, 318), stroke: (paint: ink, thickness: 0.7pt))
  }
  for x in (xc + 132, xc + 146) {
    draw.line(P(u, x, 256), P(u, x, 320), stroke: (paint: rgb("#444444"), thickness: 0.7pt, dash: (6pt, 3pt, 1.5pt, 3pt)))
  }
  let da(a, b, y, lab) = {
    draw.line(P(u, a, y), P(u, b, y), stroke: (paint: ink, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", scale: 0.45, fill: ink))
    txt(u, (a + b) / 2, y - 12, lab, size: 8pt)
  }
  da(xb, xc, 318, [$t_t$])
  da(xc, xd, 318, [$t_s$])
  da(xd, xe, 318, [$t_r$])
})
