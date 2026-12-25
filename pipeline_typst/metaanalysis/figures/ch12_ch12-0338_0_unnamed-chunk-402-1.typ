// ============================================================
// 图 12.18（a）Gelman–Rubin 收敛诊断图：d.ind.wlc (mcmc1)
// 原图：ch12_ch12-0338_0_unnamed-chunk-402-1.png（960×960）
// 黑色实线为 shrink factor 中位数，红色虚线为 97.5% 分位。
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

// x：600→237, 每 100 迭代 134px；y：1.01→678，每 0.01 为 85px
#let px(it) = 237 + (it - 600) * 1.34
#let py(v) = 678 - (v - 1.01) * 8500

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  txt(528, 82, [Gelman-Rubin Plot of d.ind.wlc (mcmc1)], size: 15pt, weight: "bold")
  draw.rect(P(157, 157), P(877, 760), fill: none, stroke: st(ink, 1.1pt))

  let med = ((560, 1.004), (665, 1.005), (760, 1.0045), (860, 1.0135), (960, 1.012), (1050, 1.013), (1100, 1.014))
  let q975 = ((560, 1.0425), (665, 1.042), (760, 1.038), (860, 1.060), (960, 1.056), (1050, 1.052), (1100, 1.051))
  draw.line(..q975.map(q => P(px(q.at(0)), py(q.at(1)))), stroke: st(rgb("#d02020"), 1.6pt), dash: (6pt, 4pt))
  draw.line(..med.map(q => P(px(q.at(0)), py(q.at(1)))), stroke: st(ink, 1.6pt))

  // 图例
  ln((647, 215), (715, 215), stroke: st(ink, 1.4pt))
  txt(735, 215, [median], size: 15pt, anchor: "west")
  draw.line(P(647, 253), P(715, 253), stroke: st(rgb("#d02020"), 1.6pt), dash: (6pt, 4pt))
  txt(735, 253, [97.5%], size: 15pt, anchor: "west")

  // 刻度
  for (it, lab) in ((600, "600"), (700, "700"), (800, "800"), (900, "900"), (1000, "1000")) {
    ln((px(it), 760), (px(it), 775), stroke: st(ink, 1.1pt))
    txt(px(it), 812, lab, size: 14pt)
  }
  for (v, lab) in ((1.01, "1.01"), (1.02, "1.02"), (1.03, "1.03"), (1.04, "1.04"), (1.05, "1.05"), (1.06, "1.06")) {
    ln((140, py(v)), (157, py(v)), stroke: st(ink, 1.1pt))
    txt(122, py(v), lab, size: 13pt, angle: -90deg)
  }
  txt(38, 430, [shrink factor], size: 15pt, angle: -90deg)
  txt(525, 905, [last iteration in chain], size: 15pt)
})
