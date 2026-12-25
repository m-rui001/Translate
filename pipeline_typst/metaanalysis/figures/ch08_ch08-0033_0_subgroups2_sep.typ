// ============================================================
// 图 8.1 具有分类预测变量的元回归（子组分析）
// 原图：ch08_ch08-0033_0_subgroups2_sep.png（1060×506）
// 子组 A（D_g=0）与子组 B（D_g=1）的效应量分布，β 为两组均值之差。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1060
#let H = 506
#let k = kit(W, H, wcm: 11.0, font: "Times New Roman")
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let arr = k.arr

#set page(width: 11.0cm, height: 11.0cm * H / W, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let bell(mu, peak, base, sd) = range(0, 160).map(i => {
  let x = mu - 3.2 * sd + i * 6.4 * sd / 159
  (x, base - (base - peak) * calc.exp(-((x - mu) * (x - mu)) / (2 * sd * sd)))
})

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 两组正态分布填充 ----
  for (mu, peak, sd) in ((370, 160, 118), (640, 265, 122)) {
    let pts = bell(mu, peak, 438, sd)
    let poly = ((mu - 3.2 * sd, 438),) + pts + ((mu + 3.2 * sd, 438),)
    draw.line(..poly.map(p => P(p.at(0), p.at(1))), fill: rgb("#bcbcbc"), stroke: none, close: true)
  }

  // ---- 基线（带箭头） ----
  arr((28, 438), (985, 438), t: 2.2pt, scale: 0.7)
  txt(1020, 438, [$theta$], size: 15pt)

  // ---- 两条均值虚线 ----
  ln((365, 115), (365, 492), stroke: st(ink, 2.0pt, dash: (2pt, 3pt)))
  ln((652, 115), (652, 492), stroke: st(ink, 2.0pt, dash: (2pt, 3pt)))

  // ---- 标题与公式 ----
  txt(365, 40, [Subgroup A], size: 13pt, weight: "bold")
  txt(365, 88, [$D_g = 0$], size: 15pt)
  txt(640, 40, [Subgroup B], size: 13pt, weight: "bold")
  txt(640, 88, [$D_g = 1$], size: 15pt)

  // ---- 下方花括号与 β ----
  draw.line(P(372, 442), P(500, 442), P(508, 452), P(516, 466), P(524, 452), P(650, 442),
    stroke: st(ink, 1.8pt), curve: true, close: false)
  txt(365, 508, [$theta_A$], size: 13pt)
  txt(516, 505, [$beta$], size: 14pt)
})
