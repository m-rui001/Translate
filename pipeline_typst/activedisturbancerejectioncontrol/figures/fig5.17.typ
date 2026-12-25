// =====================================================================
// 图 5.17 —— 额外零点（时间常数 T_Z）对 G_yr 与 G_ur 阶跃响应的影响
// 原图：figures/fig5.17.png（1385×503）
// 左：G_yr（T_Z<0 时为右半平面零点，蓝；T_Z>0 时为左半平面零点，红；黑为无零点）。
//     左下角为 t∈[0,1] 的局部放大框，右侧为放大插图。
// 右：G_ur（右半平面零点产生大幅初始尖峰与振荡）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1385
#let kit = kit(1385, 503, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 503 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let caxis = rgb("#333333")
#let cblk = rgb("#111111")
#let cgray = rgb("#8a8a8a")
#let reds = (rgb("#670720"), rgb("#8a0d25"), rgb("#a51b2d"), rgb("#bd3438"), rgb("#d15646"), rgb("#e47f62"), rgb("#f0a98a"))
#let blues = (rgb("#1b3f80"), rgb("#255fa4"), rgb("#3a84ba"), rgb("#5ea3cc"), rgb("#8ec2de"), rgb("#c4dfef"))

#context canvas({
  draw.rect(P(0, 0), P(W, 503), fill: white, stroke: none)

  // ================= 左面板：G_yr =================
  let x = 78
  let y0 = 405
  let xp = 55.7
  let yp = 313
  let xt(t) = x + xp * t
  let yv(v) = y0 - yp * v
  ln((x, 88), (x, y0), stroke: st(caxis, 0.9pt))
  ln((x, y0), (x + 10 * xp, y0), stroke: st(caxis, 0.9pt))
  for t in (0, 2, 4, 6, 8, 10) {
    ln((xt(t), y0), (xt(t), y0 + 9), stroke: st(caxis, 0.9pt))
    draw.content(P(xt(t), y0 + 25), text(size: 7.8pt, fill: ink, str(t)))
  }
  for (k, lab) in ("1", "0.5", "0").enumerate() {
    let yy = yv(1 - 0.5 * k)
    ln((x, yy), (x - 9, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(x - 14, yy + 1), anchor: "east", text(size: 7.8pt, fill: ink, lab))
  }
  txt(355, 26, [阶跃响应： $G_("yr")$, 附加零点], size: 8.8pt)
  txt(355, 448, [时间（s）], size: 8.4pt)
  // 红色（LHP 零点）与蓝色（RHP 零点）曲线族
  for j in range(6) {
    let u0 = j / 5
    let tau = 1.32 + 0.12 * u0
    let pts = ()
    for m in range(0, 81) {
      let t = m * 10 / 80
      let v = 1 - calc.exp(-calc.pow(t / tau, 1.5))
      v = v - (0.03 * (1 - u0)) * calc.exp(-calc.pow((t - 0.32) / 0.16, 2))
      pts.push((xt(t), yv(v)))
    }
    pl(pts, stroke: st(reds.at(6 - j), 1.6pt))
  }
  for j in range(6) {
    let u0 = j / 5
    let tau = 1.45 + 0.32 * u0
    let pts = ()
    for m in range(0, 81) {
      let t = m * 10 / 80
      let v = 1 - calc.exp(-calc.pow(t / tau, 1.5))
      v = v + 0.075 * (1 + 0.4 * u0) * calc.exp(-calc.pow((t - 0.32) / 0.14, 2))
      pts.push((xt(t), yv(v)))
    }
    pl(pts, stroke: st(blues.at(j), 1.6pt))
  }
  // 黑色：无额外零点
  let bpts = ()
  for m in range(0, 81) {
    let t = m * 10 / 80
    let v = 1 - calc.exp(-calc.pow(t / 1.38, 1.5))
    bpts.push((xt(t), yv(v)))
  }
  pl(bpts, stroke: st(cblk, 2.2pt))

  // 左下角原图局部小框（t∈[0,1]）与放大插图
  rect(xt(0), yv(1.0), xt(1.0), yv(0), fill: none, stroke: st(cgray, 0.7pt), radius: 2pt)
  ln((xt(1.0), yv(0.25)), (355, 130), stroke: st(cgray, 0.7pt))
  ln((xt(1.0), yv(0)), (355, 310), stroke: st(cgray, 0.7pt))
  rect(355, 130, 580, 310, fill: white, stroke: st(cgray, 0.7pt), radius: 2pt)
  let zi(t, v) = (355 + t * 225, 310 - v * 720)
  for j in range(6) {
    let u0 = j / 5
    let tau = 1.32 + 0.12 * u0
    let pts = ()
    for m in range(0, 41) {
      let t = m / 40
      let v = 1 - calc.exp(-calc.pow(t / tau, 1.5))
      v = v - (0.03 * (1 - u0)) * calc.exp(-calc.pow((t - 0.32) / 0.16, 2))
      pts.push(zi(t, v))
    }
    pl(pts, stroke: st(reds.at(6 - j), 1.5pt))
  }
  for j in range(6) {
    let u0 = j / 5
    let tau = 1.45 + 0.32 * u0
    let pts = ()
    for m in range(0, 41) {
      let t = m / 40
      let v = 1 - calc.exp(-calc.pow(t / tau, 1.5))
      v = v + 0.075 * (1 + 0.4 * u0) * calc.exp(-calc.pow((t - 0.32) / 0.14, 2))
      pts.push(zi(t, v))
    }
    pl(pts, stroke: st(blues.at(j), 1.5pt))
  }
  let bpts2 = ()
  for m in range(0, 41) {
    let t = m / 40
    bpts2.push(zi(t, 1 - calc.exp(-calc.pow(t / 1.38, 1.5))))
  }
  pl(bpts2, stroke: st(cblk, 2.0pt))
  // 注释：|T_Z| ↑, T_Z < 0（带灰色箭头）
  draw.content(P(230, 385), anchor: "west", text(size: 8.0pt, fill: cgray)[$|T_Z| ↑, T_Z < 0$])
  arr((150, 377), (205, 380), col: cgray, t: 0.8pt, scale: 0.4)

  // ================= 右面板：G_ur =================
  let xr = 775
  let yr0 = 435
  let xpr = 59.5
  let ypr = 200
  let xtr(t) = xr + xpr * t
  let yvr(v) = yr0 - ypr * v
  ln((xr, 60), (xr, yr0), stroke: st(caxis, 0.9pt))
  ln((xr, yr0), (xr + 10 * xpr, yr0), stroke: st(caxis, 0.9pt))
  for t in (0, 2, 4, 6, 8, 10) {
    ln((xtr(t), yr0), (xtr(t), yr0 + 9), stroke: st(caxis, 0.9pt))
    draw.content(P(xtr(t), yr0 + 25), text(size: 7.8pt, fill: ink, str(t)))
  }
  for (k, lab) in ("1.5", "1", "0.5").enumerate() {
    let yy = yvr(1.5 - 0.5 * k)
    ln((xr, yy), (xr - 9, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(xr - 14, yy + 1), anchor: "east", text(size: 7.8pt, fill: ink, lab))
  }
  txt(1070, 26, [阶跃响应： $G_("ur")$, 附加零点], size: 8.8pt)
  txt(1070, 470, [时间（s）], size: 8.4pt)
  // 红色（LHP）：由约 0.35 起平滑上升
  for j in range(6) {
    let u0 = j / 5
    let tau = 0.42 + 0.25 * u0
    let pts = ()
    for m in range(0, 81) {
      let t = m * 10 / 80
      let v = 1 - 0.65 * calc.exp(-calc.pow(t / tau, 1.4))
      v = v + 0.02 * calc.sin(6 * t) * calc.exp(-t / 2)
      pts.push((xtr(t), yvr(v)))
    }
    pl(pts, stroke: st(reds.at(6 - j), 1.6pt))
  }
  // 蓝色（RHP）：初始尖峰与长衰减振荡
  for j in range(6) {
    let u0 = j / 5
    let amp = 0.78 - 0.32 * u0
    let om = 4.3 + 0.9 * u0
    let sig = 0.42 - 0.2 * u0
    let pts = ()
    for m in range(0, 141) {
      let t = m * 10 / 140
      let v = 1 + 0.5 * calc.exp(-8 * t) + amp * calc.exp(-sig * t) * calc.cos(om * t + 0.55)
      pts.push((xtr(t), yvr(v)))
    }
    pl(pts, stroke: st(blues.at(5 - j), 1.6pt))
  }
  // 黑色：迅速回到 1 后轻微振荡
  let bpts3 = ()
  for m in range(0, 141) {
    let t = m * 10 / 140
    let v = 1 + 0.5 * calc.exp(-7 * t) - 0.2 * calc.exp(-calc.pow((t - 0.5) / 0.16, 2))
    bpts3.push((xtr(t), yvr(v)))
  }
  pl(bpts3, stroke: st(cblk, 2.2pt))
  draw.content(P(880, 108), anchor: "west", text(size: 8.0pt, fill: cgray)[$|T_Z| ↑, T_Z < 0$])
  draw.catmull(P(840, 190), P(860, 145), P(875, 118), P(880, 112), stroke: st(cgray, 0.9pt), mark: (end: "stealth", scale: 0.4, fill: cgray))
})
