// 图 15.06：用 igraph 绘制的简单网络示例（6 节点、8 条有向边）
#set page(width: 8.5cm, height: 8.5cm * 446 / 447, margin: 0pt, fill: white)
#set text(font: "Arial", size: 10pt)
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 447.0
#let H = 446.0
#let u = 8.5 / W
#let P(x, y) = (x * u, -y * u)
#let orange = rgb("#f0a03c")
#let grey = rgb("#9a9a9a")

#let pos = (F: (28, 25), E: (113, 142), D: (228, 297), A: (173, 393), C: (313, 424), B: (418, 354))

#let arrow(a, b) = {
  let (x1, y1) = pos.at(a)
  let (x2, y2) = pos.at(b)
  let dx = x2 - x1
  let dy = y2 - y1
  let l = calc.sqrt(dx * dx + dy * dy)
  let r = 17.0
  let s = (x1 + dx / l * r, y1 + dy / l * r)
  let e = (x2 - dx / l * r, y2 - dy / l * r)
  draw.line((s.at(0) * u, -s.at(1) * u), (e.at(0) * u, -e.at(1) * u),
    stroke: 1.1pt + grey, mark: (end: "stealth", fill: grey, scale: 1.15))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  for (a, b) in (("F", "E"), ("E", "D"), ("D", "A"), ("D", "C"), ("B", "D"), ("B", "A"), ("A", "C"), ("C", "B")) {
    arrow(a, b)
  }
  for (k, p) in pos {
    draw.circle((p.at(0) * u, -p.at(1) * u), radius: 15 * u, fill: orange, stroke: 1.2pt + rgb("#222222"))
    draw.content((p.at(0) * u, -p.at(1) * u), anchor: "center", text(size: 9pt, fill: rgb("#222222"), k))
  }
})
