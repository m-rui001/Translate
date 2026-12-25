// 图 2.117 —— 人类基因 dN/dS 比值分布（直方图，垂直黑线示均值 0.17）
// 原图 741×481
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 741
#let H = 481
#let wcm = 11.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.2pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let grn = rgb("#22c02a")
  txt(370, 24, "dN/dS Human", size: 10pt, weight: "bold")
  let ox = 140
  let oy = 350
  let pw = 560
  let ph = 320
  // 轴（只在左、下）
  ln((ox, 35), (ox, oy), stroke: st(o, 1.4pt))
  ln((ox, oy), (ox + pw, oy), stroke: st(o, 1.4pt))
  for (i, lab) in ("0.0", "0.2", "0.4", "0.6", "0.8", "1.0").enumerate() {
    let x = ox + i / 5 * pw
    ln((x, oy), (x, oy - 6), stroke: st(o, 1.4pt))
    txt(x, oy + 26, lab, size: 9.4pt)
  }
  for (i, lab) in ("0", "50", "150", "250").enumerate() {
    let y = oy - (if i == 0 { 0 } else { (i * 1) * 0.5 + 0.25 }) * 0
    let yy = if i == 0 { oy } else { oy - (50 + (i - 1) * 100) / 320 * ph }
    ln((ox, yy), (ox - 6, yy), stroke: st(o, 1.4pt))
    txt(ox - 10, yy, lab, size: 9.4pt, anchor: "east", angle: 90deg)
  }
  txt(50, oy - ph / 2, "Number of genes", size: 9.4pt, angle: 90deg)
  txt(ox + pw / 2, oy + 58, "dN/dS ratio", size: 9.4pt)
  // 柱高（按原图读数，bins 宽 0.02）
  let heights = (310, 112, 96, 78, 68, 62, 50, 48, 42, 38, 34, 30, 28, 26, 22, 20, 16, 14, 13, 10, 9, 8, 6, 6, 5, 4, 12, 3, 4, 2, 3, 2, 2, 1, 1, 2, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1)
  let bw = 0.02 / 1.0 * pw
  for (i, hh) in heights.enumerate() {
    let x = ox + i * bw + (if i == 0 { 2 } else { 0 })
    rect(x + 1, oy - hh / 320 * ph, x + bw - 1, oy, fill: grn, stroke: st(o, 0.8pt))
  }
  // 均值线 0.17
  let mx = ox + 0.168 * pw
  ln((mx, oy - ph - 10), (mx, oy), stroke: st(o, 1.6pt))
})
