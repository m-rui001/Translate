// =============================================================
// 图 ch03_fig2 —— 各传感器注入电流的绝对值（mA）
// 原图：ch03_fig2.jpg（1200×873）
// 说明：示意图按原图像素量取，曲线/柱高按原图读数手工近似。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 1200
#let H = 873
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 5.0pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  for (ai, cx0) in ((0, 150), (1, 500), (2, 850)) {
    txt(cx0 + 100, 55, "阵列 " + str(ai + 1), size: 11.2pt, weight: "bold")
    for r in range(3) {
      for c in range(3) {
        let px = cx0 + 40 + c * 80; let py = 145 + r * 120
        circle(px, py, 34, fill: if r == 1 and c == 1 { rgb("#e8e8e8") } else { rgb("#f7f7f7") }, stroke: st(ink, 1.2pt))
        let val = 65 + 6*ai + 2*r + 3*c
        txt(px, py, str(val), size: 7.4pt)
      }
    }
  }
  txt(170, 590, "注入电流越大，边缘效应越明显", size: 8.0pt, anchor: "west")
})
