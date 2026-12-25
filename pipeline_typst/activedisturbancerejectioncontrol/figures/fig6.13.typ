// =====================================================================
// 图 6.13 —— 基于误差 (error-based) 与基于输出 (output-based) 的 ADRC 阶跃响应
// 原图：figures/fig6.13.png（1402×492）
// 左：y(t)（蓝：error-based；绿虚线：output-based；灰点线：参考 r(t)）；
// 右：控制器输出 u(t)。t≈3.1 处有扰动阶跃。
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
#let cblue = rgb("#1f4e9c")

#context canvas({
  draw.rect(P(0, 0), P(W, 492), fill: white, stroke: none)

  // ================= 左面板：y(t) =================
  let x0 = 65
  let xp = 113.4
  let xt(t) = x0 + xp * t
  let y0 = 405
  let yp = 332.0
  let yv(v) = y0 - yp * v
  ln((x0, 25), (x0, y0), stroke: st(caxis, 0.9pt))
  ln((x0, y0), (xt(5.2), y0), stroke: st(caxis, 0.9pt))
  for t in range(0, 6) {
    ln((xt(t), y0), (xt(t), y0 + 9), stroke: st(caxis, 0.9pt))
    draw.content(P(xt(t), y0 + 28), text(size: 10pt, fill: ink, str(t)))
  }
  for (k, lab) in ("1", "0.5", "0").enumerate() {
    let yy = yv(1 - 0.5 * k)
    ln((x0, yy), (x0 - 9, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(x0 - 14, yy + 1), anchor: "east", text(size: 10pt, fill: ink, lab))
  }
  txt(355, 452, [时间（s）], size: 10pt)
  // 参考 r(t)：灰色点线
  pl(((xt(0.6), yv(1)), (xt(5.2), yv(1))), stroke: st(cgray, 1.6pt, dash: (1.4pt, 1.8pt)))
  // 绿色虚线：缓慢上升，扰动后下凹
  let g = ()
  for m in range(0, 141) {
    let t = m * 5.2 / 140
    let v = 1 - calc.exp(-t / 0.72)
    v = v - 0.075 * calc.exp(-calc.pow((t - 3.65) / 0.65, 2))
    g.push((xt(t), yv(v)))
  }
  pl(g, stroke: st(cgreen, 1.9pt, dash: (5pt, 4pt)))
  // 蓝色实线：快速上升、超调后稳定；扰动后下凹并恢复
  let b = ()
  for m in range(0, 141) {
    let t = m * 5.2 / 140
    let om = 11.2
    let sig = 11.0
    let v = 1 - calc.exp(-sig * t) * (calc.cos(om * t) + (sig / om) * calc.sin(om * t))
    v = v - 0.085 * calc.exp(-calc.pow((t - 3.55) / 0.55, 2))
    b.push((xt(t), yv(v)))
  }
  pl(b, stroke: st(cblue, 1.9pt))
  // 图例
  pl(((290, 303), (352, 303)), stroke: st(cgray, 1.6pt, dash: (1.4pt, 1.8pt)))
  draw.content(P(362, 303), anchor: "west", text(size: 10pt, fill: ink)[参考 $r(t)$])
  ln((290, 340), (352, 340), stroke: st(cblue, 1.9pt))
  draw.content(P(362, 340), anchor: "west", text(size: 9.2pt, fill: ink)[$y(t)$, 基于误差的 ADRC])
  ln((290, 377), (352, 377), stroke: st(cgreen, 1.9pt, dash: (5pt, 4pt)))
  draw.content(P(362, 377), anchor: "west", text(size: 10pt, fill: ink)[$y(t)$, 基于输出的 ADRC])

  // ================= 右面板：u(t) =================
  let xr = 780
  let xtr(t) = xr + xp * t
  let yr0 = 285
  let ypr = 14.0
  let yvr(v) = yr0 - ypr * v
  ln((xr, 10), (xr, 430), stroke: st(caxis, 0.9pt))
  ln((xr, 430), (xtr(5.2), 430), stroke: st(caxis, 0.9pt))
  for t in range(0, 6) {
    ln((xtr(t), 430), (xtr(t), 438), stroke: st(caxis, 0.9pt))
    draw.content(P(xtr(t), 452), text(size: 10pt, fill: ink, str(t)))
  }
  for (k, lab) in ("10", "0", "-10").enumerate() {
    let yy = yvr(10 - 10 * k)
    ln((xr, yy), (xr - 9, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(xr - 14, yy + 1), anchor: "east", text(size: 10pt, fill: ink, lab))
  }
  txt(1070, 476, [时间（s）], size: 10pt)
  // 绿色虚线：初始 8 衰减至 0.9；t=3.1 平滑上阶跃至 5.9
  let ug = ()
  for m in range(0, 141) {
    let t = m * 5.2 / 140
    let v = 0.9 + 7.1 * calc.exp(-t / 0.18) + 5.0 / (1 + calc.exp(-(t - 3.1) / 0.06))
    ug.push((xtr(t), yvr(v)))
  }
  pl(ug, stroke: st(cgreen, 1.9pt, dash: (5pt, 4pt)))
  // 蓝色实线：初始大幅尖峰与负向冲击，随后衰减；t=3.1 处尖峰后稳定
  let ub = ()
  for m in range(0, 141) {
    let t = m * 5.2 / 140
    let v = 0.9 + 17 * calc.exp(-calc.pow(t / 0.022, 2)) - 10.5 * calc.exp(-calc.pow((t - 0.14) / 0.055, 2)) + 0.75 * calc.exp(-calc.pow((t - 0.38) / 0.12, 2))
    v = v + 5.0 / (1 + calc.exp(-(t - 3.06) / 0.035)) + 1.55 * calc.exp(-calc.pow((t - 3.14) / 0.075, 2))
    ub.push((xtr(t), yvr(v)))
  }
  pl(ub, stroke: st(cblue, 1.9pt))
  // 图例
  ln((990, 62), (1055, 62), stroke: st(cblue, 1.9pt))
  draw.content(P(1065, 62), anchor: "west", text(size: 9.0pt, fill: ink)[$u(t)$, 基于误差的 ADRC])
  ln((990, 98), (1055, 98), stroke: st(cgreen, 1.9pt, dash: (5pt, 4pt)))
  draw.content(P(1065, 98), anchor: "west", text(size: 9.0pt, fill: ink)[$u(t)$, 基于输出的 ADRC])
})
