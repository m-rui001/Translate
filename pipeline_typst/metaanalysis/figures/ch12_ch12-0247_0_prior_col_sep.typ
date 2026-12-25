// ============================================================
// 图 12.13 网络元分析参数的先验分布图（Prior / Posterior / Likelihood）
// 原图：ch12_ch12-0247_0_prior_col_sep.png（2416×808）
// 三条正态密度曲线及各自的 ±noise 宽度与均值虚线。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1568
#let H = 524
#let k = kit(W, H, wcm: 14.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 14.0cm, height: 14.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let ocol = rgb("#e07020")
#let gcol = rgb("#5a9a2a")
#let bcol = rgb("#24488a")

#let bell(mu, peak, base, sd) = range(0, 180).map(i => {
  let x = mu - 3.6 * sd + i * 7.2 * sd / 179
  (x, base - (base - peak) * calc.exp(-((x - mu) * (x - mu)) / (2 * sd * sd)))
})
#let draw-curve(mu, peak, base, sd, fillc, strokec) = {
  let pts = bell(mu, peak, base, sd)
  let poly = ((mu - 3.6 * sd, base),) + pts + ((mu + 3.6 * sd, base),)
  draw.line(..poly.map(p => P(p.at(0), p.at(1))), fill: fillc, stroke: none, close: true)
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(strokec, 2.0pt))
  draw.line(P(mu, peak), P(mu, base), stroke: st(strokec, 1.2pt), dash: (1pt, 3pt))
  draw.line(P(mu - 1.0 * sd, base - (base - peak) * 0.72), P(mu + 1.0 * sd, base - (base - peak) * 0.72),
    stroke: st(strokec, 1.6pt), dash: (4pt, 2pt),
    mark: (start: "stealth", end: "stealth", scale: 0.45, fill: strokec))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 三条曲线 ----
  draw-curve(505, 296, 464, 104, rgb("#f6cbb4"), ocol)
  draw-curve(1157, 155, 464, 108, rgb("#ccd6ea"), bcol)
  draw-curve(847, 183, 464, 100, rgb("#d6e8c8"), gcol)

  // ---- 基线（带端点圆点与箭头） ----
  ln((145, 464), (1425, 464), stroke: st(ink, 4.0pt))
  draw.circle(P(145, 464), radius: 10 * k.u, fill: ink, stroke: none)

  // ---- 标题 ----
  txt(500, 165, [先验], size: 12pt, fill: ocol, weight: "bold")
  txt(500, 215, [$P(theta)$], size: 15pt, fill: ocol)
  txt(855, 40, [后验], size: 12pt, fill: gcol, weight: "bold")
  txt(855, 92, [$P(theta | Y)$], size: 15pt, fill: gcol)
  txt(1170, 40, [似然], size: 12pt, fill: bcol, weight: "bold")
  txt(1170, 92, [$P(Y | theta)$], size: 15pt, fill: bcol)

  // ---- noise 标签 ----
  txt(425, 438, [噪声], size: 10pt, fill: ocol)
  txt(578, 438, [噪声], size: 10pt, fill: ocol)
  txt(790, 413, [噪声], size: 10pt, fill: gcol)
  txt(900, 413, [噪声], size: 10pt, fill: gcol)
  txt(1105, 400, [噪声], size: 10pt, fill: bcol)
  txt(1212, 400, [噪声], size: 10pt, fill: bcol)
})
