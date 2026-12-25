// =====================================================================
// 图 6.17 —— 误差型 ADRC（不同采样周期 T）与输出型 ADRC 的阶跃响应
// 原图：figures/fig6.17.png（1402×492）
// 左：y(t)；右：u(t)。蓝线由深到浅为误差型 T = 0.1, 0.2, 0.3, 0.4, 0.5 s，
// 绿色虚线为输出型 ADRC，灰色点线为参考。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1402
#let kit = kit(1402, 492, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 492 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let caxis = rgb("#333333")
#let cgray = rgb("#9a9a9a")
#let cgreen = rgb("#8fc79a")
// 5 级蓝色（深 → 浅），对应 T = 0.1 → 0.5 s
#let blues = (rgb("#1f4e9c"), rgb("#3370b8"), rgb("#5b93cf"), rgb("#8fb6de"), rgb("#c2d6ec"))

#context canvas({
  draw.rect(P(0, 0), P(W, 492), fill: white, stroke: none)

  // ================= 左面板：y(t) =================
  let x0 = 75
  let xp = 252.0
  let xt(t) = x0 + xp * t
  let y0 = 405
  let yp = 310.0
  let yv(v) = y0 - yp * v
  ln((x0, 15), (x0, y0), stroke: st(caxis, 0.9pt))
  ln((x0, y0), (xt(2.4), y0), stroke: st(caxis, 0.9pt))
  for (k, lab) in ("0", "1", "2").enumerate() {
    ln((xt(k), y0), (xt(k), y0 + 9), stroke: st(caxis, 0.9pt))
    draw.content(P(xt(k), y0 + 28), text(size: 10pt, fill: ink, lab))
  }
  for (k, lab) in ("0", "0.5", "1").enumerate() {
    let yy = yv(0.5 * k)
    ln((x0, yy), (x0 - 9, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(x0 - 14, yy + 1), anchor: "east", text(size: 10pt, fill: ink, lab))
  }
  txt(355, 460, [时间（s）], size: 10pt)
  // 参考 1（灰色点线）
  pl(((x0, yv(1)), (xt(2.4), yv(1))), stroke: st(cgray, 1.6pt, dash: (1.4pt, 1.8pt)))
  // 输出型（绿色虚线）
  let g = ()
  for m in range(0, 91) {
    let t = m * 2.4 / 90
    g.push((xt(t), yv(1 - calc.exp(-calc.pow(t / 1.25, 1.75)))))
  }
  pl(g, stroke: st(cgreen, 1.9pt, dash: (5pt, 4pt)))
  // 5 条误差型曲线：T 越大上升越慢
  let taus = (0.55, 0.6, 0.72, 0.9, 1.15)
  for (j, tau) in taus.enumerate() {
    let pts = ()
    for m in range(0, 121) {
      let t = m * 2.4 / 120
      let v = 1 - calc.exp(-calc.pow(t / tau, 1.75))
      if j == 0 { v = v + 0.055 * calc.exp(-calc.pow((t - 0.72) / 0.45, 2)) }
      pts.push((xt(t), yv(v)))
    }
    pl(pts, stroke: st(blues.at(j), 1.9pt))
  }
  // 图例
  pl(((285, 265), (365, 265)), stroke: st(cgray, 1.6pt, dash: (1.4pt, 1.8pt)))
  draw.content(P(378, 265), anchor: "west", text(size: 10pt, fill: ink)[参考 $r(t)$])
  ln((285, 315), (365, 315), stroke: st(blues.at(0), 1.9pt))
  draw.content(P(378, 315), anchor: "west", text(size: 10pt, fill: ink)[$y(t)$, 基于误差的 ADRC])
  ln((285, 365), (365, 365), stroke: st(cgreen, 1.9pt, dash: (5pt, 4pt)))
  draw.content(P(378, 365), anchor: "west", text(size: 10pt, fill: ink)[$y(t)$, 基于输出的 ADRC])

  // ================= 右面板：u(t) =================
  let xr = 760
  let xtr(t) = xr + xp * t
  let yr0 = 348
  let ypr = 6.0
  let yvr(v) = yr0 - ypr * v
  ln((xr, 15), (xr, 412), stroke: st(caxis, 0.9pt))
  ln((xr, 412), (xtr(2.4), 412), stroke: st(caxis, 0.9pt))
  for (k, lab) in ("0", "1", "2").enumerate() {
    ln((xtr(k), 412), (xtr(k), 404), stroke: st(caxis, 0.9pt))
    draw.content(P(xtr(k), 439), text(size: 10pt, fill: ink, lab))
  }
  for (k, lab) in ("0", "20", "40").enumerate() {
    let yy = yvr(20 * k)
    ln((xr, yy), (xr - 9, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(xr - 14, yy + 1), anchor: "east", text(size: 10pt, fill: ink, lab))
  }
  txt(1040, 474, [时间（s）], size: 10pt)
  // 误差型 5 条曲线
  let amps = (40.5, 16.0, 9.0, 6.6, 5.0)
  let tps = (0.13, 0.12, 0.11, 0.11, 0.10)
  let dips = (10.5, 1.8, 0.9, 0.6, 0.4)
  let tds = (0.36, 0.30, 0.30, 0.30, 0.30)
  for j in range(5) {
    let A = amps.at(j)
    let tp = tps.at(j)
    let D = dips.at(j)
    let td = tds.at(j)
    let pts = ()
    for m in range(0, 121) {
      let t = m * 2.4 / 120
      let v = 0.5 + A * calc.pow(t / tp, 2) * calc.exp(2 * (1 - t / tp)) - D * calc.exp(-calc.pow((t - td) / 0.12, 2))
      if j == 0 { v = v + 0.5 * calc.exp(-calc.pow((t - 0.62) / 0.16, 2)) }
      pts.push((xtr(t), yvr(v)))
    }
    pl(pts, stroke: st(blues.at(j), 1.9pt))
  }
  // 输出型（绿色虚线）
  let ug = ()
  for m in range(0, 121) {
    let t = m * 2.4 / 120
    let v = 0.5 + 9.5 * calc.exp(-t / 0.055) + 0.8 * calc.exp(-calc.pow((t - 0.4) / 0.16, 2))
    ug.push((xtr(t), yvr(v)))
  }
  pl(ug, stroke: st(cgreen, 1.9pt, dash: (5pt, 4pt)))
  // 图例（右上）
  for j in range(5) {
    let yy = 55 + j * 40
    ln((902, yy), (972, yy), stroke: st(blues.at(j), 1.9pt))
    draw.content(P(984, yy), anchor: "west", text(size: 8.6pt, fill: ink)[$u(t)$, 基于误差的 ADRC, $T = 0.#(j + 1) "s"$])
  }
  ln((902, 255), (972, 255), stroke: st(cgreen, 1.9pt, dash: (5pt, 4pt)))
  draw.content(P(984, 255), anchor: "west", text(size: 8.6pt, fill: ink)[$u(t)$, 基于输出的 ADRC])
})
