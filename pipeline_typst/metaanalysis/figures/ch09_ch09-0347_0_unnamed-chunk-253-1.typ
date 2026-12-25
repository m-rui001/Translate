// ============================================================
// 图 9.9 模拟分布直方图（t 值的双峰分布）
// 原图：ch09_ch09-0347_0_unnamed-chunk-253-1.png（1152×768）
// 两个重叠的正态分布（中心 0 与 2）：深灰在前、浅灰在后。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1152
#let H = 768
#let k = kit(W, H, wcm: 11.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 11.0cm, height: 11.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let px(x) = 485 + x * 72.5
#let py(c) = 552 - c * 0.0107
#let gauss(x, mu, sd) = calc.exp(-((x - mu) * (x - mu)) / (2 * sd * sd))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 坐标轴 ----
  ln((150, 170), (150, 552), stroke: st(ink, 1.2pt))
  ln((150, 552), (1070, 552), stroke: st(ink, 1.2pt))
  ln((192, 569), (1068, 569), stroke: st(ink, 1.2pt))
  for (x, lab) in ((-4, "-4"), (-2, "-2"), (0, "0"), (2, "2"), (4, "4"), (6, "6"), (8, "8")) {
    ln((px(x), 569), (px(x), 583), stroke: st(ink, 1.1pt))
    txt(px(x), 620, lab, size: 14pt)
  }
  for (c, lab) in ((0, "0"), (10000, "10000"), (20000, "20000"), (30000, "30000")) {
    ln((138, py(c)), (150, py(c)), stroke: st(ink, 1.1pt))
    txt(120, py(c), lab, size: 12pt, angle: -90deg)
  }
  txt(28, 370, [Frequency], size: 14pt, angle: -90deg)
  txt(600, 715, [t-value], size: 14pt)

  // ---- 浅灰分布（中心 2） ----
  let bw = 0.15
  for i in range(0, 68) {
    let xc = -3.8 + (i + 0.5) * bw
    let c = 34000 * gauss(xc, 2.0, 1.05) + 3000 * gauss(xc, 0.0, 0.85)
    if c > 60 {
      draw.rect(P(px(xc - bw / 2) + 0.8, py(c)), P(px(xc + bw / 2) - 0.8, 552),
        fill: rgb("#c8c8c8"), stroke: st(ink, 0.7pt))
    }
  }
  // ---- 深灰分布（中心 0） ----
  for i in range(0, 60) {
    let xc = -3.8 + (i + 0.5) * bw
    let c2 = 36000 * gauss(xc, 0.0, 0.85)
    if c2 > 60 and xc < 1.15 {
      draw.rect(P(px(xc - bw / 2) + 0.8, py(c2)), P(px(xc + bw / 2) - 0.8, 552),
        fill: rgb("#7a7a7a"), stroke: st(ink, 0.7pt))
    }
  }
})
