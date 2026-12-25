// =====================================================================
// 图 9.7 —— 对象阶数 N 对 G_yr 与 G_ur 阶跃响应的影响
// 原图：figures/fig9.7.png（1360×505）
// 左：G_yr（N=2 浅绿较慢；N=1 深蓝较快）；右：G_ur（含测量噪声的高频抖动）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1360
#let kit = kit(1360, 505, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 505 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let caxis = rgb("#333333")
#let cgray = rgb("#9a9a9a")
#let cblue = rgb("#1f5fa8")
#let cgreen = rgb("#8fce99")
#let wigg(t, a) = a * (0.6 * calc.sin(37 * t) + 0.4 * calc.sin(53 * t + 1.2) + 0.3 * calc.sin(29 * t + 0.4))

#context canvas({
  draw.rect(P(0, 0), P(W, 505), fill: white, stroke: none)

  // ================= 左：G_yr =================
  let x0 = 65
  let xp = 76.5
  let xt(t) = x0 + xp * t
  let y0 = 405
  let yp = 301.0
  let yv(v) = y0 - yp * v
  ln((x0, 70), (x0, y0), stroke: st(caxis, 0.9pt))
  ln((x0, y0), (xt(9), y0), stroke: st(caxis, 0.9pt))
  for t in (0, 2, 4, 6, 8) {
    ln((xt(t), y0), (xt(t), y0 + 8), stroke: st(caxis, 0.9pt))
    draw.content(P(xt(t), y0 + 25), text(size: 10pt, fill: ink, str(t)))
  }
  for (k, lab) in ("1", "0.5", "0").enumerate() {
    let yy = yv(1 - 0.5 * k)
    ln((x0, yy), (x0 - 8, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(x0 - 13, yy + 1), anchor: "east", text(size: 10pt, fill: ink, lab))
  }
  txt(370, 28, [阶跃响应： $G_("yr")$，变化参数 order $N$], size: 9.6pt)
  txt(370, 465, [时间（s）], size: 10pt)
  // N=2（浅绿，较慢）
  let g = ()
  for m in range(0, 121) {
    let t = m * 9 / 120
    let v = 1 - calc.exp(-calc.pow(t / 1.32, 1.6)) + wigg(t, 0.004)
    g.push((xt(t), yv(v)))
  }
  pl(g, stroke: st(cgreen, 2.0pt))
  // N=1（深蓝，较快）
  let b = ()
  for m in range(0, 121) {
    let t = m * 9 / 120
    let v = 1 - calc.exp(-calc.pow(t / 1.02, 1.3)) + wigg(t, 0.004)
    b.push((xt(t), yv(v)))
  }
  pl(b, stroke: st(cblue, 2.0pt))
  // 图例
  ln((470, 345), (540, 345), stroke: st(cgreen, 2.0pt))
  draw.content(P(552, 345), anchor: "west", text(size: 10pt, fill: ink)[$N = 2$])
  ln((470, 385), (540, 385), stroke: st(cblue, 2.0pt))
  draw.content(P(552, 385), anchor: "west", text(size: 10pt, fill: ink)[$N = 1$])

  // ================= 右：G_ur =================
  let xr = 798
  let xpr = 70.5
  let xtr(t) = xr + xpr * t
  let yr0 = 405
  let ypr = 205.0
  let yvr(v) = yr0 - ypr * v
  ln((xr, 70), (xr, yr0), stroke: st(caxis, 0.9pt))
  ln((xr, yr0), (xtr(9), yr0), stroke: st(caxis, 0.9pt))
  for t in (0, 2, 4, 6, 8) {
    ln((xtr(t), yr0), (xtr(t), yr0 + 8), stroke: st(caxis, 0.9pt))
    draw.content(P(xtr(t), yr0 + 25), text(size: 10pt, fill: ink, str(t)))
  }
  for (k, lab) in ("1.5", "1", "0.5", "0").enumerate() {
    let yy = yvr(1.5 - 0.5 * k)
    ln((xr, yy), (xr - 8, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(xr - 13, yy + 1), anchor: "east", text(size: 10pt, fill: ink, lab))
  }
  txt(1085, 28, [阶跃响应： $G_("ur")$，变化参数 order $N$], size: 9.6pt)
  txt(1085, 465, [时间（s）], size: 10pt)
  // N=2（浅绿，大幅噪声）
  let g2 = ()
  for m in range(0, 161) {
    let t = m * 9 / 160
    let base = if t < 0.3 { 1.6 - 2.9 * t } else { 0.73 + 0.27 * (1 - calc.exp(-(t - 0.3) / 0.25)) }
    let v = base + wigg(t, 0.085) * (if t > 0.15 { 1 } else { 0 })
    g2.push((xtr(t), yvr(v)))
  }
  pl(g2, stroke: st(cgreen, 1.6pt))
  // N=1（深蓝，噪声小）
  let b2 = ()
  for m in range(0, 161) {
    let t = m * 9 / 160
    let v = if t < 1.0 { 0.93 + 0.55 * calc.exp(-t / 0.18) } else { 1.0 + 0.03 * calc.exp(-(t - 1.0) / 0.5) }
    v = v + wigg(t, 0.018)
    b2.push((xtr(t), yvr(v)))
  }
  pl(b2, stroke: st(cblue, 2.0pt))
  // 图例
  ln((1150, 350), (1220, 350), stroke: st(cgreen, 2.0pt))
  draw.content(P(1232, 350), anchor: "west", text(size: 10pt, fill: ink)[$N = 2$])
  ln((1150, 390), (1220, 390), stroke: st(cblue, 2.0pt))
  draw.content(P(1232, 390), anchor: "west", text(size: 10pt, fill: ink)[$N = 1$])
})
