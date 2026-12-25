// =====================================================================
// 图 5.7 —— 观测器带宽 k_ESO 对闭环传递函数阶跃响应的影响
// 原图：figures/fig5.7.png（1357×505）
// 左：G_yr 的阶跃响应（k_ESO ↑ 变快）；右：G_yd 的阶跃响应（峰值与衰减加快）。
// 曲线由蓝（小 k_ESO）经黑（标称 k_ESO=5）过渡到红（大 k_ESO）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1357
#let kit = kit(1357, 505, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 505 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let caxis = rgb("#333333")
#let cblk = rgb("#111111")
#let cgray = rgb("#8a8a8a")
#let reds = (rgb("#670720"), rgb("#a5162a"), rgb("#cb4a43"), rgb("#e58367"))
#let blues = (rgb("#1b3f80"), rgb("#1b3f80"), rgb("#255fa4"), rgb("#3a84ba"), rgb("#5ea3cc"), rgb("#8ec2de"), rgb("#bfdcee"))
#let bluesR = (rgb("#bfdcee"), rgb("#8ec2de"), rgb("#5ea3cc"), rgb("#3a84ba"), rgb("#255fa4"), rgb("#1b3f80"), rgb("#1b3f80"))

#context canvas({
  draw.rect(P(0, 0), P(W, 505), fill: white, stroke: none)

  // ================= 左面板：G_yr =================
  let xl = 68
  let yl0 = 405
  let wpx = 35.1 // 每单位时间像素
  let yl(v) = yl0 - 327 * v
  ln((xl, 72), (xl, yl0), stroke: st(caxis, 0.9pt))
  ln((xl, yl0), (630, yl0), stroke: st(caxis, 0.9pt))
  for t in (0, 5, 10, 15) {
    ln((xl + t * wpx, yl0), (xl + t * wpx, yl0 + 9), stroke: st(caxis, 0.9pt))
    draw.content(P(xl + t * wpx, yl0 + 25), text(size: 7.8pt, fill: ink, str(t)))
  }
  for (k, lab) in ("1", "0.5", "0").enumerate() {
    let yp = yl(1 - 0.5 * k)
    ln((xl, yp), (xl - 9, yp), stroke: st(caxis, 0.9pt))
    draw.content(P(xl - 14, yp + 1), anchor: "east", text(size: 7.8pt, fill: ink, lab))
  }
  txt(350, 30, [阶跃响应： $G_("yr")$，变化参数 $k_("ESO")$], size: 8.6pt)
  txt(350, 450, [时间（s）], size: 8.4pt)

  // 曲线族：τ 从小到大（红快 → 蓝慢）
  let tau-all = (1.5, 1.62, 1.76, 1.92, 2.25, 2.7, 3.3, 4.1, 5.2, 6.6, 8.2, 10.2)
  let cols-all = (reds.at(0), reds.at(1), reds.at(2), reds.at(3), cblk, blues.at(5), blues.at(4), blues.at(3), blues.at(2), blues.at(1), blues.at(0), blues.at(0))
  // 先画蓝（慢）再画红（快），保证红曲线在上
  for idx in range(tau-all.len()) {
    let j = tau-all.len() - 1 - idx
    let tau = tau-all.at(j)
    let pts = ()
    for m in range(0, 81) {
      let t = m * 16 / 80
      let y = 1 - calc.exp(-calc.pow(t / tau, 1.5))
      pts.push((xl + t * wpx, yl(y)))
    }
    let col = if j == 4 { cblk } else if j < 4 { reds.at(j) } else { bluesR.at(j - 5) }
    pl(pts, stroke: st(col, 1.9pt))
  }
  // 注释：k_ESO ↑ 与弯箭头
  draw.content(P(385, 255), text(size: 8.4pt, fill: cgray)[$k_("ESO") ↑$])
  draw.catmull(P(448, 240), P(470, 205), P(450, 180), P(412, 168), stroke: st(cgray, 0.9pt), mark: (end: "stealth", scale: 0.4, fill: cgray))

  // ================= 右面板：G_yd =================
  let xr = 757
  let yr(v) = 405 - 560 * v
  ln((xr, 60), (xr, 405), stroke: st(caxis, 0.9pt))
  ln((xr, 405), (1318, 405), stroke: st(caxis, 0.9pt))
  for t in (0, 5, 10, 15) {
    ln((xr + t * wpx, 405), (xr + t * wpx, 414), stroke: st(caxis, 0.9pt))
    draw.content(P(xr + t * wpx, 430), text(size: 7.8pt, fill: ink, str(t)))
  }
  for (k, lab) in ("0.6", "0.4", "0.2", "0").enumerate() {
    let yp = yr(0.6 - 0.2 * k)
    ln((xr, yp), (xr - 9, yp), stroke: st(caxis, 0.9pt))
    draw.content(P(xr - 14, yp + 1), anchor: "east", text(size: 7.8pt, fill: ink, lab))
  }
  txt(1037, 30, [阶跃响应： $G_("yd")$，变化参数 $k_("ESO")$], size: 8.6pt)
  txt(1037, 450, [时间（s）], size: 8.4pt)

  // 曲线族：峰值由大（蓝）到小（红）
  let amps = (0.47, 0.385, 0.305, 0.24, 0.19, 0.15, 0.13, 0.10, 0.075, 0.058, 0.045, 0.035, 0.028)
  let tds = (5.6, 4.8, 4.0, 3.3, 2.8, 2.4, 2.1, 1.8, 1.5, 1.3, 1.1, 0.95)
  let rcols = ()
  for idx in range(amps.len()) {
    let j = amps.len() - 1 - idx
    let amp = amps.at(j)
    let td = if j < 7 { tds.at(j) } else { 2.1 * calc.pow(0.82, j - 6) }
    let tr = 0.35 * td
    // 采样并找最大值归一化
    let raw = ()
    let mx = 0.0001
    for m in range(0, 121) {
      let t = m * 16 / 120
      let v = calc.exp(-t / td) - calc.exp(-t / tr)
      raw.push(v)
      if v > mx { mx = v }
    }
    let pts = ()
    for (m, v) in raw.enumerate() {
      let t = m * 16 / 120
      pts.push((xr + t * wpx, yr(amp * v / mx)))
    }
    let rc = if j == 6 { cblk } else if j < 6 { blues.at(j) } else { reds.at(calc.min(3, j - 7)) }
    pl(pts, stroke: st(rc, 1.9pt))
  }
  // 注释：k_ESO ↑ 与弯箭头
  draw.content(P(1200, 195), text(size: 8.4pt, fill: cgray)[$k_("ESO") ↑$])
  draw.catmull(P(1192, 222), P(1200, 245), P(1192, 268), P(1174, 282), stroke: st(cgray, 0.9pt), mark: (end: "stealth", scale: 0.4, fill: cgray))
})
