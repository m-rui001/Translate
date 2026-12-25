// 神经元脉冲 vs 速率编码近似：Spike 与 Rate 两条曲线
#set page(width: 14cm, height: 10.47cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(1164, 870, wcm: 14.0)
#let (P, txt, arr, pl, ln, circle, rect) = (K.P, K.txt, K.arr, K.pl, K.ln, K.circle, K.rect)
#let pl2 = pl
#context canvas({
  draw.rect(P(0,0), P(1164,870), fill: white, stroke: none)
  txt(500, 32, [Neuron Spike Vs. Rate-Code Plot], size: 9pt)
  let ox = 80.0; let oy = 690.0; let sx = 900.0; let sy = 520.0
  arr((ox, oy), (ox + 960, oy), scale: 0.5)
  arr((ox, oy), (ox, oy - 560), scale: 0.5)
  txt(40, 200, [峰电位], size: 10pt, angle: -90deg)
  txt(ox + 430, oy + 44, [gBarE], size: 10pt)
  // y 刻度 0..1.0, x 0..0.8
  for v in (0, 0.2, 0.4, 0.6, 0.8, 1.0) {
    let y = oy - v * sy
    ln((ox - 4, y), (ox, y), stroke: st(ink, 0.6pt)); txt(ox - 10, y, [#v], size: 7pt, anchor: "end")
  }
  for v in (0, 0.2, 0.4, 0.6, 0.8) {
    let x = ox + v * sx / 0.8
    ln((x, oy), (x, oy + 4), stroke: st(ink, 0.6pt)); txt(x, oy + 16, [#v], size: 7pt)
  }
  // 曲线数据（按图近似）：Spike 黑线、Rate 红线
  let spike = ((0.03, 0), (0.08, 0.14), (0.14, 0.34), (0.22, 0.55), (0.30, 0.70), (0.40, 0.80), (0.50, 0.87), (0.60, 0.90), (0.75, 0.92))
  let rate = ((0.03, 0), (0.10, 0.10), (0.18, 0.32), (0.27, 0.55), (0.36, 0.70), (0.46, 0.80), (0.56, 0.88), (0.68, 0.90), (0.78, 0.89))
  pl(spike.map(p => (ox + p.at(0) / 0.8 * sx, oy - p.at(1) * sy)), stroke: st(ink, 1.0pt))
  pl(rate.map(p => (ox + p.at(0) / 0.8 * sx, oy - p.at(1) * sy)), stroke: st(rgb("#e53935"), 1.0pt))
  for p in spike { circle(ox + p.at(0) / 0.8 * sx, oy - p.at(1) * sy, 3, fill: white, stroke: st(ink, 0.8pt)) }
  for p in rate { circle(ox + p.at(0) / 0.8 * sx, oy - p.at(1) * sy, 3, fill: white, stroke: st(rgb("#e53935"), 0.8pt)) }
  // 图例
  ln((860, 140), (900, 140), stroke: st(ink, 1.0pt)); txt(906, 140, [峰电位], size: 8pt, anchor: "start")
  ln((860, 160), (900, 160), stroke: st(rgb("#e53935"), 1.0pt)); txt(906, 160, [发放率], size: 8pt, anchor: "start")
})
