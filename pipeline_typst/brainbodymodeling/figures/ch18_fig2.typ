// =============================================================
// 图 ch18_fig2 —— 正负电荷之间的电场线
// 原图：ch18_fig2.jpg（914×696）
// 说明：几何按原图像素坐标量取；CeTZ 先铺白色满幅底板。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 914
#let H = 696
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  let mk = (end: "stealth", scale: 0.75, fill: ink)
  for (rx, ry) in ((290, 155), (290, 225), (290, 295)) {
    ellarc(k, 457, 345, rx, ry, 180, 0, stroke: st(ink, 1.2pt), mark: mk)
    ellarc(k, 457, 345, rx, ry, 180, 360, stroke: st(ink, 1.2pt), mark: mk)
  }
  // 中轴线与电荷
  arr((202, 345), (713, 345), scale: 1.0)
  circle(160, 345, 42, fill: white, stroke: st(ink, 1.3pt))
  circle(755, 345, 42, fill: white, stroke: st(ink, 1.3pt))
  txt(160, 345, "+", size: 26pt)
  txt(755, 345, "-", size: 26pt)
  txt(2, 315, "正", size: 18pt, anchor: "west"); txt(2, 355, "电荷", size: 18pt, anchor: "west")
  txt(780, 315, "负", size: 18pt, anchor: "west"); txt(780, 355, "电荷", size: 18pt, anchor: "west")
})
