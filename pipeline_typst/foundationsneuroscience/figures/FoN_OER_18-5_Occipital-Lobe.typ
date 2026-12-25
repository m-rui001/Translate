// ============================================================
//  图：枕叶（FoN_OER_18-5_Occipital-Lobe，1281x713）
//  大脑外侧面：橙色为枕叶（Occipital lobe），位于大脑后部。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 713 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 713), fill: white, stroke: none)

  brain-lat(u, hl: "occipital")
  T(P(1100, 360), [枕叶], size: 10.5pt, anchor: "start")
  T(P(1100, 392), [叶], size: 10.5pt, anchor: "start")
  ARR(P(1095, 378), P(1010, 350), stroke: 1pt + black, scale: 0.5)
})
