// =====================================================================
// 图 5.12 —— 对象增益 K 对 G_yr 与 G_ur 阶跃响应的影响
// 原图：figures/fig5.12.png（1394×503）
// 左：G_yr（K ↑ 使跟踪更快，红 → 蓝）；右：G_ur（K ↑ 使稳态控制量更大，蓝 → 红）。
// 控制器参数固定（按标称 K=1 设计）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1394
#let kit = kit(1394, 503, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 503 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let caxis = rgb("#333333")
#let cblk = rgb("#111111")
#let cgray = rgb("#8a8a8a")
#let reds = (rgb("#670720"), rgb("#92102a"), rgb("#b82537"), rgb("#cf5348"), rgb("#e28368"))
#let blues = (rgb("#1b3f80"), rgb("#255fa4"), rgb("#3a84ba"), rgb("#5ea3cc"), rgb("#8ec2de"), rgb("#c4dfef"))

#context canvas({
  draw.rect(P(0, 0), P(W, 503), fill: white, stroke: none)

  // ================= 左：G_yr =================
  let x = 68
  let y0 = 405
  let xp = 35.4
  let yp = 330
  let xt(t) = x + xp * t
  let yv(v) = y0 - yp * v
  ln((x, 70), (x, y0), stroke: st(caxis, 0.9pt))
  ln((x, y0), (x + 16 * xp, y0), stroke: st(caxis, 0.9pt))
  for t in (0, 5, 10, 15) {
    ln((xt(t), y0), (xt(t), y0 + 9), stroke: st(caxis, 0.9pt))
    draw.content(P(xt(t), y0 + 25), text(size: 7.8pt, fill: ink, str(t)))
  }
  for (k, lab) in ("1", "0.5", "0").enumerate() {
    let yy = yv(1 - 0.5 * k)
    ln((x, yy), (x - 9, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(x - 14, yy + 1), anchor: "east", text(size: 7.8pt, fill: ink, lab))
  }
  txt(370, 22, [阶跃响应： $G_("yr")$，变化参数 $K$], size: 8.6pt)
  txt(370, 448, [时间（s）], size: 8.4pt)
  // 11 条曲线：红（快）→ 黑 → 蓝（慢）
  let colsL = (reds.at(4), reds.at(3), reds.at(2), reds.at(1), reds.at(0), cblk, blues.at(5), blues.at(4), blues.at(3), blues.at(2), blues.at(1), blues.at(0))
  let taus = (1.05, 1.22, 1.45, 1.78, 2.25, 2.9, 3.6, 4.3, 5.0, 5.7, 6.4, 7.0)
  for idx in range(colsL.len()) {
    let j = colsL.len() - 1 - idx
    let tau = taus.at(j)
    let pts = ()
    for m in range(0, 81) {
      let t = m * 16 / 80
      let v = 1 - calc.exp(-calc.pow(t / tau, 1.4))
      pts.push((xt(t), yv(v)))
    }
    pl(pts, stroke: st(colsL.at(j), 1.7pt))
  }
  draw.content(P(375, 268), text(size: 8.2pt, fill: cgray)[$K ↑$])
  arr((342, 300), (318, 248), col: cgray, t: 0.8pt, scale: 0.38)

  // ================= 右：G_ur =================
  let x = 800
  let yp = 52.0
  let xt(t) = x + 36.8 * t
  let yv(v) = y0 - yp * v
  ln((x, 110), (x, y0), stroke: st(caxis, 0.9pt))
  ln((x, y0), (x + 15 * 36.8, y0), stroke: st(caxis, 0.9pt))
  for t in (0, 5, 10, 15) {
    ln((xt(t), y0), (xt(t), y0 + 9), stroke: st(caxis, 0.9pt))
    draw.content(P(xt(t), y0 + 25), text(size: 7.8pt, fill: ink, str(t)))
  }
  for (k, lab) in ("4", "2", "0").enumerate() {
    let yy = yv(4 - 2 * k)
    ln((x, yy), (x - 9, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(x - 14, yy + 1), anchor: "east", text(size: 7.8pt, fill: ink, lab))
  }
  txt(1080, 22, [阶跃响应： $G_("ur")$，变化参数 $K$], size: 8.6pt)
  txt(1080, 448, [时间（s）], size: 8.4pt)
  // 12 条曲线：蓝（K 大，高稳态）→ 黑 → 红（K 小，低稳态且振荡）
  let plates = (5.25, 4.55, 3.85, 3.1, 2.45, 1.9, 1.3, 0.95, 0.78, 0.62, 0.48, 0.36, 0.26)
  let colsR = (blues.at(0), blues.at(0), blues.at(1), blues.at(2), blues.at(3), blues.at(4), cblk, rgb("#e8a087"), reds.at(4), reds.at(3), reds.at(2), reds.at(1), reds.at(0))
  let colFor = (blues.at(0), blues.at(1), blues.at(2), blues.at(3), blues.at(4), blues.at(5), cblk, rgb("#e8a087"), reds.at(4), reds.at(3), reds.at(2), reds.at(1), reds.at(0))
  for j in range(plates.len()) {
    let Pss = plates.at(j)
    let u0 = j / 12
    let sig = 1.6 - 1.25 * u0
    let om = 2.2 + 11 * u0
    let pts = ()
    for m in range(0, 101) {
      let t = m * 15 / 100
      let v = Pss + (1.22 - Pss) * calc.exp(-sig * t) * calc.cos(om * t)
      pts.push((xt(t), yv(v)))
    }
    pl(pts, stroke: st(colFor.at(j), 1.6pt))
  }
  draw.content(P(905, 105), text(size: 8.2pt, fill: cgray)[$K ↑$])
  arr((885, 165), (950, 215), col: cgray, t: 0.8pt, scale: 0.38)
})
