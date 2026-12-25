// =====================================================================
// 图 5.14 —— 对象时间常数 T 对 G_yr 与 G_ur 阶跃响应的影响
// 原图：figures/fig5.14.png（1394×503）
// 左：G_yr（T ↑ 超调增大、变慢，蓝 → 深红）；右：G_ur（T ↑ 出现大幅峰值与振荡）。
// 控制器参数固定（按标称 T=1 s 设计）。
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
  txt(370, 22, [阶跃响应： $G_("yr")$，变化参数 $T$], size: 8.6pt)
  txt(370, 448, [时间（s）], size: 8.4pt)
  for j in range(9) {
    let u0 = j / 8
    let om = 1.65 - 1.15 * u0
    let sig = 3.3 - 2.9 * u0
    let pts = ()
    for m in range(0, 101) {
      let t = m * 16 / 100
      let v = 1 - calc.exp(-sig * t) * (calc.cos(om * t) + (sig / om) * calc.sin(om * t))
      // 蓝色（T 小）在前段叠加一点高频小振荡
      if u0 < 0.15 { v = v + 0.035 * calc.exp(-1.2 * t) * calc.sin(15 * t) }
      pts.push((xt(t), yv(v)))
    }
    pl(pts, stroke: st(pal.at(j), 1.7pt))
  }
  draw.content(P(280, 322), text(size: 8.2pt, fill: cgray)[$T ↑$])
  draw.catmull(P(200, 255), P(235, 300), P(255, 318), P(262, 322), stroke: st(cgray, 0.9pt), mark: (end: "stealth", scale: 0.38, fill: cgray))

  // ===== 右：G_ur =====
  let x = 810
  let yp = 48.0
  let xt(t) = x + 35.0 * t
  let yv(v) = y0 - yp * v
  ln((x, 104), (x, y0), stroke: st(caxis, 0.9pt))
  ln((x, y0), (x + 16 * 35.0, y0), stroke: st(caxis, 0.9pt))
  for t in (0, 5, 10, 15) {
    ln((xt(t), y0), (xt(t), y0 + 9), stroke: st(caxis, 0.9pt))
    draw.content(P(xt(t), y0 + 25), text(size: 7.8pt, fill: ink, str(t)))
  }
  for (k, lab) in ("3", "2", "1", "0").enumerate() {
    let yy = yv(3 - k)
    ln((x, yy), (x - 9, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(x - 14, yy + 1), anchor: "east", text(size: 7.8pt, fill: ink, lab))
  }
  txt(1100, 22, [阶跃响应： $G_("ur")$，变化参数 $T$], size: 8.6pt)
  txt(1100, 448, [时间（s）], size: 8.4pt)
  for j in range(9) {
    let u0 = j / 8
    let pts = ()
    if u0 < 0.15 {
      // 蓝：高频衰减振荡
      for m in range(0, 161) {
        let t = m * 16 / 160
        let v = 1 + 0.42 * calc.exp(-1.6 * t) + 0.62 * calc.exp(-0.55 * t) * calc.sin(24 * t)
        pts.push((xt(t), yv(v)))
      }
    } else {
      // 黑/红：初始回落 + 主峰 + 欠冲 + 次峰
      let amp = if u0 < 0.3 { 0.0 } else { calc.pow((u0 - 0.25) / 0.75, 1.15) }
      let O = 1.9 * amp
      let U = 0.87 * amp
      let O2 = 0.34 * amp
      for m in range(0, 101) {
        let t = m * 16 / 100
        let v = 1 + 0.5 * calc.exp(-6 * t) - (if u0 < 0.3 { 0.2 * calc.pow(t / 0.7, 1.5) * calc.exp(1.5 * (1 - t / 0.7)) } else { 0 })
        v = v + O * calc.pow(t / 2.4, 2.4) * calc.exp(2.4 * (1 - t / 2.4))
        v = v - U * calc.pow(t / 6.8, 2.6) * calc.exp(2.6 * (1 - t / 6.8))
        v = v + O2 * calc.pow(t / 12.6, 2.6) * calc.exp(2.6 * (1 - t / 12.6))
        pts.push((xt(t), yv(v)))
      }
    }
    pl(pts, stroke: st(pal.at(j), 1.7pt))
  }
  draw.content(P(1120, 155), text(size: 8.2pt, fill: cgray)[$T ↑$])
  draw.catmull(P(1050, 255), P(1075, 200), P(1108, 168), P(1118, 162), stroke: st(cgray, 0.9pt), mark: (end: "stealth", scale: 0.38, fill: cgray))
})
