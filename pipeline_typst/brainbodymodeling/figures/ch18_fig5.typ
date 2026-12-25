// =============================================================
// 图 ch18_fig5 —— “电流”电场的闭合场线
// 原图：ch18_fig5.jpg（750×603）
// 说明：几何按原图像素坐标量取；CeTZ 先铺白色满幅底板。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 750
#let H = 603
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  let mkTop = (end: "stealth", scale: 0.9, fill: ink)
  let mkBot = (end: "stealth", scale: 0.9, fill: ink)
  for (rx, ry) in ((355, 285), (300, 245), (238, 195), (180, 142)) {
    ellarc(k, 375, 305, rx, ry, 358, 182, stroke: st(ink, 1.2pt), mark: mkTop)
    ellarc(k, 375, 305, rx, ry, 2, 178, stroke: st(ink, 1.2pt), mark: mkBot)
  }
})
