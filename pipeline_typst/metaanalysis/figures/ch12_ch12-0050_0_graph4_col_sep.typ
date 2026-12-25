// ============================================================
// 图 12.4 网络元分析：完整证据网络图（7 种治疗 A–G 的比较网络）
// 原图：ch12_ch12-0050_0_graph4_col_sep.png（2464×850）
// 节点沿七边形排布，实线表示存在直接比较证据。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1568
#let H = 541
#let k = kit(W, H, wcm: 12.0, font: "Times New Roman")
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let dot = k.dot

#set page(width: 12.0cm, height: 12.0cm * H / W, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let nodec = rgb("#4472c4")
#let nodes = (
  "A": (649, 71), "B": (890, 71), "C": (978, 190), "D": (950, 376),
  "E": (770, 476), "F": (595, 376), "G": (570, 188),
)
#let edges = (
  ("A", "B"), ("B", "C"), ("C", "D"), ("D", "E"), ("E", "F"), ("F", "G"), ("G", "A"),
  ("A", "F"), ("A", "E"), ("B", "E"), ("B", "F"), ("B", "D"), ("C", "E"), ("G", "B"),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  for (a, b) in edges {
    let pa = nodes.at(a)
    let pb = nodes.at(b)
    ln((pa.at(0), pa.at(1)), (pb.at(0), pb.at(1)), stroke: st(ink, 1.0pt))
  }
  for (name, pos) in nodes {
    dot(pos.at(0), pos.at(1), 14, fill: nodec)
  }
  txt(649, 42, [$A$], size: 20pt)
  txt(890, 42, [$B$], size: 20pt)
  txt(996, 186, [$C$], size: 20pt)
  txt(974, 384, [$D$], size: 20pt)
  txt(770, 498, [$E$], size: 20pt)
  txt(576, 384, [$F$], size: 20pt)
  txt(548, 186, [$G$], size: 20pt)
})
