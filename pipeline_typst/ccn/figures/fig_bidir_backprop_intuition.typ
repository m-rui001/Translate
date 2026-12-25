// 双向反向传播直觉：Expectation 柱网络与 Outcome 柱网络比较，学习量 Δw = Outcome − Expectation
#set page(width: 13cm, height: 7.54cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, lgray, st
#let W = 619
#let H = 359
#let K = kit(W, H, wcm: 13.0)
#let (P, txt, arr, circle, ln) = (K.P, K.txt, K.arr, K.circle, K.ln)
#let col(x, label, colors, ytop) = {
  txt(x, 18, label, size: 10pt)
  for r in range(4) {
    let y = ytop + r * 44
    circle(x - 16, y, 12, fill: colors.at(r), stroke: st(rgb("#555555"), 0.6pt))
    circle(x + 16, y, 12, fill: colors.at(r), stroke: st(rgb("#555555"), 0.6pt))
  }
}
#context canvas({
  draw.rect(P(0,0), P(W,H), fill: white, stroke: none)
  let cols = (rgb("#e05555"), rgb("#ef8a7a"), rgb("#e070d0"), rgb("#a060e0"))
  // 左：Expectation（红/粉/紫网络）
  txt(140, 22, [期望], size: 11pt)
  for r in range(4) {
    let y = 50 + r * 44
    circle(100, y, 12, fill: cols.at(r), stroke: st(rgb("#555555"), 0.6pt))
    circle(170, y, 12, fill: cols.at(r), stroke: st(rgb("#555555"), 0.6pt))
  }
  // 层间连线（细线）
  for r in range(3) {
    for s in range(4) {
      for t in range(4) {
        ln((100 + (s - 0) * 0, 50 + r * 44), (170 + 0, 50 + (r + 1) * 44), stroke: st(lgray, 0.25pt))
      }
    }
  }
  txt(58, 230, [期望], size: 9pt, angle: -90deg)
  txt(195, 210, [−], size: 8pt)
  // 中：时间箭头
  txt(245, 210, [→], size: 14pt)
  // 右：Outcome（绿/蓝网络）
  txt(445, 22, [结果], size: 11pt)
  let cols2 = (rgb("#4fb84f"), rgb("#5cc0c8"), rgb("#4a9fe0"), rgb("#3f6fd8"))
  for r in range(4) {
    let y = 50 + r * 44
    circle(405, y, 12, fill: cols2.at(r), stroke: st(rgb("#555555"), 0.6pt))
    circle(475, y, 12, fill: cols2.at(r), stroke: st(rgb("#555555"), 0.6pt))
  }
  txt(365, 230, [结果], size: 9pt, angle: -90deg)
  // 学习量标注
  txt(535, 54, [大 Δw], size: 9pt)
  txt(535, 110, [小 Δw], size: 9pt)
  txt(535, 180, [小 Δw], size: 9pt)
  txt(500, 275, [学习 Δw =], size: 10pt, anchor: "start")
  txt(500, 295, [结果 − 期望], size: 10pt, anchor: "start")
  // 时间轴
  arr((60, 330), (420, 330), scale: 0.6)
  txt(240, 348, [时间], size: 9pt)
})
