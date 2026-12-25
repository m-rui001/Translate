// ============================================================
// 图 13.4 后验分布的经验累积分布函数图（ECDF）
// 原图：ch13_ch13-0091_0_ecdf_sep.png（3000×2000）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1568
#let H = 1045
#let k = kit(W, H, wcm: 14.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 14.0cm, height: 14.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let px(x) = 220 + x * 1270
#let py(v) = 885 - v * 760
#let ecdf(x) = 1 / (1 + calc.exp(-23 * (x - 0.557)))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题 ----
  txt(790, 52, [ECDF: Posterior Distribution of the Pooled Effect Size], size: 22pt)

  // ---- 网格 ----
  for x in (0.0, 0.125, 0.25, 0.375, 0.5, 0.625, 0.75, 0.875, 1.0) {
    ln((px(x), 125), (px(x), 885), stroke: st(rgb("#e8e8e8"), 1.2pt))
  }
  for (v, _) in ((0.0, 0), (0.25, 1), (0.5, 2), (0.75, 3), (1.0, 4)) {
    ln((px(0.0), py(v)), (px(1.0), py(v)), stroke: st(rgb("#e8e8e8"), 1.2pt))
  }
  ln((855, 125), (855, 885), stroke: st(rgb("#b0b0b0"), 1.6pt))
  ln((945, 125), (945, 885), stroke: st(rgb("#b0b0b0"), 1.6pt))

  // ---- ECDF 曲线 ----
  let pts = range(0, 260).map(i => {
    let x = i / 259
    let v = calc.max(0.0, calc.min(1.0, ecdf(x) - 0.004))
    (px(x), py(v))
  })
  draw.line(..pts.map(q => P(q.at(0), q.at(1))), stroke: st(ink, 4.6pt))

  // ---- 坐标刻度 ----
  for (x, lab) in ((0.00, "0.00"), (0.25, "0.25"), (0.50, "0.50"), (0.75, "0.75"), (1.00, "1.00")) {
    txt(px(x), 935, lab, size: 17pt)
  }
  for (v, lab) in ((0.00, "0.00"), (0.25, "0.25"), (0.50, "0.50"), (0.75, "0.75"), (1.00, "1.00")) {
    txt(200, py(v), lab, size: 16pt, anchor: "east")
  }
  txt(870, 1002, [SMD], size: 19pt)
  txt(52, 510, [Cumulative Probability], size: 20pt, angle: -90deg)
})
