// =====================================================================
// 图 9.8 —— 整定参数 (k_ESO, 半增益观测器) 对 G_yr 与 G_ur 的影响
// 原图：figures/fig9.8.png（1376×513）
// 左：G_yr；右：G_ur（k_ESO 越大，测量噪声引起的高频抖越明显）。
// 曲线：k_ESO=10（浅蓝）、k_ESO=10 半增益观测器（中蓝）、
//       k_ESO=5（浅绿）、k_ESO=5 半增益观测器（深绿）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1376
#let kit = kit(1376, 513, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 513 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let caxis = rgb("#333333")
#let clblue = rgb("#a9cfe8")
#let cmblue = rgb("#4a90c4")
#let clgreen = rgb("#a8d99a")
#let cgreen = rgb("#3a9a44")
#let wigg(t, a) = a * (0.55 * calc.sin(39 * t) + 0.45 * calc.sin(57 * t + 0.7) + 0.3 * calc.sin(23 * t + 1.3))

#context canvas({
  draw.rect(P(0, 0), P(W, 513), fill: white, stroke: none)

  // ================= 左：G_yr =================
  let x0 = 65
  let xp = 78.4
  let xt(t) = x0 + xp * t
  let y0 = 405
  let yp = 272.0
  let yv(v) = y0 - yp * v
  ln((x0, 65), (x0, y0), stroke: st(caxis, 0.9pt))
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
  txt(370, 26, [阶跃响应： $G_("yr")$, 整定影响], size: 9.6pt)
  txt(370, 470, [时间（s）], size: 10pt)
  // 4 条曲线：蓝系较快，绿系较慢
  let cs = (
    (clblue, 1.55, 1.55, 0.004),
    (cmblue, 1.58, 1.55, 0.004),
    (clgreen, 1.78, 1.55, 0.005),
    (cgreen, 1.82, 1.55, 0.005),
  )
  for (col, tau, p, na) in cs {
    let pts = ()
    for m in range(0, 121) {
      let t = m * 9 / 120
      let v = 1 - calc.exp(-calc.pow(t / tau, p)) + wigg(t, na)
      pts.push((xt(t), yv(v)))
    }
    pl(pts, stroke: st(col, 2.0pt))
  }
  // 图例
  let labsL = (
    (clblue, [$k_("ESO") = 10$]),
    (cmblue, [$k_("ESO") = 10$, 半增益观测器]),
    (clgreen, [$k_("ESO") = 5$]),
    (cgreen, [$k_("ESO") = 5$, 半增益观测器]),
  )
  for (k, r) in labsL.enumerate() {
    let yy = 292 + k * 43
    ln((295, yy), (362, yy), stroke: st(r.at(0), 2.0pt))
    draw.content(P(374, yy), anchor: "west", text(size: 10pt, fill: ink, r.at(1)))
  }

  // ================= 右：G_ur =================
  let xr = 800
  let xpr = 72.0
  let xtr(t) = xr + xpr * t
  let yr0 = 405
  let ypr = 206.0
  let yvr(v) = yr0 - ypr * v
  ln((xr, 65), (xr, yr0), stroke: st(caxis, 0.9pt))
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
  txt(1080, 26, [阶跃响应： $G_("ur")$, 整定影响], size: 9.6pt)
  txt(1080, 470, [时间（s）], size: 10pt)
  // 曲线（噪声幅度递减）
  let ru = (
    (clgreen, 0.02),
    (cgreen, 0.025),
    (cmblue, 0.14),
    (clblue, 0.30),
  )
  for (col, na) in ru {
    let pts = ()
    for m in range(0, 181) {
      let t = m * 9 / 180
      let base = if t < 0.28 { 1.55 - 2.9 * t } else { 0.72 + 0.28 * (1 - calc.exp(-(t - 0.28) / 0.3)) }
      let v = base + wigg(t, na) * (if t > 0.12 { 1 } else { 0 })
      pts.push((xtr(t), yvr(v)))
    }
    pl(pts, stroke: st(col, 1.7pt))
  }
  // 图例（上排两列）
  ln((835, 92), (895, 92), stroke: st(clblue, 2.0pt))
  draw.content(P(905, 92), anchor: "west", text(size: 10pt, fill: ink)[$k_("ESO") = 10$])
  ln((1000, 92), (1060, 92), stroke: st(cmblue, 2.0pt))
  draw.content(P(1070, 92), anchor: "west", text(size: 10pt, fill: ink)[$k_("ESO") = 10$, 半增益观测器])
  ln((835, 132), (895, 132), stroke: st(clgreen, 2.0pt))
  draw.content(P(905, 132), anchor: "west", text(size: 10pt, fill: ink)[$k_("ESO") = 5$])
  ln((1000, 132), (1060, 132), stroke: st(cgreen, 2.0pt))
  draw.content(P(1070, 132), anchor: "west", text(size: 10pt, fill: ink)[$k_("ESO") = 5$, 半增益观测器])
})
