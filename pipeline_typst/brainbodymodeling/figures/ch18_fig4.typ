// =============================================================
// 图 ch18_fig4 —— 生物组织中的闭合电流环
// 原图：ch18_fig4.jpg（473×446）
// 说明：几何按原图像素坐标量取；CeTZ 先铺白色满幅底板。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 473
#let H = 446
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  // 不规则粗蓝环
  let pts = ()
  for i in range(72) {
    let t = i / 72 * 360deg
    let r1 = 170 + 18 * calc.sin(3 * t) - 10 * calc.cos(2 * t)
    let r2 = 140 + 15 * calc.cos(3 * t) + 8 * calc.sin(2 * t)
    pts.push((k.P)(236 + r1 * calc.cos(t), 220 + r2 * calc.sin(t)))
  }
  draw.line(..pts, close: true, stroke: st(rgb("#2f6db5"), 4pt))
  // 箭头（蓝色实心三角）
  pl(((300,76),(338,100),(292,112)), fill: rgb("#2f6db5"), stroke: none, close: true)
  pl(((40,250),(70,275),(28,284)), fill: rgb("#2f6db5"), stroke: none, close: true)
  pl(((385,410),(420,360),(440,402)), fill: rgb("#2f6db5"), stroke: none, close: true)
  txt(340, 50, "I", size: 20pt)
})
