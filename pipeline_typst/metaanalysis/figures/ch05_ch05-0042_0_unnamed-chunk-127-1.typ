// ============================================================
// 图 5.1（a）无 heterogeneity 时效应量分布的模拟直方图
// 原图：ch05_ch05-0042_0_unnamed-chunk-127-1.png（1344×960）
// 灰色直方柱 + 深蓝色理论正态密度曲线（均值 0，标准差 1）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1344
#let H = 960
#let k = kit(W, H, wcm: 10.5)
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let vline = k.vline

#set page(width: 10.5cm, height: 10.5cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

// 坐标映射：x∈[-4.3,4.3] → [200,1220]；y∈[0,0.4] → [740,240]
#let px(x) = 200 + (x + 4.3) / 8.6 * 1020
#let py(y) = 740 - y / 0.4 * 500
#let dens(x, sd) = calc.exp(-x * x / (2 * sd * sd)) / (sd * 2.506628)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题 ----
  txt(700, 84, [No Heterogeneity], size: 15pt, weight: "bold")

  // ---- 直方柱（正态分布，60 个分箱） ----
  let nb = 62
  let x0 = -4.3
  let x1 = 4.3
  let bw = (x1 - x0) / nb
  for i in range(nb) {
    let xa = x0 + i * bw
    let xc = xa + bw / 2
    let h = dens(xc, 1.0) * (1 + 0.03 * calc.sin(i * 2.3))
    draw.rect(P(px(xa) + 0.8, py(h)), P(px(xa + bw) - 0.8, py(0)),
      fill: rgb("#c9c9c9"), stroke: st(rgb("#333333"), 0.5pt))
  }
  // ---- 理论密度曲线 ----
  let cpts = range(0, 200).map(i => {
    let x = -4.3 + i * 8.6 / 199
    (px(x), py(dens(x, 1.0)))
  })
  draw.line(..cpts.map(p => P(p.at(0), p.at(1))), stroke: st(rgb("#1f4e6b"), 1.4pt))

  // ---- 坐标轴 ----
  ln((158, 236), (158, 740), stroke: st(ink, 0.9pt))
  ln((158, 740), (1260, 740), stroke: st(ink, 0.9pt))
  ln((196, 766), (1220, 766), stroke: st(ink, 0.9pt))
  for x in (-4, -2, 0, 2, 4) {
    ln((px(x), 766), (px(x), 776), stroke: st(ink, 0.9pt))
    txt(px(x), 806, str(x), size: 12pt)
  }
  for (y, lab) in ((0.0, "0.0"), (0.1, "0.1"), (0.2, "0.2"), (0.3, "0.3"), (0.4, "0.4")) {
    ln((148, py(y)), (160, py(y)), stroke: st(ink, 0.9pt))
    txt(126, py(y), [ #lab ], size: 12pt, angle: -90deg)
  }
  txt(40, 480, [Density], size: 13pt, angle: -90deg)
  txt(700, 900, [$hat(theta)_k - hat(theta)$], size: 13pt)
})
