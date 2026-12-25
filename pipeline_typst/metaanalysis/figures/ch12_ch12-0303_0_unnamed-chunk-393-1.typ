// ============================================================
// 图 12.14 证据网络图（Network Plot of Evidence，7 种干预措施）
// 原图：ch12_ch12-0303_0_unnamed-chunk-393-1.png（1728×1536）
// 橙色节点为干预措施，灰色连线宽度表示直接比较的研究数量。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1568
#let H = 1394
#let k = kit(W, H, wcm: 12.0, font: "Times New Roman")
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let dot = k.dot

#set page(width: 12.0cm, height: 12.0cm * H / W, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let nodec = rgb("#f5a028")
#let edgec = rgb("#b0b0b0")
#let labc = rgb("#1a246a")

#let nodes = (
  "gsh": (688, 212), "grp": (1098, 307), "tel": (360, 477), "ind": (1282, 690),
  "wlc": (362, 888), "cau": (688, 1142), "ush": (1100, 1048),
)
// 边及线宽（px 视觉宽度）
#let edges = (
  ("gsh", "grp", 5), ("gsh", "tel", 3), ("gsh", "ind", 4), ("gsh", "wlc", 18),
  ("gsh", "cau", 16), ("grp", "tel", 3), ("grp", "ind", 4), ("grp", "wlc", 5),
  ("grp", "cau", 15), ("grp", "ush", 5), ("tel", "ind", 2), ("tel", "wlc", 3),
  ("tel", "cau", 3), ("tel", "ush", 4), ("ind", "wlc", 10), ("ind", "cau", 15),
  ("ind", "ush", 14), ("wlc", "cau", 9), ("wlc", "ush", 14), ("cau", "ush", 13),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 边 ----
  for (a, b, w) in edges {
    let pa = nodes.at(a)
    let pb = nodes.at(b)
    ln((pa.at(0), pa.at(1)), (pb.at(0), pb.at(1)), stroke: st(edgec, w * 0.5pt))
  }
  // ---- 节点 ----
  for (name, pos) in nodes {
    dot(pos.at(0), pos.at(1), 30, fill: nodec, stroke: st(rgb("#333333"), 1.0pt))
  }
  // ---- 标签 ----
  txt(688, 212, [Guided Self-Help], size: 15pt, fill: labc)
  txt(1098, 307, [Group], size: 15pt, fill: labc)
  txt(360, 477, [Telephone], size: 15pt, fill: labc)
  txt(1288, 690, [Individual], size: 15pt, fill: labc)
  txt(362, 888, [Waitlist], size: 15pt, fill: labc)
  txt(688, 1142, [Care As Usual], size: 15pt, fill: labc)
  txt(1100, 1048, [Unguided Self-Help], size: 15pt, fill: labc)
})
