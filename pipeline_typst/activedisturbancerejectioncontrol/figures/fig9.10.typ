// =====================================================================
// 图 9.10 —— 延迟时间 T_d 对 G_yr 与 G_ur 阶跃响应的影响
// 原图：figures/fig9.10.png（1351×505）
// 左：G_yr（黑线为无延迟；绿线族 T_d 增大时出现延迟与振荡）；
// 右：G_ur（绿线族呈阶梯状离散控制量并发生持续振荡）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1351
#let kit = kit(1351, 505, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 505 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let caxis = rgb("#333333")
#let cblk = rgb("#111111")
#let cgray = rgb("#8a8a8a")
#let cgdark = rgb("#1b6b2c")
#let cgmid = rgb("#4c9c50")
#let cglight = rgb("#9ed48a")

#let quant(v, q) = calc.round(v / q) * q

#context canvas({
  draw.rect(P(0, 0), P(W, 505), fill: white, stroke: none)

  // ================= 左：G_yr =================
  let x0 = 68
  let xp = 280.0
  let xt(t) = x0 + xp * t
  let y0 = 405
  let yp = 260.0
  let yv(v) = y0 - yp * v
  ln((x0, 70), (x0, y0), stroke: st(caxis, 0.9pt))
  ln((x0, y0), (xt(2.2), y0), stroke: st(caxis, 0.9pt))
  for t in (0, 0.5, 1, 1.5, 2) {
    ln((xt(t), y0), (xt(t), y0 + 8), stroke: st(caxis, 0.9pt))
    draw.content(P(xt(t), y0 + 25), text(size: 10pt, fill: ink, str(t)))
  }
  for (k, lab) in ("1", "0.5", "0").enumerate() {
    let yy = yv(1 - 0.5 * k)
    ln((x0, yy), (x0 - 8, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(x0 - 13, yy + 1), anchor: "east", text(size: 10pt, fill: ink, lab))
  }
  txt(370, 28, [阶跃响应： $G_("yr")$，变化参数 $T_"d"$], size: 9.8pt)
  txt(370, 468, [时间（s）], size: 10pt)
  // 浅绿：小延迟、小振荡
  let gl = ()
  for m in range(0, 141) {
    let t = m * 2.2 / 140
    let v = if t < 0.04 { 0 } else {
      1 - calc.exp(-calc.pow((t - 0.04) / 0.42, 2.0)) + 0.03 * calc.sin(2 * calc.pi * (t - 0.25) / 0.42) * calc.exp(-1.5 * (t - 0.25))
    }
    gl.push((xt(t), yv(calc.max(0, v))))
  }
  pl(gl, stroke: st(cglight, 2.0pt))
  // 中绿：较大振荡
  let gm = ()
  for m in range(0, 141) {
    let t = m * 2.2 / 140
    let v = if t < 0.09 { 0 } else {
      1 - calc.exp(-calc.pow((t - 0.09) / 0.5, 1.9)) + 0.07 * calc.sin(2 * calc.pi * (t - 0.32) / 0.42) * calc.exp(-0.9 * (t - 0.32))
    }
    gm.push((xt(t), yv(calc.max(0, v))))
  }
  pl(gm, stroke: st(cgmid, 2.0pt))
  // 深绿：延迟 0.13，持续等幅振荡
  let gd = ()
  for m in range(0, 161) {
    let t = m * 2.2 / 160
    let v = if t < 0.13 { 0 } else {
      1 - calc.exp(-calc.pow((t - 0.13) / 0.55, 1.8)) + 0.19 * calc.sin(2 * calc.pi * (t - 0.32) / 0.44 + 0.35) * (1 - 0.25 * calc.exp(-(t - 0.3)))
    }
    gd.push((xt(t), yv(calc.max(0, v))))
  }
  pl(gd, stroke: st(cgdark, 2.0pt))
  // 黑线：无延迟
  let b = ()
  for m in range(0, 141) {
    let t = m * 2.2 / 140
    b.push((xt(t), yv(1 - calc.exp(-calc.pow(t / 0.55, 2.3)))))
  }
  pl(b, stroke: st(cblk, 2.2pt))
  draw.content(P(240, 400), text(size: 10pt, fill: cgray)[$T_("d") ↑$])
  arr((190, 392), (112, 382), col: cgray, t: 0.8pt, scale: 0.38)

  // ================= 右：G_ur =================
  let xr = 800
  let xpr = 260.0
  let xtr(t) = xr + xpr * t
  let yr0 = 328
  let ypr = 36.5
  let yvr(v) = yr0 - ypr * v
  let ybot = 405
  ln((xr, 70), (xr, ybot), stroke: st(caxis, 0.9pt))
  ln((xr, ybot), (xtr(2.2), ybot), stroke: st(caxis, 0.9pt))
  for t in (0, 0.5, 1, 1.5, 2) {
    ln((xtr(t), ybot), (xtr(t), ybot + 8), stroke: st(caxis, 0.9pt))
    draw.content(P(xtr(t), ybot + 25), text(size: 10pt, fill: ink, str(t)))
  }
  for (k, lab) in ("6", "4", "2", "0", "-2").enumerate() {
    let yy = yvr(6 - 2 * k)
    ln((xr, yy), (xr - 8, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(xr - 13, yy + 1), anchor: "east", text(size: 10pt, fill: ink, lab))
  }
  txt(1080, 28, [阶跃响应： $G_("ur")$，变化参数 $T_"d"$], size: 9.8pt)
  txt(1080, 468, [时间（s）], size: 10pt)
  // 浅绿：小振荡（阶梯）
  let ul = ()
  for m in range(0, 161) {
    let t = m * 2.2 / 160
    let v = if t < 0.1 { 4.0 } else {
      1 + 3.0 * calc.exp(-(t - 0.1) / 0.16) + 0.9 * calc.exp(-(t - 0.1) / 0.5) * calc.sin(2 * calc.pi * (t - 0.1) / 0.45)
    }
    ul.push((xtr(t), yvr(quant(v, 0.2))))
  }
  pl(ul, stroke: st(cglight, 2.0pt))
  // 中绿：中等振荡（阶梯）
  let um = ()
  for m in range(0, 161) {
    let t = m * 2.2 / 160
    let v = if t < 0.06 { 4.0 } else {
      1 + 3.0 * calc.exp(-(t - 0.06) / 0.14) + 1.7 * calc.exp(-(t - 0.06) / 0.8) * calc.sin(2 * calc.pi * (t - 0.06) / 0.45 + 0.1)
    }
    um.push((xtr(t), yvr(quant(v, 0.2))))
  }
  pl(um, stroke: st(cgmid, 2.0pt))
  // 深绿：大振荡（阶梯）
  let ud = ()
  for m in range(0, 181) {
    let t = m * 2.2 / 180
    let v = if t < 0.02 { 4.0 } else {
      1 + 3.0 * calc.exp(-(t - 0.02) / 0.12) + 3.15 * calc.exp(-(t - 0.02) / 1.35) * calc.sin(2 * calc.pi * (t - 0.02) / 0.45 + 0.15)
    }
    ud.push((xtr(t), yvr(quant(v, 0.25))))
  }
  pl(ud, stroke: st(cgdark, 2.0pt))
  // 黑线：无延迟平滑衰减
  let ub = ()
  for m in range(0, 161) {
    let t = m * 2.2 / 160
    let v = 1 + 3.0 / (1 + calc.pow(t / 0.22, 1.7))
    ub.push((xtr(t), yvr(v)))
  }
  pl(ub, stroke: st(cblk, 2.2pt))
  draw.content(P(985, 120), text(size: 10pt, fill: cgray)[$T_("d") ↑$])
  arr((960, 135), (900, 190), col: cgray, t: 0.8pt, scale: 0.38)
})
