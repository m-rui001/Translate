// =============================================================
// 图 ch06_fig2 —— 不同流线数的纤维束成像模型（1000/2000/4000/8000）
// 原图：ch06_fig2.jpg（910×1196）
// 说明：示意结构按原图量取；曲线/示意形态为手工编码的矢量近似。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 910
#let H = 1196
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  let counts = (60, 110, 170, 240)
  let labels = ("1,000 条流线", "2,000 条流线", "4,000 条流线", "8,000 条流线")
  for pi in range(4) {
    let ox = 20 + calc.rem(pi, 2) * 450; let oy = 20 + (if pi < 2 { 0 } else { 1 }) * 590
    // 脑白质轮廓
    let bx = ox + 180; let by = oy + 290
    ell(k, bx, by, 165, 250, fill: rgb("#f0f0f0"), stroke: st(rgb("#cccccc"), 0.7pt))
    // 流线束：上下走向的平滑曲线族
    let n = counts.at(pi)
    for i in range(n) {
      let ph = (i + 1) * 0.73 + pi * 1.17
      let x0 = bx + 120 * calc.sin(ph * 1.7)
      let pts = ()
      for j in range(22) {
        let t = j / 21.0
        let yy = by - 220 + t * 440
        let amp = 48 + 28 * calc.sin(ph * 0.61)
        let xx = bx + amp * calc.sin(6.0 * t + ph) + 30 * calc.cos(3.1 * t + ph * 0.3) + 45 * (0.5 - t)
        pts.push((k.P)(xx + 0.2 * (x0 - bx), yy))
      }
      let cc = if pi == 2 and calc.rem(i, 9) == 0 { rgb("#d62728") } else if pi == 0 { rgb("#3b5b9a") } else { rgb("#4f7fb5") }
      draw.line(..pts, stroke: st(cc, 0.45pt))
    }
    txt(ox + 170, oy + 10, labels.at(pi), size: 20pt)
  }
})
