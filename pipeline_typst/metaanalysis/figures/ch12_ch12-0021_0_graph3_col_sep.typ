// ============================================================
// 图 12.3 网络元分析：治疗措施比较关系图（直接比较与间接比较）
// 原图：ch12_ch12-0021_0_graph3_col_sep.png（1381×424）
// 实线为直接比较，蓝色点线为借道 B 的间接比较。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1381
#let H = 424
#let k = kit(W, H, wcm: 12.0, font: "Times New Roman")
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let dot = k.dot

#set page(width: 12.0cm, height: 12.0cm * H / W, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let nodec = rgb("#4472c4")
#let blue = rgb("#2f5bd0")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  ln((515, 132), (798, 132), stroke: st(ink, 1.8pt))
  ln((810, 148), (668, 318), stroke: st(ink, 1.8pt))
  draw.line(P(508, 150), P(646, 318), stroke: st(blue, 4.5pt), dash: (0.2pt, 6pt))

  dot(495, 132, 20, fill: nodec)
  dot(818, 132, 20, fill: nodec)
  dot(654, 334, 20, fill: nodec)

  txt(495, 100, [$A$], size: 24pt)
  txt(850, 112, [$B$], size: 24pt)
  txt(680, 350, [$C$], size: 24pt)
  txt(650, 92, [$hat(theta)_(B,A)^("direct")$], size: 24pt)
  txt(790, 255, [$hat(theta)_(B,C)^("direct")$], size: 24pt)
  txt(470, 255, [$hat(theta)_(A,C)^("indirect")$], size: 24pt, fill: blue)
})
