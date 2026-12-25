// ============================================================
// 图 12.15 证据网络图（银色球节点，带比较数量的弧形边）
// 原图：ch12_ch12-0309_0_unnamed-chunk-395-1.png（1920×1536）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1568
#let H = 1254
#let k = kit(W, H, wcm: 12.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 12.0cm, height: 12.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let nodes = (
  "tel": (350, 182), "ind": (733, 466), "cau": (653, 655), "ush": (1117, 657),
  "wlc": (888, 794), "grp": (633, 938), "gsh": (938, 1018),
)
#let edges = (
  ("tel", "cau", 5), ("tel", "gsh", 2.0), ("tel", "ind", 4),
  ("ind", "cau", 12), ("ind", "grp", 10), ("ind", "gsh", 7),
  ("cau", "grp", 12), ("cau", "wlc", 6), ("cau", "ush", 9), ("cau", "gsh", 6),
  ("wlc", "grp", 11), ("wlc", "gsh", 12), ("wlc", "ush", 5),
  ("ush", "gsh", 4), ("grp", "gsh", 5), ("grp", "ush", 2),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 边 ----
  for (a, b, w) in edges {
    let pa = nodes.at(a)
    let pb = nodes.at(b)
    ln((pa.at(0), pa.at(1)), (pb.at(0), pb.at(1)), stroke: st(rgb("#9a9a9a"), w * 0.7pt))
  }
  // ---- 银色球体 ----
  let order = ("tel", "ind", "cau", "ush", "wlc", "grp", "gsh")
  for name in order {
    let pos = nodes.at(name)
    let x = pos.at(0)
    let y = pos.at(1)
    draw.circle(P(x, y), radius: 27 * k.u, fill: rgb("#7e7e7e"), stroke: st(rgb("#555555"), 0.8pt))
    draw.circle(P(x - 8, y - 9), radius: 17 * k.u, fill: rgb("#c4c4c4"), stroke: none)
    draw.circle(P(x - 12, y - 14), radius: 8 * k.u, fill: rgb("#eeeeee"), stroke: none)
  }
  // ---- 标签 ----
  txt(465, 150, [Telephone], size: 20pt)
  txt(740, 440, [Individual], size: 20pt)
  txt(640, 612, [Care As Usual], size: 20pt)
  txt(1075, 625, [Unguided Self-Help], size: 20pt)
  txt(888, 758, [Waitlist], size: 20pt)
  txt(640, 902, [Group], size: 20pt)
  txt(900, 982, [Guided Self-Help], size: 20pt)
})
