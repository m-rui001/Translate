// =====================================================================
//  图 ch02_fig12 —— 突触可塑性模型与测量对比（G/G_max）：
//  (a) 随脉冲数 potentiation/depression；(b) 随 ΔV（Δt=1 ms）；
//  (c) 随 Δt（ΔV=3.9 V）；(d) 随 ΔV（Δt=30 ms）
//  原图：figures/ch02_fig12.png（685×455），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, teal

#let W = 685
#let kit = kit(685, 455, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 455 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "zh", region: "cn")

#let red = rgb("#d02020")

// 绘制误差棒与数据点
#let pt(x, y, lo, hi) = {
  draw.line(P(x, y - lo), P(x, y + hi), stroke: st(ink, 1.2pt))
  ln((x - 4, y - lo), (x + 4, y - lo), stroke: st(ink, 1.2pt))
  ln((x - 4, y + hi), (x + 4, y + hi), stroke: st(ink, 1.2pt))
  circle(x, y, 3.2, fill: ink, stroke: none)
}
// 仅数据点
#let dot(x, y) = { circle(x, y, 3.2, fill: ink, stroke: none) }

#context canvas({
  draw.rect(P(0, 0), P(W, 455), fill: white, stroke: none)

  // 顶部图例
  circle(402, 12, 4, fill: ink)
  txt(412, 12, [测量], size: 9pt, anchor: "west")
  draw.line(P(508, 12), P(556, 12), stroke: st(red, 2.4pt))
  txt(562, 12, [可塑性模型], size: 9pt, anchor: "west")

  // ============ (a) ============
  txt(8, 44, [(a)], size: 12pt)
  let ax0 = 50
  let ax1 = 330
  let ay0 = 52
  let ay1 = 190
  rect(ax0, ay0, ax1, ay1, stroke: st(ink, 1.0pt))
  let Xa(v) = ax0 + (ax1 - ax0) * v / 2000
  let Ya(v) = ay1 - (ay1 - ay0) * v / 1.12
  txt(ax0 - 12, Ya(0), [0.0], size: 8pt, anchor: "east")
  txt(ax0 - 12, Ya(0.5), [0.5], size: 8pt, anchor: "east")
  txt(ax0 - 12, Ya(1.0), [1.0], size: 8pt, anchor: "east")
  txt(ax0 - 36, (ay0 + ay1) / 2, [$G/G_"max"$], size: 10pt, angle: 90deg)
  for v in (0, 1000, 2000) { txt(Xa(v), ay1 + 20, str(v), size: 9pt) }
  for v in (500, 1500) { ln((Xa(v), ay1), (Xa(v), ay1 - 5), stroke: st(ink, 0.9pt)) }
  txt((ax0 + ax1) / 2, ay1 + 42, [脉冲数], size: 10pt)
  // 曲线：上升后骤降
  let ca = ()
  for k in range(101) {
    let n = k / 100
    let t = n * 2000
    let g = if t <= 1000 { 1 / (1 + calc.exp(-(t - 420) / 120)) } else { calc.exp(-(t - 1000) / 190) + 0.02 }
    ca.push((Xa(t), Ya(calc.min(1.04, g))))
  }
  draw.line(..ca.map(p => P(p.at(0), p.at(1))), stroke: st(red, 2.2pt))
  for (t, g) in ((10, 0.04), (130, 0.2), (260, 0.55), (390, 0.72), (520, 0.88), (700, 1.0), (860, 0.93), (1030, 1.0),
    (1180, 0.26), (1300, 0.12), (1430, 0.16), (1550, 0.08), (1730, 0.05), (1930, 0.04)) {
    dot(Xa(t), Ya(g))
  }
  // 插图：1000x 脉冲示意
  rect(200, 76, 322, 132, stroke: st(ink, 0.8pt), fill: white, radius: 3pt)
  txt(244, 90, [1000×], size: 7pt)
  // 脉冲波形
  let pulse = ((214, 122), (222, 122), (222, 96), (268, 96), (268, 122), (286, 122), (286, 104), (310, 104), (310, 122), (318, 122))
  draw.line(..pulse.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 0.9pt))
  txt(286, 100, [$Δ V$], size: 7pt, fill: red)
  txt(248, 126, [$Δ t$], size: 7pt, fill: red)

  // ============ (b) ============
  txt(350, 44, [(b)], size: 12pt)
  let bx0 = 400
  let bx1 = 672
  let by0 = 56
  let by1 = 170
  rect(bx0, by0, bx1, by1, stroke: st(ink, 1.0pt))
  // x 2.5–4.0，y 对数 0.005–0.2
  let Xb(v) = bx0 + (bx1 - bx0) * (v - 2.5) / 1.5
  let Yb(v) = by1 - (by1 - by0) * (calc.log(v / 0.0045) / calc.log(45))
  txt(bx0 - 8, Yb(0.01), [0.01], size: 8pt, anchor: "east")
  txt(bx0 - 8, Yb(0.1), [0.1], size: 8pt, anchor: "east")
  for v in (2.5, 3, 3.5, 4) { ln((Xb(v), by1), (Xb(v), by1 - 5), stroke: st(ink, 0.9pt)); }
  txt(Xb(2.5), by1 + 20, [2.5], size: 9pt)
  txt(Xb(3), by1 + 20, [3], size: 9pt)
  txt(Xb(3.5), by1 + 20, [3.5], size: 9pt)
  txt(Xb(4) - 6, by1 + 20, [4], size: 9pt)
  txt(bx0 - 34, (by0 + by1) / 2, [$G/G_"max"$], size: 10pt, angle: 90deg)
  txt((bx0 + bx1) / 2, by1 + 40, [$Δ V$ (V)], size: 10pt)
  // 红线
  let cb = ()
  for k in range(41) {
    let v = 2.55 + k / 40 * 1.4
    let g = 0.0055 * calc.exp(1.9 * (v - 2.5))
    cb.push((Xb(v), Yb(g)))
  }
  draw.line(..cb.map(p => P(p.at(0), p.at(1))), stroke: st(red, 2.2pt))
  for (v, g, lo, hi) in ((2.52, 0.006, 0.002, 0.004), (2.86, 0.017, 0.006, 0.014), (3.32, 0.067, 0.04, 0.055), (3.68, 0.135, 0.075, 0.12)) {
    pt(Xb(v), Yb(g), (Yb(g - lo) - Yb(g)), (Yb(g + hi) - Yb(g)))
  }
  txt(540, 166, [Δt = 1 ms   N = 1000], size: 9pt)

  // ============ (c) ============
  txt(8, 262, [(c)], size: 12pt)
  let cx0 = 50
  let cx1 = 330
  let cy0 = 280
  let cy1 = 402
  rect(cx0, cy0, cx1, cy1, stroke: st(ink, 1.0pt))
  // x 0–30，y 对数 0.03–2
  let Xc(v) = cx0 + (cx1 - cx0) * v / 30
  let Yc(v) = cy1 - (cy1 - cy0) * (calc.log(v / 0.02) / calc.log(100))
  txt(cx0 - 8, Yc(0.1), [0.1], size: 8pt, anchor: "east")
  txt(cx0 - 8, Yc(1), [1], size: 8pt, anchor: "east")
  for v in (0, 5, 10, 15, 20, 25, 30) { ln((Xc(v), cy1), (Xc(v), cy1 - 5), stroke: st(ink, 0.9pt)); txt(Xc(v), cy1 + 20, str(v), size: 9pt) }
  txt(cx0 - 34, (cy0 + cy1) / 2, [$G/G_"max"$], size: 10pt, angle: 90deg)
  txt((cx0 + cx1) / 2, cy1 + 40, [$Δ t$ (ms)], size: 10pt)
  let cc = ()
  for k in range(41) {
    let t = k / 40 * 30
    let g = 0.6 / (1 + calc.exp(-(t - 10) / 7)) + 0.02 + 0.008 * t
    cc.push((Xc(t), Yc(g)))
  }
  draw.line(..cc.map(p => P(p.at(0), p.at(1))), stroke: st(red, 2.2pt))
  for (t, g, d) in ((2, 0.045, 0.028), (5, 0.13, 0.08), (10, 0.3, 0.14), (15, 0.55, 0.25), (30, 0.95, 0.35)) {
    pt(Xc(t), Yc(g), Yc(g - d) - Yc(g), Yc(g + d) - Yc(g))
  }
  txt(210, 396, [$Δ V$ = 3.9 V   N = 1000], size: 9pt)

  // ============ (d) ============
  txt(348, 262, [(d)], size: 12pt)
  let dx0 = 398
  let dx1 = 672
  let dy0 = 280
  let dy1 = 408
  rect(dx0, dy0, dx1, dy1, stroke: st(ink, 1.0pt))
  // x -3–-1，y 对数 0.008–2
  let Xd(v) = dx0 + (dx1 - dx0) * (v + 3) / 2
  let Yd(v) = dy1 - (dy1 - dy0) * (calc.log(v / 0.006) / calc.log(330))
  txt(dx0 - 8, Yd(0.01), [0.01], size: 8pt, anchor: "east")
  txt(dx0 - 8, Yd(0.1), [0.1], size: 8pt, anchor: "east")
  txt(dx0 - 8, Yd(1), [1], size: 8pt, anchor: "east")
  for v in (-3, -2.5, -2, -1.5, -1) {
    ln((Xd(v), dy1), (Xd(v), dy1 - 5), stroke: st(ink, 0.9pt))
    txt(Xd(v), dy1 + 20, str(v), size: 9pt)
  }
  txt(dx0 - 34, (dy0 + dy1) / 2, [$G/G_"max"$], size: 10pt, angle: 90deg)
  txt((dx0 + dx1) / 2, dy1 + 40, [$Δ V$ (V)], size: 10pt)
  let cd = ()
  for k in range(51) {
    let v = -2.75 + k / 50 * 1.7
    let g = 1 / (1 + calc.exp(-(v + 1.95) * 3.0))
    cd.push((Xd(v), Yd(g)))
  }
  draw.line(..cd.map(p => P(p.at(0), p.at(1))), stroke: st(red, 2.2pt))
  for (v, g, lo, hi) in ((-2.7, 0.036, 0.018, 0.04), (-2.4, 0.093, 0.045, 0.07), (-2.05, 0.27, 0.17, 0.22),
    (-1.68, 0.62, 0.33, 0.3), (-1.37, 0.97, 0.2, 0.2)) {
    pt(Xd(v), Yd(g), Yd(g - lo) - Yd(g), Yd(g + hi) - Yd(g))
  }
  txt(540, 402, [Δt = 30 ms   N = 1000], size: 9pt)
})
