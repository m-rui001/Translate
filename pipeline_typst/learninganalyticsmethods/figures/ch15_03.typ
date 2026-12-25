// 图 15.03：左为有向边（A→B），右为无向边（A—B）
#set page(width: 8.0cm, height: 8.0cm * 254 / 279, margin: 0pt, fill: white)
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 279.0
#let H = 254.0
#let u = 8.0 / W
#let P(x, y) = (x * u, -y * u)
#let red = rgb("#e2574c")
#let node(x, y, t) = {
  draw.circle((x * u, -y * u), radius: 36 * u, fill: red, stroke: none)
  draw.content((x * u, -y * u), anchor: "center", text(size: 22pt, fill: white, font: "Arial", t))
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左：有向边 A→B
  draw.line((42 * u, -74 * u), (42 * u, -178 * u), stroke: 2.4pt + rgb("#808080"), mark: (end: "stealth", fill: rgb("#808080"), scale: 1.1))
  node(42, 38, "A")
  node(42, 214, "B")
  // 右：无向边 A—B
  draw.line((232 * u, -74 * u), (232 * u, -178 * u), stroke: 2.4pt + rgb("#808080"))
  node(232, 38, "A")
  node(232, 214, "B")
})
