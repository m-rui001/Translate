// =====================================================================
// 图 stochastic_force_field_pang22 —— 随机力场/粒子轨迹示意
// 原图：figures/stochastic_force_field_pang22.png（1861×1012）
// 多个随机轨迹与力场箭头分布。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 1861
#let H = 1012
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, ln, arr, curve, txt) = (k.P, k.circle, k.ln, k.arr, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans",), size: 10pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#f7fbff"), stroke: none)
  // 背景力场小箭头网格
  for i in range(13) {
    for j in range(7) {
      let x = 80 + i * 140
      let y = 80 + j * 140
      let dx = 55 * calc.cos((i + j) * 30deg)
      let dy = 40 * calc.sin((i * 2 - j) * 25deg)
      arr((x, y), (x + dx, y + dy), col: rgb("#b9d3ea"), t: 1.4pt, scale: 0.4)
    }
  }
  // 随机轨迹
  let cols = (rgb("#1f77b4"), rgb("#d62728"), rgb("#2ca02c"), rgb("#9467bd"), rgb("#ff7f0e"))
  for (s, c) in cols.enumerate() {
    curve(((120, 850 - s * 40), (400, 700 + s * 20), (650, 520 - s * 25), (900, 480 + s * 30),
           (1150, 330 - s * 20), (1450, 260 + s * 15), (1720, 150 - s * 10)),
      stroke: st(c, 2.4pt))
  }
  txt(930, 900, [随机力场], size: 13pt)
})
