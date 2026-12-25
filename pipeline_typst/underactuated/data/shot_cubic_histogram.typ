// =====================================================================
// 图 shot_cubic_histogram —— 双稳态分布采样直方图截图（近似）
// 原图：data/shot_cubic_histogram.png（393×119）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 393
#let H = 119
#let k = kit(W, H, wcm: 8.0)
#let (P, rect, ln, txt) = (k.P, k.rect, k.ln, k.txt)

#set page(width: 8.0cm, height: H * k.u * 1cm, margin: 0pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  ln((10, 100), (383, 100), stroke: st(ink, 1pt))
  // 两个高峰的直方图条
  for i in range(24) {
    let x = 20 + i * 15
    let d1 = calc.abs(i - 6)
    let d2 = calc.abs(i - 17)
    let h = 70 * calc.exp(-0.35 * d1 * d1) + 75 * calc.exp(-0.35 * d2 * d2) + 3
    rect(x, 100 - h, x + 11, 100, fill: rgb("#8fb8e8"), stroke: st(rgb("#4f86bf"), 0.5pt))
  }
  // 底部滑动控件
  rect(0, 105, W, H, fill: rgb("#eef1f5"), stroke: none)
})
