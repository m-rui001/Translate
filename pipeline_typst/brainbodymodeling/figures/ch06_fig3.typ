// =============================================================
// 图 ch06_fig3 —— 双颞叶 (a) 与右单侧 (b) ECT 电极放置示意图
// 原图：ch06_fig3.jpg（800×522）
// 说明：示意结构按原图量取；曲线/示意形态为手工编码的矢量近似。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 800
#let H = 522
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  txt(290, 22, "(a)", size: 24pt, weight: "bold")
  txt(710, 22, "(b)", size: 24pt, weight: "bold")
  // 双颞：正面脸
  ell(k, 285, 250, 170, 220, fill: rgb("#f2d9c6"), stroke: st(ink, 1pt))
  pl(((120,150),(170,80),(285,55),(400,85),(450,155),(400,120),(285,95),(175,125)), fill: rgb("#6b4a37"), stroke: none, close: true)
  // 眉、眼、鼻、口
  for (ex, sign) in ((230, -1), (340, 1)) {
    draw.catmull((k.P)(ex - 28, 195), (k.P)(ex, 185), (k.P)(ex+28, 195), stroke: st(ink, 1.5pt))
    ell(k, ex, 215, 15, 8, fill: white, stroke: st(ink, 1pt)); circle(ex, 215, 3, fill: ink)
  }
  draw.catmull((k.P)(285,220), (k.P)(270,285), (k.P)(285,295), (k.P)(300,285), stroke: st(ink, 1.2pt))
  draw.catmull((k.P)(245,345), (k.P)(285,355), (k.P)(325,345), stroke: st(ink, 1.5pt))
  // 电极片
  rect(100, 185, 148, 275, fill: rgb("#222222"), stroke: st(ink, 1pt), radius: 5pt)
  rect(418, 185, 466, 275, fill: rgb("#222222"), stroke: st(ink, 1pt), radius: 5pt)
  // 右单侧：侧面头
  ell(k, 690, 250, 160, 210, fill: rgb("#f2d9c6"), stroke: st(ink, 1pt))
  pl(((600,120),(720,65),(830,110),(850,180),(820,150),(720,110),(620,145)), fill: rgb("#6b4a37"), stroke: none, close: true)
  ell(k, 660, 215, 14, 8, fill: white, stroke: st(ink, 1pt)); circle(660, 215, 3, fill: ink)
  draw.catmull((k.P)(655,220), (k.P)(630,285), (k.P)(650,295), (k.P)(675,285), stroke: st(ink, 1.2pt))
  draw.catmull((k.P)(650,345), (k.P)(690,355), (k.P)(720,345), stroke: st(ink, 1.5pt))
  rect(790, 190, 838, 280, fill: rgb("#222222"), stroke: st(ink, 1pt), radius: 5pt)
  rect(575, 190, 623, 280, fill: rgb("#222222"), stroke: st(ink, 1pt), radius: 5pt)
})
