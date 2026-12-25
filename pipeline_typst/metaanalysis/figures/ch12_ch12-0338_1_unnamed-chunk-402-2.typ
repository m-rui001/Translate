// ============================================================
// 图 12.18（b）Gelman–Rubin 收敛诊断图：d.ind.wlc (mcmc2)
// 原图：ch12_ch12-0338_1_unnamed-chunk-402-2.png（960×960）
// 长链在 1 万次迭代后迅速收敛至 1.00。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 960
#let H = 960
#let k = kit(W, H, wcm: 11.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 11.0cm, height: 11.0cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let rnd(i, s) = calc.abs(calc.fract(calc.sin(i * 12.9898 + s * 78.233) * 43758.5453))

// x：20000→363, 每 20000 迭代 140px；y：1.00→730，每 0.01 为 104px
#let px(it) = 363 + (it - 20000) / 20000 * 140
#let py(v) = 730 - (v - 1.00) * 10400

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  txt(528, 82, [Gelman-Rubin Plot of d.ind.wlc (mcmc2)], size: 15pt, weight: "bold")
  draw.rect(P(157, 157), P(877, 760), fill: none, stroke: st(ink, 1.1pt))

  // 早期下降段
  let med = ((6000, 1.0125), (8000, 1.0005))
  let q975 = ((6000, 1.053), (8000, 1.0008))
  // 1 万次以后的平缓段（约 1.000）
  for i in range(1, 18) {
    let it = 10000 + i * 5500
    med.push((it, 1.0001 + 0.0006 * calc.abs(rnd(i, 1) - 0.5)))
    q975.push((it, 1.0002 + 0.0018 * calc.abs(rnd(i + 30, 2) - 0.5) * (if it < 42000 { 1.8 } else { 0.6 })))
  }
  draw.line(..q975.map(q => P(px(q.at(0)), py(q.at(1)))), stroke: st(rgb("#d02020"), 1.6pt), dash: (6pt, 4pt))
  draw.line(..med.map(q => P(px(q.at(0)), py(q.at(1)))), stroke: st(ink, 1.6pt))
  ln((157, py(1.0)), (877, py(1.0)), stroke: st(rgb("#777777"), 0.9pt))

  // 图例
  ln((647, 215), (715, 215), stroke: st(ink, 1.4pt))
  txt(735, 215, [median], size: 15pt, anchor: "west")
  draw.line(P(647, 253), P(715, 253), stroke: st(rgb("#d02020"), 1.6pt), dash: (6pt, 4pt))
  txt(735, 253, [97.5%], size: 15pt, anchor: "west")

  for (it, lab) in ((20000, "20000"), (40000, "40000"), (60000, "60000"), (80000, "80000"), (100000, "100000")) {
    ln((px(it), 760), (px(it), 775), stroke: st(ink, 1.1pt))
    txt(px(it), 812, lab, size: 14pt)
  }
  for (v, lab) in ((1.00, "1.00"), (1.01, "1.01"), (1.02, "1.02"), (1.03, "1.03"), (1.04, "1.04"), (1.05, "1.05")) {
    ln((140, py(v)), (157, py(v)), stroke: st(ink, 1.1pt))
    txt(122, py(v), lab, size: 13pt, angle: -90deg)
  }
  txt(38, 430, [shrink factor], size: 15pt, angle: -90deg)
  txt(525, 905, [last iteration in chain], size: 15pt)
})
