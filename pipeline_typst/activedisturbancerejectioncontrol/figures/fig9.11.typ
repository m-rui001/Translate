// =====================================================================
// 图 9.11 —— 延迟预测器阶数 n_d 对 G_yr 与 G_ur 阶跃响应的影响
// 原图：figures/fig9.11.png（1351×509）
// 左：G_yr（黑线为基准；蓝/红线表示 n_d 增大时的超调或滞后）；
// 右：G_ur（离散阶梯控制量，n_d 增大时振荡加剧）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1351
#let kit = kit(1351, 509, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 509 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let caxis = rgb("#333333")
#let cblk = rgb("#111111")
#let cgray = rgb("#8a8a8a")
#let cbd = rgb("#1f6bb5")
#let cbl = rgb("#8ec0e8")
#let crd = rgb("#c0392b")
#let cro = rgb("#e88a6a")
#let quant(v, q) = calc.round(v / q) * q

#context canvas({
  draw.rect(P(0, 0), P(W, 509), fill: white, stroke: none)

  // ================= 左：G_yr =================
  let x0 = 65
  let xp = 520.0
  let xt(t) = x0 + xp * t
  let y0 = 405
  let yp = 337.0
  let yv(v) = y0 - yp * v
  ln((x0, 55), (x0, y0), stroke: st(caxis, 0.9pt))
  ln((x0, y0), (xt(2.25), y0), stroke: st(caxis, 0.9pt))
  for t in (0, 0.5, 1, 1.5, 2) {
    ln((xt(t), y0), (xt(t), y0 + 8), stroke: st(caxis, 0.9pt))
    draw.content(P(xt(t), y0 + 25), text(size: 10pt, fill: ink, str(t)))
  }
  for (k, lab) in ("1", "0.8", "0.6", "0.4", "0.2", "0").enumerate() {
    let yy = yv(1 - 0.2 * k)
    ln((x0, yy), (x0 - 8, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(x0 - 13, yy + 1), anchor: "east", text(size: 10pt, fill: ink, lab))
  }
  txt(370, 28, [阶跃响应： $G_("yr")$，变化参数 $n_("d")$], size: 9.8pt)
  txt(370, 468, [时间（s）], size: 10pt)
  // 基准黑线：线性上升到 0.45 后指数收敛
  let base(t) = if t < 0.08 { 0 } else if t < 0.25 { 0.45 * (t - 0.08) / 0.17 } else { 0.45 + 0.55 * (1 - calc.exp(-(t - 0.25) / 0.24)) }
  // 红色（略滞后后超调）
  let rr = ()
  for m in range(0, 141) {
    let t = m * 2.2 / 140
    let v = if t < 0.09 { 0 } else {
      1 - calc.exp(-calc.pow((t - 0.09) / 0.36, 1.75)) + 0.02 * calc.sin(2 * calc.pi * (t - 0.35) / 0.4) * calc.exp(-2 * (t - 0.3))
    }
    rr.push((xt(t), yv(calc.max(0, v))))
  }
  pl(rr, stroke: st(cro, 1.9pt))
  // 浅蓝（小超调）
  let bl = ()
  for m in range(0, 141) {
    let t = m * 2.2 / 140
    let v = if t < 0.08 { 0 } else { 1 - calc.exp(-calc.pow((t - 0.08) / 0.3, 1.9)) + 0.08 * calc.exp(-calc.pow((t - 0.42) / 0.12, 2)) - 0.06 * calc.exp(-calc.pow((t - 0.6) / 0.15, 2)) }
    bl.push((xt(t), yv(calc.max(0, v))))
  }
  pl(bl, stroke: st(cbl, 1.9pt))
  // 深蓝（明显超调后回落）
  let bd = ()
  for m in range(0, 141) {
    let t = m * 2.2 / 140
    let v = if t < 0.08 { 0 } else { 1 - calc.exp(-calc.pow((t - 0.08) / 0.26, 1.9)) + 0.05 * calc.exp(-calc.pow((t - 0.45) / 0.15, 2)) - 0.13 * calc.exp(-calc.pow((t - 0.63) / 0.13, 2)) }
    bd.push((xt(t), yv(calc.max(0, v))))
  }
  pl(bd, stroke: st(cbd, 1.9pt))
  // 黑色基准
  let bb = ()
  for m in range(0, 141) {
    let t = m * 2.2 / 140
    bb.push((xt(t), yv(base(t))))
  }
  pl(bb, stroke: st(cblk, 2.4pt))
  draw.content(P(420, 200), text(size: 10pt, fill: cgray)[$n_("d") ↑$])
  arr((390, 180), (305, 190), col: cgray, t: 0.8pt, scale: 0.38)

  // ================= 右：G_ur =================
  let xr = 800
  let xpr = 255.0
  let xtr(t) = xr + xpr * t
  let yr0 = 465
  let ypr = 80.0
  let yvr(v) = yr0 - ypr * v
  ln((xr, 70), (xr, 450), stroke: st(caxis, 0.9pt))
  ln((xr, 450), (xtr(2.2), 450), stroke: st(caxis, 0.9pt))
  for t in (0, 0.5, 1, 1.5, 2) {
    ln((xtr(t), 450), (xtr(t), 458), stroke: st(caxis, 0.9pt))
    draw.content(P(xtr(t), 475), text(size: 10pt, fill: ink, str(t)))
  }
  for (k, lab) in ("4", "3", "2", "1", "0", "-2").enumerate() {
    let v = (4, 3, 2, 1, 0, -2).at(k)
    let yy = yvr(v)
    ln((xr, yy), (xr - 8, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(xr - 13, yy + 1), anchor: "east", text(size: 10pt, fill: ink, lab))
  }
  txt(1080, 28, [阶跃响应： $G_("ur")$，变化参数 $n_("d")$], size: 9.8pt)
  txt(1080, 503, [时间（s）], size: 10pt)
  // 橙色（小偏移）
  let uo = ()
  for m in range(0, 161) {
    let t = m * 2.2 / 160
    let v = if t < 0.1 { 4.0 } else { 1 + 3.0 * calc.exp(-(t - 0.1) / 0.18) + 0.35 * calc.exp(-calc.pow((t - 0.55) / 0.18, 2)) }
    uo.push((xtr(t), yvr(quant(v, 0.16))))
  }
  pl(uo, stroke: st(cro, 1.9pt))
  // 红色（中振荡）
  let ur = ()
  for m in range(0, 161) {
    let t = m * 2.2 / 160
    let v = if t < 0.1 { 4.0 } else { 1 + 3.0 * calc.exp(-(t - 0.1) / 0.16) + 0.55 * calc.exp(-calc.pow((t - 0.33) / 0.11, 2)) + 0.45 * calc.exp(-calc.pow((t - 0.68) / 0.14, 2)) - 0.25 * calc.exp(-calc.pow((t - 0.52) / 0.08, 2)) }
    ur.push((xtr(t), yvr(quant(v, 0.16))))
  }
  pl(ur, stroke: st(crd, 1.9pt))
  // 浅蓝（较强振荡）
  let ubl = ()
  for m in range(0, 161) {
    let t = m * 2.2 / 160
    let v = if t < 0.04 { 4.0 } else { 1 + 3.0 * calc.exp(-(t - 0.04) / 0.14) + 0.75 * calc.exp(-(t - 0.04) / 0.75) * calc.sin(2 * calc.pi * (t - 0.04) / 0.42) }
    ubl.push((xtr(t), yvr(quant(v, 0.2))))
  }
  pl(ubl, stroke: st(cbl, 1.9pt))
  // 深蓝（最大振荡，阶梯）
  let ubd = ()
  for m in range(0, 181) {
    let t = m * 2.2 / 180
    let v = if t < 0.05 { 4.0 } else if t < 0.13 {
      4.0 + 0.75 * (t - 0.05) / 0.08
    } else {
      1 + 3.75 * calc.exp(-(t - 0.13) / 0.27) + 1.7 * calc.exp(-(t - 0.13) / 1.6) * calc.sin(2 * calc.pi * (t - 0.13) / 0.5 - 1.15)
    }
    ubd.push((xtr(t), yvr(quant(v, 0.25))))
  }
  pl(ubd, stroke: st(cbd, 1.9pt))
  // 黑色基准
  let ub = ()
  for m in range(0, 161) {
    let t = m * 2.2 / 160
    let v = 1 + 3.0 / (1 + calc.pow(t / 0.23, 1.35))
    ub.push((xtr(t), yvr(v)))
  }
  pl(ub, stroke: st(cblk, 2.4pt))
  draw.content(P(960, 140), text(size: 10pt, fill: cgray)[$n_("d") ↑$])
  arr((935, 155), (878, 200), col: cgray, t: 0.8pt, scale: 0.38)
})
