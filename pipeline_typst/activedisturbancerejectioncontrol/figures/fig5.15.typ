// =====================================================================
// 图 5.15 —— 高增益观测器能否补救大对象不确定性
// 原图：figures/fig5.15.png（1383×504）
// 左：G_yr（对象 D = 5，k_ESO 从标称 5 增大到 50，红 → 深红）；黑线为标称 k_ESO=5。
// 右：G_yr（对象 T = 3 s，同样变化 k_ESO）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1383
#let kit = kit(1383, 504, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 504 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let caxis = rgb("#333333")
#let cblk = rgb("#111111")
#let cgray = rgb("#8a8a8a")
// 由浅橙到深红的 7 级（k_ESO 从大到小）
#let reds = (rgb("#670720"), rgb("#8a0d25"), rgb("#a51b2d"), rgb("#bd3438"), rgb("#d15646"), rgb("#e47f62"), rgb("#f0a98a"))

#let panel(x, title) = {
  let x0 = x
  let y0 = 405
  let xp = 35.4
  let yp = 330
  let xt(t) = x0 + xp * t
  let yv(v) = y0 - yp * v
  ln((x0, 68), (x0, y0), stroke: st(caxis, 0.9pt))
  ln((x0, y0), (x0 + 16 * xp, y0), stroke: st(caxis, 0.9pt))
  for t in (0, 5, 10, 15) {
    ln((xt(t), y0), (xt(t), y0 + 9), stroke: st(caxis, 0.9pt))
    draw.content(P(xt(t), y0 + 25), text(size: 7.8pt, fill: ink, str(t)))
  }
  for (k, lab) in ("1", "0.5", "0").enumerate() {
    let yy = yv(1 - 0.5 * k)
    ln((x0, yy), (x0 - 9, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(x0 - 14, yy + 1), anchor: "east", text(size: 7.8pt, fill: ink, lab))
  }
  txt(x0 + 290, 24, title, size: 6.9pt)
  txt(x0 + 290, 448, [时间（s）], size: 8.4pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, 504), fill: white, stroke: none)

  // ===== 左：D = 5 =====
  panel(68, [阶跃响应： $G_("yr")$, $D = 5$，变化参数 $k_("ESO")$])
  let x0 = 68
  let y0 = 405
  let xt(t) = x0 + 35.4 * t
  let yv(v) = y0 - 330 * v
  // 红色系：k_ESO 增大 → 上升更快、振荡更快
  for j in range(7) {
    let u0 = j / 6
    let om = 2.2 - 0.8 * u0
    let sig = 1.8 + 0.6 * u0
    let pts = ()
    for m in range(0, 101) {
      let t = m * 16 / 100
      let v = 1 - calc.exp(-sig * t) * (calc.cos(om * t) + (sig / om) * calc.sin(om * t))
      pts.push((xt(t), yv(v)))
    }
    pl(pts, stroke: st(reds.at(6 - j), 1.6pt))
  }
  // 黑色：标称 k_ESO = 5，大有超调
  let bpts = ()
  for m in range(0, 121) {
    let t = m * 16 / 120
    let om = calc.pi / 7.5
    let sig = 0.235
    let v = 1 - calc.exp(-sig * t) * (calc.cos(om * t) + (sig / om) * calc.sin(om * t))
    bpts.push((xt(t), yv(v)))
  }
  pl(bpts, stroke: st(cblk, 2.1pt))
  draw.content(P(310, 300), text(size: 8.2pt, fill: cgray)[$k_("ESO") ↑$])
  draw.catmull(P(330, 275), P(300, 250), P(260, 220), P(238, 200), stroke: st(cgray, 0.9pt), mark: (end: "stealth", scale: 0.38, fill: cgray))

  // ===== 右：T = 3 s =====
  panel(770, [阶跃响应： $G_("yr")$, $T = 3 "s"$，变化参数 $k_("ESO")$])
  let x0 = 770
  let xt(t) = x0 + 35.4 * t
  let yv(v) = y0 - 330 * v
  for j in range(7) {
    let u0 = j / 6
    let om = 0.85 + 0.75 * u0
    let sig = 0.72 + 1.05 * u0
    let pts = ()
    for m in range(0, 101) {
      let t = m * 16 / 100
      let v = 1 - calc.exp(-sig * t) * (calc.cos(om * t) + (sig / om) * calc.sin(om * t))
      pts.push((xt(t), yv(v)))
    }
    pl(pts, stroke: st(reds.at(6 - j), 1.6pt))
  }
  let bpts = ()
  for m in range(0, 121) {
    let t = m * 16 / 120
    let om = calc.pi / 6.2
    let sig = 0.2
    let v = 1 - calc.exp(-sig * t) * (calc.cos(om * t) + (sig / om) * calc.sin(om * t))
    bpts.push((xt(t), yv(v)))
  }
  pl(bpts, stroke: st(cblk, 2.1pt))
  draw.content(P(1040, 300), text(size: 8.2pt, fill: cgray)[$k_("ESO") ↑$])
  draw.catmull(P(1050, 278), P(1020, 248), P(985, 215), P(962, 195), stroke: st(cgray, 0.9pt), mark: (end: "stealth", scale: 0.38, fill: cgray))
})
