// =====================================================================
// 图 6.14 —— 误差型与输出型 ADRC 的正弦参考跟踪性能
// 原图：figures/fig6.14.png（1331×468）
// 左：y(t)（蓝：error-based；绿虚线：output-based；灰点线：参考 r(t)）；
// 右：控制器输出 u(t)。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1331
#let kit = kit(1331, 468, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 468 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let caxis = rgb("#333333")
#let cgray = rgb("#9a9a9a")
#let cgreen = rgb("#8fc79a")
#let cblue = rgb("#1f4e9c")

#context canvas({
  draw.rect(P(0, 0), P(W, 468), fill: white, stroke: none)

  // ================= 左面板：y(t) =================
  let x0 = 65
  let xp = 113.4
  let xt(t) = x0 + xp * t
  let y0 = 213
  let yp = 133.0
  let yv(v) = y0 - yp * v
  ln((x0, 10), (x0, 405), stroke: st(caxis, 0.9pt))
  ln((x0, 405), (xt(5.2), 405), stroke: st(caxis, 0.9pt))
  for t in range(0, 6) {
    ln((xt(t), 405), (xt(t), 413), stroke: st(caxis, 0.9pt))
    draw.content(P(xt(t), 428), text(size: 10pt, fill: ink, str(t)))
  }
  for (k, lab) in ("1", "0", "-1").enumerate() {
    let yy = yv(1 - k)
    ln((x0, yy), (x0 - 9, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(x0 - 14, yy + 1), anchor: "east", text(size: 10pt, fill: ink, lab))
  }
  txt(355, 440, [时间（s）], size: 10pt)
  // 参考 r(t)
  let rf = ()
  for m in range(0, 131) {
    let t = m * 5.2 / 130
    rf.push((xt(t), yv(calc.sin(2 * calc.pi * t / 3.0))))
  }
  pl(rf, stroke: st(cgray, 1.6pt, dash: (1.4pt, 1.8pt)))
  // 输出型（绿色虚线）：幅值衰减、相位滞后
  let g = ()
  for m in range(0, 131) {
    let t = m * 5.2 / 130
    g.push((xt(t), yv(0.72 * calc.sin(2 * calc.pi * (t - 0.7) / 3.0))))
  }
  pl(g, stroke: st(cgreen, 1.9pt, dash: (5pt, 4pt)))
  // 误差型（蓝色实线）：略超参考幅值
  let b = ()
  for m in range(0, 131) {
    let t = m * 5.2 / 130
    b.push((xt(t), yv(1.055 * calc.sin(2 * calc.pi * (t + 0.03) / 3.0))))
  }
  pl(b, stroke: st(cblue, 1.9pt))
  // 图例（上方居中）
  pl(((272, 46), (334, 46)), stroke: st(cgray, 1.6pt, dash: (1.4pt, 1.8pt)))
  draw.content(P(344, 46), anchor: "west", text(size: 10pt, fill: ink)[参考 $r(t)$])
  ln((272, 82), (334, 82), stroke: st(cblue, 1.9pt))
  draw.content(P(344, 82), anchor: "west", text(size: 9.2pt, fill: ink)[$y(t)$, 基于误差的 ADRC])
  ln((272, 118), (334, 118), stroke: st(cgreen, 1.9pt, dash: (5pt, 4pt)))
  draw.content(P(344, 118), anchor: "west", text(size: 10pt, fill: ink)[$y(t)$, 基于输出的 ADRC])

  // ================= 右面板：u(t) =================
  let xr = 790
  let xtr(t) = xr + xp * t
  let yr0 = 252
  let ypr = 9.0
  let yvr(v) = yr0 - ypr * v
  ln((xr, 10), (xr, 345), stroke: st(caxis, 0.9pt))
  ln((xr, 345), (xtr(5.2), 345), stroke: st(caxis, 0.9pt))
  for t in range(0, 6) {
    ln((xtr(t), 345), (xtr(t), 353), stroke: st(caxis, 0.9pt))
    draw.content(P(xtr(t), 368), text(size: 10pt, fill: ink, str(t)))
  }
  for (k, lab) in ("20", "10", "0", "-10").enumerate() {
    let yy = yvr(20 - 10 * k)
    ln((xr, yy), (xr - 9, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(xr - 14, yy + 1), anchor: "east", text(size: 10pt, fill: ink, lab))
  }
  txt(1080, 440, [时间（s）], size: 10pt)
  // 输出型：幅值较小、相位接近
  let ug = ()
  for m in range(0, 131) {
    let t = m * 5.2 / 130
    let v = 2.7 * calc.cos(2 * calc.pi * (t - 0.55) / 2.2)
    ug.push((xtr(t), yvr(v)))
  }
  pl(ug, stroke: st(cgreen, 1.9pt, dash: (5pt, 4pt)))
  // 误差型：初始约 24 的大尖峰，随后大幅正弦
  let ub = ()
  for m in range(0, 201) {
    let t = m * 5.2 / 200
    let v = 5.5 * calc.cos(2 * calc.pi * (t - 2.75) / 3.0) + 22 * calc.exp(-calc.pow((t - 0.08) / 0.07, 2)) - 3.0 * calc.exp(-calc.pow((t - 0.25) / 0.08, 2))
    ub.push((xtr(t), yvr(v)))
  }
  pl(ub, stroke: st(cblue, 1.9pt))
  // 图例（上方）
  ln((1000, 42), (1065, 42), stroke: st(cblue, 1.9pt))
  draw.content(P(1075, 42), anchor: "west", text(size: 9.0pt, fill: ink)[$u(t)$, 基于误差的 ADRC])
  ln((1000, 78), (1065, 78), stroke: st(cgreen, 1.9pt, dash: (5pt, 4pt)))
  draw.content(P(1075, 78), anchor: "west", text(size: 9.0pt, fill: ink)[$u(t)$, 基于输出的 ADRC])
})
