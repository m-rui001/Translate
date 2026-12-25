// ============================================================
//  图：轴突与轴丘（FoN_OER_1-4_Axon，1281x734）
//  绿色高亮轴丘；轴突向右延伸，外面包有灰色髓鞘节段，
//  末端分支为突触终末。下方括号标注 Axon。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 734 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 734), fill: white, stroke: none)

  neuron(u, hl: none, soma-white: true)
  hillock(u)

  // 标签：轴丘
  T(P(245, 415), [轴丘], size: 10pt)
  ARR(P(300, 395), P(535, 415), stroke: 0.9pt + black, scale: 0.45)
  // 下方括号：Axon
  draw.line(P(620, 402), P(1160, 402), stroke: 1.2pt + black)
  draw.line(P(620, 402), P(620, 418), stroke: 1.2pt + black)
  draw.line(P(1160, 402), P(1160, 418), stroke: 1.2pt + black)
  T(P(900, 445), [轴突], size: 10.5pt)
})
