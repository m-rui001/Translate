// =====================================================================
// 图 5.13 —— 对象阻尼 D 对 G_yr 与 G_ur 阶跃响应的影响
// 原图：figures/fig5.13.png（1394×503）
// 左：G_yr（D ↑ 超调增大、变慢，蓝 → 深红）；右：G_ur（D ↑ 初始下冲后峰值增大）。
// 控制器参数固定（按标称 D=1 设计）。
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
#let blues = (rgb("#1b3f80"), rgb("#255fa4"), rgb("#3a84ba"), rgb("#5ea3cc"))

// 9 条曲线颜色：蓝(2) → 黑 → 橙红 → 深红
#let pal = (blues.at(0), blues.at(2), cblk, rgb("#e8a087"), reds.at(4), reds.at(3), reds.at(2), reds.at(1), reds.at(0))

#context canvas({
  draw.rect(P(0, 0), P(W, 503), fill: white, stroke: none)

  // ===== 左：G_yr =====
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
  txt(370, 22, [阶跃响应： $G_("yr")$，变化参数 $D$], size: 8.6pt)
  txt(370, 448, [时间（s）], size: 8.4pt)
  for j in range(9) {
    let u0 = j / 8
    let om = 1.55 - 1.1 * u0
    let sig = 3.4 - 3.15 * u0
    let pts = ()
    for m in range(0, 101) {
      let t = m * 16 / 100
      let v = 1 - calc.exp(-sig * t) * (calc.cos(om * t) + (sig / om) * calc.sin(om * t))
      pts.push((xt(t), yv(v)))
    }
    pl(pts, stroke: st(pal.at(j), 1.7pt))
  }
  draw.content(P(275, 322), text(size: 8.2pt, fill: cgray)[$D ↑$])
  draw.catmull(P(198, 258), P(228, 300), P(250, 318), P(258, 322), stroke: st(cgray, 0.9pt), mark: (end: "stealth", scale: 0.38, fill: cgray))

  // ===== 右：G_ur =====
  let x = 810
  let yp = 52.0
  let xt(t) = x + 35.0 * t
  let yv(v) = y0 - yp * v
  ln((x, 112), (x, y0), stroke: st(caxis, 0.9pt))
  ln((x, y0), (x + 16 * 35.0, y0), stroke: st(caxis, 0.9pt))
  for t in (0, 5, 10, 15) {
    ln((xt(t), y0), (xt(t), y0 + 9), stroke: st(caxis, 0.9pt))
    draw.content(P(xt(t), y0 + 25), text(size: 7.8pt, fill: ink, str(t)))
  }
  for (k, lab) in ("2", "1").enumerate() {
    let yy = yv(2 - k)
    ln((x, yy), (x - 9, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(x - 14, yy + 1), anchor: "east", text(size: 7.8pt, fill: ink, lab))
  }
  txt(1100, 22, [阶跃响应： $G_("ur")$，变化参数 $D$], size: 8.6pt)
  txt(1100, 448, [时间（s）], size: 8.4pt)
  for j in range(9) {
    let u0 = j / 8
    if u0 < 0.2 {
      // 蓝色：由 1.5 下冲后单调回升
      let tu = 1.05
      let U = 0.65
      let pts = ()
      for m in range(0, 101) {
        let t = m * 16 / 100
        let v = 1 + 0.5 * calc.exp(-5 * t) - U * calc.pow(t / tu, 1.3) * calc.exp(1.3 * (1 - t / tu))
        pts.push((xt(t), yv(v)))
      }
      pl(pts, stroke: st(pal.at(j), 1.7pt))
    } else {
      // 黑/红：初始 1.5 快速回落后出现不同高度的过冲峰与欠冲
      let O = (if u0 < 0.3 { 0.02 } else { 1.75 * calc.pow((u0 - 0.25) / 0.75, 1.1) })
      let tp = 2.6 + 0.3 * u0
      let U = if u0 < 0.3 { 0.21 } else { 0.28 * calc.pow((u0 - 0.25) / 0.75, 1.2) }
      let tu = if u0 < 0.3 { 0.55 } else { 10.8 }
      let pts = ()
      for m in range(0, 101) {
        let t = m * 16 / 100
        let bump = 1.0
        let term = O * calc.pow(t / tp, 2.2) * calc.exp(2.2 * (1 - t / tp)) - U * (if u0 < 0.3 { calc.pow(t / tu, 1.5) * calc.exp(1.5 * (1 - t / tu)) } else { calc.pow(t / tu, 3.0) * calc.exp(3.0 * (1 - t / tu)) })
        let v = 1 + 0.5 * calc.exp(-6 * t) - 0.5 * calc.pow(t / 0.55, 1.4) * calc.exp(1.4 * (1 - t / 0.55)) * (if u0 < 0.3 { 1.0 } else { 0.1 }) + term
        pts.push((xt(t), yv(v)))
      }
      pl(pts, stroke: st(pal.at(j), 1.7pt))
    }
  }
  draw.content(P(1160, 150), text(size: 8.2pt, fill: cgray)[$D ↑$])
  draw.catmull(P(1080, 240), P(1100, 190), P(1140, 162), P(1150, 156), stroke: st(cgray, 0.9pt), mark: (end: "stealth", scale: 0.38, fill: cgray))
})
