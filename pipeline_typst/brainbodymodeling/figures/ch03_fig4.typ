// =============================================================
// 图 ch03_fig4 —— 四种研究方案下肿瘤壳内超过 1 V/cm 的有效 ATV1 体积百分比
// 原图：ch03_fig4.jpg（910×738）
// 说明：示意图按原图像素量取，曲线/柱高按原图读数手工近似。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 910
#let H = 738
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  let m = mapf(95, 25, 885, 625, (0, 5), (0, 40))
  axes(k, 95, 25, 885, 625, (0, 5), (0, 40), xticks: (), yticks: (0,10,20,30,40), ylabel: "肿瘤外壳的有效 ATV1（%）", label-size: 15pt, tick-size: 14pt, ylab-pad: 90)
  let names = ("标准方案", "研究 1", "研究 2", "研究 3", "研究 4")
  let vals = (27.7, 31.5, 34.9, 39.2, 36.7)
  let colors = (rgb("#f0a500"), rgb("#f06a4f"), rgb("#f06a4f"), rgb("#d9251c"), rgb("#f06a4f"))
  for i in range(5) {
    let x0 = 120 + i * 153; let x1 = x0 + 120
    rect(x0, (m.y)(vals.at(i)), x1, (m.y)(0), fill: colors.at(i), stroke: st(ink, 0.9pt))
    txt((x0+x1)/2, (m.y)(vals.at(i)) - 18, ("27.7","31.5","34.9","39.2","36.7").at(i), size: 15pt, weight: "bold")
    txt((x0+x1)/2, 660, names.at(i), size: 15pt, angle: -45deg)
  }
})
