// 图 2.55 —— 人类与黑猩猩热点共享比例的模拟分布（0% 与 100% 共享直方图）
// 原图 555×382
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 555
#let H = 382
#let wcm = 10.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let bx = 60
  let by = 310
  ln((bx, by), (530, by), stroke: st(ink, 1pt))
  ln((bx, by), (bx, 40), stroke: st(ink, 1pt))
  for (i, lab) in ("0.0", "0.1", "0.2", "0.3").enumerate() {
    let y = by - i * 90
    ln((bx - 5, y), (bx, y), stroke: st(ink, 0.8pt))
    txt(bx - 9, y, lab, size: 9pt, anchor: "east")
  }
  txt(25, 180, "Frequency", size: 11pt, angle: 90deg)
  for (i, lab) in ("0.0", "0.2", "0.4", "0.6", "0.8", "1.0").enumerate() {
    let x = bx + i * 88
    ln((x, by), (x, by + 5), stroke: st(ink, 0.8pt))
    txt(x, by + 16, lab, size: 9pt)
  }
  txt(290, 355, "Fraction of shared hotspots", size: 11pt)
  let heights = (0.03, 0.075, 0.14, 0.195, 0.185, 0.177, 0.097, 0.066, 0.045, 0.012, 0.004, 0.002)
  for (i, hh) in heights.enumerate() {
    let x = bx + 20 + i * 13
    rect(x, by - hh * 285, x + 11, by, fill: rgb("#c8c8c8"), stroke: st(ink, 0.5pt))
  }
  let hd2 = ((0.62, 0.024), (0.64, 0.042), (0.66, 0.07), (0.68, 0.13), (0.70, 0.20), (0.72, 0.15), (0.74, 0.195), (0.76, 0.13), (0.78, 0.09), (0.80, 0.06), (0.88, 0.026))
  for (x0, hh) in hd2 {
    let x = bx + x0 / 1.0 * 440
    rect(x - 6, by - hh * 285, x + 5, by, fill: rgb("#2a2a2a"), stroke: st(ink, 0.5pt))
  }
  txt(100, 60, "Observed", size: 9pt)
  arr((105, 75), (95, 232), col: ink, t: 1pt, scale: 0.5)
  rect(360, 30, 374, 40, fill: rgb("#c8c8c8"), stroke: st(ink, 0.5pt)); txt(380, 36, "0% shared", size: 9pt, anchor: "west")
  rect(360, 52, 374, 62, fill: rgb("#2a2a2a"), stroke: st(ink, 0.5pt)); txt(380, 58, "100% shared", size: 9pt, anchor: "west")
})
