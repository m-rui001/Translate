// =============================================================
// 图 ch08_fig1 —— 人体逼真模型设计的基本步骤
// 原图：ch08_fig1.jpg（1200×103）
// 说明：示意结构按原图量取；曲线/示意形态为手工编码的矢量近似。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 1200
#let H = 103
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 3.6pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  rect(8, 8, 273, 95, fill: rgb("#fbfbfb"), stroke: st(ink, 1.3pt), radius: 10pt)
  txt(140.5, 32, "由 MRI 和/或 CT", size: 6.8pt, weight: "bold")
  txt(140.5, 54, "分割组织并", size: 6.8pt, weight: "bold")
  txt(140.5, 76, "生成组织掩膜", size: 6.8pt, weight: "bold")
  pl(((277,35),(299,35),(299,26),(317,51.5),(299,77),(299,68),(277,68)), fill: rgb("#9cc3e6"), stroke: st(rgb("#2f5fb3"), 1.2pt), close: true)
  rect(306, 8, 571, 95, fill: rgb("#fbfbfb"), stroke: st(ink, 1.3pt), radius: 10pt)
  txt(438.5, 32, "生成并", size: 6.8pt, weight: "bold")
  txt(438.5, 54, "校正", size: 6.8pt, weight: "bold")
  txt(438.5, 76, "表面网格", size: 6.8pt, weight: "bold")
  pl(((575,35),(597,35),(597,26),(615,51.5),(597,77),(597,68),(575,68)), fill: rgb("#9cc3e6"), stroke: st(rgb("#2f5fb3"), 1.2pt), close: true)
  rect(604, 8, 869, 95, fill: rgb("#fbfbfb"), stroke: st(ink, 1.3pt), radius: 10pt)
  txt(736.5, 32, "非流形曲面", size: 6.8pt, weight: "bold")
  txt(736.5, 54, "装配并定义", size: 6.8pt, weight: "bold")
  txt(736.5, 76, "组织界面", size: 6.8pt, weight: "bold")
  pl(((873,35),(895,35),(895,26),(913,51.5),(895,77),(895,68),(873,68)), fill: rgb("#9cc3e6"), stroke: st(rgb("#2f5fb3"), 1.2pt), close: true)
  rect(902, 8, 1167, 95, fill: rgb("#fbfbfb"), stroke: st(ink, 1.3pt), radius: 10pt)
  txt(1034.5, 32, "生成全身", size: 6.8pt, weight: "bold")
  txt(1034.5, 54, "体网格", size: 6.8pt, weight: "bold")
  txt(1034.5, 76, "", size: 6.8pt, weight: "bold")
})
