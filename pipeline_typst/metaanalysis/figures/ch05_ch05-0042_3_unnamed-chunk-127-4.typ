// ============================================================
// 图 5.1（c）无 heterogeneity 时 Q 统计量分布的模拟直方图
// 原图：ch05_ch05-0042_2_unnamed-chunk-127-3.png（1344×960）
// 灰色直方柱 + 深蓝色 χ²(36) 曲线对照更大 df 的直方图，峰值约 0.046。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1344
#let H = 960
#let k = kit(W, H, wcm: 10.5)
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 10.5cm, height: 10.5cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let px(x) = 200 + x * 6.4
#let py(y) = 740 - y * 9333
// χ² 密度形状（未归一化，按峰值缩放）
#let chi-shape(x, df) = if x <= 0 { 0 } else { calc.pow(x, df / 2 - 1) * calc.exp(-x / 2) }

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  txt(700, 84, [Heterogeneity], size: 15pt, weight: "bold")

  // 直方柱：存在异质性（df≈82）的 Q 分布
  let df = 82
  let peak = 0.0205 / chi-shape(80, df)
  let nb = 62
  let x0 = 34
  let bw = 1.85
  for i in range(nb) {
    let xc = x0 + (i + 0.5) * bw
    let h = chi-shape(xc, df) * peak * (1 + 0.03 * calc.sin(i * 2.7))
    draw.rect(P(px(xc - bw / 2) + 0.6, py(h)), P(px(xc + bw / 2) - 0.6, py(0)),
      fill: rgb("#c9c9c9"), stroke: st(rgb("#333333"), 0.5pt))
  }
  let cpts = range(0, 200).map(i => {
    let x = 0.5 + i * 99.5 / 199
    (px(x), py(chi-shape(x, 36) * (0.0465 / chi-shape(34, 36))))
  })
  draw.line(..cpts.map(p => P(p.at(0), p.at(1))), stroke: st(rgb("#1f4e6b"), 1.4pt))

  ln((158, 180), (158, 740), stroke: st(ink, 0.9pt))
  ln((158, 740), (1160, 740), stroke: st(ink, 0.9pt))
  ln((196, 766), (1160, 766), stroke: st(ink, 0.9pt))
  for x in (0, 50, 100, 150) {
    ln((px(x), 766), (px(x), 776), stroke: st(ink, 0.9pt))
    txt(px(x), 806, str(x), size: 12pt)
  }
  for i in range(0, 7) {
    let y = i * 0.01
    ln((148, py(y)), (160, py(y)), stroke: st(ink, 0.9pt))
    txt(126, py(y), [ #(i / 100.0) ], size: 12pt, angle: -90deg)
  }
  txt(40, 480, [Density], size: 13pt, angle: -90deg)
  txt(700, 900, [$Q$], size: 13pt)
})
