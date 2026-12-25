// =====================================================================
// 图 contact_spring —— 法向弹簧接触力 f_n 与间隙 φ(q) 的分段线性关系
// 原图：figures/contact_spring.jpg（565×353）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 565
#let H = 353
#let k = kit(W, H, wcm: 10.0)
#let (P, ln, arr, pl, txt) = (k.P, k.ln, k.arr, k.pl, k.txt)

#set page(width: 10.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 13pt, lang: "zh", region: "cn")
#let blue = rgb("#2e86c1")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴
  arr((90, 250), (500, 250), t: 1.8pt, scale: 0.6)
  arr((270, 320), (270, 80), t: 1.8pt, scale: 0.6)
  txt(282, 70, [$f_n$], size: 14pt)
  txt(470, 300, [$phi(q)$], size: 14pt)
  // 分段力曲线：φ<0 时 f_n = -kφ(q)，φ≥0 时 f_n = 0
  pl(((125, 110), (270, 250), (470, 250)), stroke: st(blue, 2.6pt))
  // 斜线标注与竖线
  ln((255, 150), (295, 150), stroke: st(blue, 1.8pt))
  ln((255, 150), (255, 210), stroke: st(blue, 1.8pt))
  txt(105, 190, [$-k phi(q)$], size: 14pt)
})
