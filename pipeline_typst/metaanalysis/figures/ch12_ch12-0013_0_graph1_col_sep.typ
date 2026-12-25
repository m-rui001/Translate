// ============================================================
// 图 12.1 网络元分析：两两比较证据网络图（单条直接比较）
// 原图：ch12_ch12-0013_0_graph1_col_sep.png（1334×226）
// 节点 A_i、B_i 为治疗措施，边为第 i 项研究的直接比较效应量 θ̂_{i,A,B}。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1334
#let H = 226
#let k = kit(W, H, wcm: 12.0, font: "Times New Roman")
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let dot = k.dot

#set page(width: 12.0cm, height: 12.0cm * H / W, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let nodec = rgb("#4472c4")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  ln((505, 157), (792, 157), stroke: st(ink, 1.8pt))
  dot(485, 157, 20, fill: nodec)
  dot(812, 157, 20, fill: nodec)
  txt(485, 105, [$A_i$], size: 24pt)
  txt(812, 105, [$B_i$], size: 24pt)
  txt(650, 78, [$hat(theta)_(i,A,B)$], size: 24pt)
})
