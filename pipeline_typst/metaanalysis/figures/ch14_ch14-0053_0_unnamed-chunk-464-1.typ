// ============================================================
// 图 14.1 元分析功效分析曲线（Power vs Effect size SMD）
// 原图：ch14_ch14-0053_0_unnamed-chunk-464-1.png（768×576）
// 蓝色粗曲线为功效函数，黑色虚线为 0.80 功效阈值，红点为指定效应量。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 768
#let H = 576
#let k = kit(W, H, wcm: 9.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 9.0cm, height: 9.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let px(x) = 132 + x * 588
#let py(v) = 470 - v * 440
#let power(x) = 1 / (1 + calc.exp(-16 * (x - 0.185)))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 网格 ----
  for x in (0.0, 0.25, 0.5, 0.75, 1.0) { ln((px(x), 10), (px(x), 470), stroke: st(rgb("#e6e6e6"), 0.9pt)) }
  for v in (0.0, 0.25, 0.5, 0.75, 1.0) { ln((132, py(v)), (720, py(v)), stroke: st(rgb("#e6e6e6"), 0.9pt)) }

  // ---- 0.80 阈值虚线 ----
  draw.line(P(130, py(0.80)), P(725, py(0.80)), stroke: st(ink, 1.6pt), dash: (7pt, 5pt))

  // ---- 功效曲线 ----
  let pts = range(0, 180).map(i => {
    let x = i * 1.0 / 179
    (px(x), py(calc.min(1.0, power(x))))
  })
  draw.line(..pts.map(q => P(q.at(0), q.at(1))), stroke: st(rgb("#1010f0"), 4.2pt))

  // ---- 红色圆点 ----
  draw.circle(P(px(0.205), py(0.61)), radius: 12 * k.u, fill: rgb("#f01010"), stroke: none)

  // ---- 坐标刻度 ----
  for (x, lab) in ((0.00, "0.00"), (0.25, "0.25"), (0.50, "0.50"), (0.75, "0.75"), (1.00, "1.00")) {
    txt(px(x), 510, lab, size: 13pt)
  }
  for (v, lab) in ((0.00, "0.00"), (0.25, "0.25"), (0.50, "0.50"), (0.75, "0.75"), (1.00, "1.00")) {
    txt(115, py(v), lab, size: 13pt, anchor: "east")
  }
  txt(26, 250, [Power], size: 16pt, angle: -90deg)
  txt(425, 552, [Effect size (SMD)], size: 16pt)
})
