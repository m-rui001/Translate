// ============================================================
// 图 13.3（b）模型参数的后验分布图：τ
// 原图：ch13_ch13-0085_1_posterior2_sep.png（3500×2000）
// 深灰色填充的后验密度曲线与底部黑点。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1568
#let H = 896
#let k = kit(W, H, wcm: 14.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 14.0cm, height: 14.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let px(x) = 170 + x * 1500
#let py(y) = 730 - y * 160
#let g(x, m, s) = calc.exp(-((x - m) * (x - m)) / (2 * s * s)) / (s * 2.5066)
#let dens(x) = (
  3.55 * g(x, 0.295, 0.085) + 0.85 * g(x, 0.40, 0.085) +
  0.16 * g(x, 0.65, 0.075) + 0.10 * g(x, 0.08, 0.05)
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  for x in (0.0, 0.1, 0.25, 0.35, 0.5, 0.6, 0.75, 0.85) {
    ln((px(x), 30), (px(x), 730), stroke: st(rgb("#e6e6e6"), 1.0pt))
  }
  for y in (0, 0.5, 1, 1.5, 2, 2.5, 3, 3.5, 4) {
    ln((80, py(y)), (1545, py(y)), stroke: st(rgb("#e6e6e6"), 1.0pt))
  }

  let pts = range(0, 240).map(i => {
    let x = 0.0 + i * 0.9 / 239
    (px(x), py(dens(x)))
  })
  let poly = ((px(0.0), py(0)),) + pts + ((px(0.9), py(0)),)
  draw.line(..poly.map(q => P(q.at(0), q.at(1))), fill: rgb("#6b6b6b"), stroke: none, close: true)
  draw.line(..pts.map(q => P(q.at(0), q.at(1))), stroke: st(rgb("#111111"), 1.4pt))

  draw.circle(P(px(0.295), py(0.05)), radius: 8 * k.u, fill: ink, stroke: none)

  for (x, lab) in ((0.00, "0.00"), (0.25, "0.25"), (0.50, "0.50"), (0.75, "0.75")) {
    txt(px(x), 790, lab, size: 17pt)
  }
  for (y, lab) in ((0, "0"), (1, "1"), (2, "2"), (3, "3"), (4, "4")) {
    txt(62, py(y), lab, size: 17pt, anchor: "east")
  }
  txt(820, 850, [$tau$], size: 19pt)
})
