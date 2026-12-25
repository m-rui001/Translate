// 图 2.11  450 keV 静电隔膜：circulating beam 与 extracted beam 的分离（E 向下）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 5.18cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let W = 213
#let H = 92
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let violet = rgb("#9b4f9e")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let pts = ()
  for k in range(10) {
    let x = 8 + k * 20
    pts.push(P(x, 10))
  }
  draw.line(..pts, stroke: (paint: rgb("#333"), thickness: 1.2pt), mark: (end: "stealth", fill: rgb("#333"), scale: 0.55))
  draw.content(P(140, 12), anchor: "center", text(10pt)[循环束流])
  // 隔膜（品红虚线）
  let pts2 = ()
  for k in range(10) {
    let x = 12 + k * 16
    let y = 32 + 0.0018 * x * x
    pts2.push(P(x, y))
  }
  draw.line(..pts2, stroke: (paint: violet, thickness: 0.9pt, dash: "dashed"))
  draw.content(P(42, 48), anchor: "center", text(11pt, fill: violet)[切割磁铁])
  // 提取束流（向下弯曲）
  draw.line(P(96, 50), P(128, 54), P(160, 62), P(196, 74), stroke: (paint: rgb("#333"), thickness: 1.2pt),
    mark: (end: "stealth", fill: rgb("#333"), scale: 0.55))
  draw.content(P(186, 44), anchor: "center", text(10pt, rotate(-18deg)[extracted]))
  draw.content(P(178, 64), anchor: "center", text(10pt, rotate(-18deg)[束流]))
  // 电场箭头 E（红色向下）
  draw.line(P(136, 56), P(136, 86), stroke: (paint: rgb("#c0392b"), thickness: 1.3pt),
    mark: (end: "stealth", fill: rgb("#c0392b"), scale: 0.55))
  draw.content(P(128, 76), anchor: "center", text(11pt, fill: rgb("#c0392b"))[$bold("E")$])
  // 下电极（品红粗条）
  draw.rect(P(12, 92), P(196, 84), fill: violet, stroke: none)
  draw.content(P(46, 104), anchor: "center", text(11pt, fill: violet)[电极])
  // 右侧电源接线与直流电源
  draw.line(P(196, 6), P(208, 6), P(208, 40), stroke: 0.6pt)
  draw.line(P(208, 46), P(208, 60), stroke: 0.6pt)
  draw.line(P(196, 88), P(208, 88), P(208, 60), stroke: 0.6pt)
  draw.line(P(204, 40), P(212, 40), stroke: 0.8pt)
  draw.line(P(204, 46), P(212, 46), stroke: 0.8pt)
  draw.line(P(204, 52), P(212, 52), stroke: 0.8pt)
  draw.line(P(204, 58), P(212, 58), stroke: 0.8pt)
})
