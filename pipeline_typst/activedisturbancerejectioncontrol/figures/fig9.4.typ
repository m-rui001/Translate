// =====================================================================
// 图 9.4 —— 控制量增量限幅 Δu_max 对闭环阶跃响应的影响
// 原图：figures/fig9.4.png（1301×680）
// 上：y(t)（蓝：无限幅；深绿：Δu_max=1/s；浅绿：Δu_max=0.5/s）；
// 下：u(t)（呈阶梯状），t=10 处输入扰动 d 阶跃到 0.5。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1301
#let kit = kit(1301, 680, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 680 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let caxis = rgb("#333333")
#let cgray = rgb("#9a9a9a")
#let cblue = rgb("#2f87c8")
#let cgreen = rgb("#2e9b3a")
#let clgreen = rgb("#9ed48a")
#let cpur = rgb("#b89acc")
#let step01(t, t0, w) = 1 / (1 + calc.exp(-(t - t0) / w))

#context canvas({
  draw.rect(P(0, 0), P(W, 680), fill: white, stroke: none)

  // ================= 上：y(t) =================
  let x0 = 68
  let xp = 74.5
  let xt(t) = x0 + xp * t
  let ytop = 252
  let ypt = 228.0
  let yv(v) = ytop - ypt * v
  ln((x0, 8), (x0, 252), stroke: st(caxis, 0.9pt))
  ln((x0, 252), (xt(16.3), 252), stroke: st(caxis, 0.9pt))
  for t in (0, 5, 10, 15) {
    ln((xt(t), 252), (xt(t), 261), stroke: st(caxis, 0.9pt))
    draw.content(P(xt(t), 280), text(size: 10pt, fill: ink, str(t)))
  }
  for (k, lab) in ("1", "0.5", "0").enumerate() {
    let yy = yv(1 - 0.5 * k)
    ln((x0, yy), (x0 - 9, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(x0 - 14, yy + 1), anchor: "east", text(size: 10pt, fill: ink, lab))
  }
  txt(650, 328, [时间（s）], size: 10pt)
  pl(((x0, yv(1)), (xt(16.3), yv(1))), stroke: st(cgray, 1.5pt, dash: (1.5pt, 1.8pt)))
  // 扰动 d 阶跃到 0.5
  pl(((xt(10), yv(0)), (xt(10), yv(0.5)), (xt(16.3), yv(0.5))), stroke: st(cpur, 1.7pt, dash: (5pt, 3pt)))
  // 三条 y 曲线
  for (col, tau, p, ov, tp, w) in (
    (cblue, 1.22, 1.62, 0.018, 11.35, 0.65),
    (cgreen, 1.32, 1.62, 0.055, 11.4, 0.8),
    (clgreen, 1.55, 1.6, 0.07, 12.3, 0.9),
  ) {
    let pts = ()
    for m in range(0, 201) {
      let t = m * 16.3 / 200
      let v = 1 - calc.exp(-calc.pow(t / tau, p))
      if t > 10 { v = v + ov * calc.exp(-calc.pow((t - tp) / w, 2)) }
      pts.push((xt(t), yv(v)))
    }
    pl(pts, stroke: st(col, 2.0pt))
  }
  // 图例
  pl(((468, 86), (546, 86)), stroke: st(cgray, 1.5pt, dash: (1.5pt, 1.8pt)))
  draw.content(P(560, 86), anchor: "west", text(size: 8.6pt, fill: ink)[参考 $r$])
  ln((468, 122), (546, 122), stroke: st(cgreen, 2.0pt))
  draw.content(P(560, 122), anchor: "west", text(size: 8.6pt, fill: ink)[$y(t)$, $Δ u_("max") = 1 \/ "s"$])
  ln((468, 158), (546, 158), stroke: st(cblue, 2.0pt))
  draw.content(P(560, 158), anchor: "west", text(size: 8.6pt, fill: ink)[$y(t)$, $Δ u_("max")$ 无限制])
  pl(((824, 86), (902, 86)), stroke: st(cpur, 1.7pt, dash: (5pt, 3pt)))
  draw.content(P(916, 86), anchor: "west", text(size: 8.6pt, fill: ink)[输入扰动 $d$])
  ln((824, 122), (902, 122), stroke: st(clgreen, 2.0pt))
  draw.content(P(916, 122), anchor: "west", text(size: 8.6pt, fill: ink)[$y(t)$, $Δ u_("max") = 0.5 \/ "s"$])

  // ================= 下：u(t) =================
  let ybot = 628
  let ypb = 130.0
  let yvb(v) = ybot - ypb * v
  ln((x0, 400), (x0, 628), stroke: st(caxis, 0.9pt))
  ln((x0, 628), (xt(16.3), 628), stroke: st(caxis, 0.9pt))
  for t in (0, 5, 10, 15) {
    ln((xt(t), 628), (xt(t), 637), stroke: st(caxis, 0.9pt))
    draw.content(P(xt(t), 655), text(size: 10pt, fill: ink, str(t)))
  }
  for (k, lab) in ("1.5", "1", "0.5", "0").enumerate() {
    let yy = yvb(1.5 - 0.5 * k)
    ln((x0, yy), (x0 - 9, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(x0 - 14, yy + 1), anchor: "east", text(size: 10pt, fill: ink, lab))
  }
  txt(650, 672, [时间（s）], size: 10pt)
  // 蓝色：无限幅 u
  let ub = ()
  for m in range(0, 241) {
    let t = m * 16.3 / 240
    let v = 1.0 + 0.6 * calc.exp(-t / 0.35) * (1 - step01(t, 0.15, 0.02)) + 0.55 * calc.exp(-calc.pow((t - 0.07) / 0.04, 2))
    if t > 10 { v = v + 0.95 * step01(t, 10.02, 0.03) - 0.5 * step01(t, 10.9, 0.05) - 0.45 * step01(t, 11.6, 0.08) }
    ub.push((xt(t), yvb(calc.min(1.62, v))))
  }
  pl(ub, stroke: st(cblue, 2.0pt))
  // 深绿：Δu_max=1/s
  let ug = ()
  for m in range(0, 241) {
    let t = m * 16.3 / 240
    let v = 0.02 + 0.98 * step01(t, 1.15, 0.32) - 0.06 * calc.exp(-calc.pow((t - 1.9) / 0.35, 2))
    if t > 10 { v = 1.0 - 0.5 * step01(t, 10.55, 0.32) - 0.06 * step01(t, 10.2, 0.08) * (1 - step01(t, 10.7, 0.1)) }
    ug.push((xt(t), yvb(v)))
  }
  pl(ug, stroke: st(cgreen, 2.0pt))
  // 浅绿：Δu_max=0.5/s
  let ulg = ()
  for m in range(0, 241) {
    let t = m * 16.3 / 240
    let v = 0.01 + 0.99 * step01(t, 1.7, 0.6)
    if t > 10 { v = 1.0 - 0.5 * step01(t, 11.2, 0.55) }
    ulg.push((xt(t), yvb(v)))
  }
  pl(ulg, stroke: st(clgreen, 2.0pt))
  // 图例
  ln((560, 415), (638, 415), stroke: st(cgreen, 2.0pt))
  draw.content(P(652, 415), anchor: "west", text(size: 8.6pt, fill: ink)[$u(t)$, $Δ u_("max") = 1 \/ "s"$])
  ln((560, 452), (638, 452), stroke: st(cblue, 2.0pt))
  draw.content(P(652, 452), anchor: "west", text(size: 8.6pt, fill: ink)[$u(t)$, $Δ u_("max")$ 无限制])
  ln((880, 415), (958, 415), stroke: st(clgreen, 2.0pt))
  draw.content(P(972, 415), anchor: "west", text(size: 8.6pt, fill: ink)[$u(t)$, $Δ u_("max") = 0.5 \/ "s"$])
  // 扰动标注
  draw.content(P(690, 562), text(size: 10pt, fill: cgray)[输入扰动阶跃 $d$])
  arr((722, 546), (838, 490), col: cgray, t: 0.8pt, scale: 0.4)
})
