// 图 K.42 IEC 61000-4-11 40% 电压跌落 RMS
// CeTZ 手绘：100% → 40% 跌落梯形波、fall/rise 时间标注、ts 持续区间与点划线。
#import "./_kit.typ": *

#fig(660, 340, 15, u => {
  let y0 = 278.0
  let y100 = 66.0
  let y40 = 198.0
  let xa = 72.0
  let xb = 155.0
  let xc = 184.0
  let xd = 515.0
  let xe = 544.0
  let xf = 615.0
  // 坐标轴
  draw.line(P(u, 75, y0 + 14), P(u, 645, y0 + 14), stroke: 1pt + ink, mark: (end: "stealth", scale: 0.55, fill: ink))
  draw.line(P(u, 75, y0 + 8), P(u, 75, 16), stroke: 1pt + ink, mark: (end: "stealth", scale: 0.55, fill: ink))
  txt(u, 34, 10, [$U_T$ (r.m.s.)], size: 9pt)
  txt(u, 628, y0 + 22, [时间], size: 9pt)
  txt(u, 42, 66, [100%], size: 8pt, anchor: "right")
  txt(u, 42, 198, [40%], size: 8pt, anchor: "right")
  txt(u, 42, y0, [0%], size: 8pt, anchor: "right")
  // 标题与说明
  txt(u, 340, 22, [40% 电压跌落均方根值图形。], size: 10pt)
  txt(u, 250, 110, [$t_s$ = 电压降低持续时间], size: 9pt, anchor: "left")
  txt(u, 250, 130, [$t_f$ = 电压下降时间], size: 9pt, anchor: "left")
  txt(u, 250, 150, [$t_r$ = 电压上升时间], size: 9pt, anchor: "left")
  // 梯形波
  let pts = ((78, y100), (xb, y100), (xc, y40), (xd, y40), (xe, y100), (xf, y100))
  pl(u, pts, stroke: 1.5pt + blue)
  // 时间垂线
  for x in (xb, xc, xd, xe) {
    draw.line(P(u, x, y100), P(u, x, 318), stroke: (paint: ink, thickness: 0.7pt))
  }
  // 点划线（ts 中间）
  for x in (xc + 132, xc + 146) {
    draw.line(P(u, x, 176), P(u, x, 278), stroke: (paint: rgb("#444444"), thickness: 0.7pt, dash: (6pt, 3pt, 1.5pt, 3pt)))
  }
  // 底部时间双箭头
  let da(a, b, y, lab) = {
    draw.line(P(u, a, y), P(u, b, y), stroke: (paint: ink, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", scale: 0.45, fill: ink))
    txt(u, (a + b) / 2, y - 12, lab, size: 8pt)
  }
  da(xb, xc, 318, [$t_t$])
  da(xc, xd, 318, [$t_s$])
  da(xd, xe, 318, [$t_r$])
})
