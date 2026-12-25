// ============================================================
// 图 9.3（c）漏斗图（Asymmetry）
// 原图：ch09_ch09-0086_2_eggers-3_sep.png（1152×960）
// 不对称分布的研究点云（小样本研究偏向大效应量一侧）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1152
#let H = 960
#let k = kit(W, H, wcm: 11.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let dot = k.dot

#set page(width: 11.0cm, height: 11.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let rnd(i, s) = calc.abs(calc.fract(calc.sin(i * 12.9898 + s * 78.233) * 43758.5453))
#let gauss4(i, s) = rnd(i, s) + rnd(i + 17, s + 3) + rnd(i + 41, s + 7) + rnd(i + 73, s + 11) - 2

#let px(x) = 320 + x * 345
#let py(se) = 175 + se * 930

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  txt(575, 80, [Funnel Plot (Asymmetry)], size: 17pt, weight: "bold")

  // ---- 漏斗虚线 ----
  draw.line(P(522, 180), P(182, 745), stroke: st(ink, 1.0pt), dash: (4pt, 4pt))
  draw.line(P(522, 180), P(862, 745), stroke: st(ink, 1.0pt), dash: (4pt, 4pt))
  draw.line(P(522, 180), P(522, 745), stroke: st(ink, 1.0pt), dash: (2pt, 4pt))
  draw.line(P(547, 180), P(547, 745), stroke: st(ink, 1.0pt), dash: (1.2pt, 3pt))

  // ---- 不对称点云 ----
  for i in range(0, 62) {
    let se = 0.13 + 0.34 * calc.pow(rnd(i + 1, 1), 0.75)
    let x = 0.58 - 0.50 * se + (0.10 + 0.55 * se) * gauss4(i + 1, 2)
    if x > 0.10 and x < 1.05 and se < 0.47 {
      dot(px(x), py(se), 5.6, fill: rgb("#b0b0b0"), stroke: st(rgb("#222222"), 0.9pt))
    }
  }
  // 右侧高精度/大效应离群点
  for (x, se) in ((1.30, 0.34), (1.45, 0.31), (1.60, 0.42), (1.80, 0.42), (1.84, 0.33), (1.90, 0.41), (1.96, 0.43), (2.02, 0.49), (1.36, 0.44), (1.42, 0.43), (1.62, 0.44)) {
    dot(px(x), py(se), 5.6, fill: rgb("#b0b0b0"), stroke: st(rgb("#222222"), 0.9pt))
  }

  // ---- 边框与刻度 ----
  draw.rect(P(158, 156), P(1072, 768), fill: none, stroke: st(ink, 1.0pt))
  for (x, lab) in ((320, "0.0"), (490, "0.5"), (660, "1.0"), (835, "1.5"), (1010, "2.0")) {
    ln((x, 768), (x, 785), stroke: st(ink, 1.0pt))
    txt(x, 828, lab, size: 13pt)
  }
  for (i, lab) in ((0, "0.0"), (1, "0.1"), (2, "0.2"), (3, "0.3"), (4, "0.4"), (5, "0.5")) {
    let y = 175 + i * 93
    ln((140, y), (158, y), stroke: st(ink, 1.0pt))
    txt(114, y, lab, size: 12pt, angle: -90deg)
  }
  txt(30, 470, [Standard Error], size: 14pt, angle: -90deg)
  txt(600, 905, [Effect Size], size: 14pt)
})
