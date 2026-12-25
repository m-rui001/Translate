// ============================================================
// 图 13.3（a）模型参数的后验分布图：SMD
// 原图：ch13_ch13-0085_0_posterior1_sep.png（3500×2000）
// 灰色填充的后验密度曲线与底部黑点（点估计）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gridc

#let W = 1568
#let H = 896
#let k = kit(W, H, wcm: 14.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 14.0cm, height: 14.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// x 0.25→300, 0.50→710, 0.75→1120, 1.0→1532；y 0→730, 每 1 约 162px
#let px(x) = 710 + (x - 0.50) * 1644
#let py(y) = 730 - y * 160
#let g(x, m, s) = calc.exp(-((x - m) * (x - m)) / (2 * s * s)) / (s * 2.5066)
#let dens(x) = (
  3.70 * g(x, 0.555, 0.085) + 0.55 * g(x, 0.675, 0.10) +
  0.18 * g(x, 0.31, 0.022) + 0.18 * g(x, 0.82, 0.075) + 0.08 * g(x, 0.20, 0.04)
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 网格 ----
  for x in (0.15, 0.25, 0.35, 0.50, 0.60, 0.75, 0.85, 1.0) {
    ln((px(x), 30), (px(x), 730), stroke: st(rgb("#e6e6e6"), 1.0pt))
  }
  for y in (0, 0.5, 1, 1.5, 2, 2.5, 3, 3.5, 4) {
    ln((80, py(y)), (1545, py(y)), stroke: st(rgb("#e6e6e6"), 1.0pt))
  }

  // ---- 密度曲线与填充 ----
  let pts = range(0, 240).map(i => {
    let x = 0.14 + i * 0.86 / 239
    (px(x), py(dens(x)))
  })
  let poly = ((px(0.14), py(0)),) + pts + ((px(1.0), py(0)),)
  draw.line(..poly.map(q => P(q.at(0), q.at(1))), fill: rgb("#c2c2c2"), stroke: none, close: true)
  draw.line(..pts.map(q => P(q.at(0), q.at(1))), stroke: st(rgb("#555555"), 1.4pt))

  // ---- 底部点估计 ----
  draw.circle(P(px(0.574), py(0.05)), radius: 8 * k.u, fill: ink, stroke: none)

  // ---- 坐标轴刻度 ----
  for (x, lab) in ((0.25, "0.25"), (0.50, "0.50"), (0.75, "0.75"), (1.00, "1.00")) {
    txt(px(x), 790, lab, size: 17pt)
  }
  for (y, lab) in ((0, "0"), (1, "1"), (2, "2"), (3, "3"), (4, "4")) {
    txt(62, py(y), lab, size: 17pt, anchor: "east")
  }
  txt(810, 850, [$italic("SMD")$], size: 19pt)
})
