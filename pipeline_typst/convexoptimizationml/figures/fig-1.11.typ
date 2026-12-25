// 图 1.11 木材剥离机的加工能力（表格型插图）
#set page(width: 13cm, height: 3.48cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 751
#let Hpx = 201
#let u = 13cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  // 表头分隔线（竖线与横线）
  seg(250, 0, 250, 200, color: ink, thick: 1.1pt)
  seg(0, 61, 742, 61, color: ink, thick: 1.1pt)

  // 表头：wood 1 / wood 2
  lbl(430, 34, [木材 1], size: 12pt)
  lbl(652, 34, [木材 2], size: 12pt)

  // 第一行：machine 1
  lbl(25, 112, [机器 1], size: 12pt, anchor: "west")
  lbl(430, 112, [10 单位/时间], size: 12pt)
  lbl(652, 112, [10], size: 12pt)

  // 第二行：machine 2
  lbl(25, 174, [机器 2], size: 12pt, anchor: "west")
  lbl(430, 174, [20], size: 12pt)
  lbl(652, 174, [40], size: 12pt)
})
