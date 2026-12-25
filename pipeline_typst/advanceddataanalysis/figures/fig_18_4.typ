// 图 18.4：含 7 个变量的有向无环图（X1–X6 与 Y）
#set page(width: 10cm, height: (10 * 522 / 399) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 399
#let H = 522
#let u = 10 / W
#let P(x, y) = (x * u, -y * u)
#let boxl(x, y, w, h, body) = {
  draw.rect(P(x - w / 2, y - h / 2), P(x + w / 2, y + h / 2), fill: white, stroke: 0.8pt + ink)
  draw.content(P(x, y), text(size: 9pt, fill: ink, body), anchor: "center")
}
#let arr(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: 0.8pt + ink, mark: (end: "stealth", scale: 0.42, fill: ink))
#let curve(x1, y1, x2, y2, bend: -0.22) = {
  let mx = (x1 + x2) / 2
  let my = (y1 + y2) / 2
  let dx = x2 - x1
  let dy = y2 - y1
  let cx = mx - dy * bend
  let cy = my + dx * bend
  let pts2 = ()
  for i in range(0, 21) {
    let t = i / 20
    let a = (1 - t) * (1 - t)
    let b = 2 * (1 - t) * t
    let c = t * t
    pts2.push(P(a * x1 + b * cx + c * x2, a * y1 + b * cy + c * y2))
  }
  draw.line(..pts2, stroke: 0.8pt + ink, mark: (end: "stealth", scale: 0.42, fill: ink))
}
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  boxl(48, 22, 55, 30, [$X_5$])
  boxl(250, 22, 55, 30, [$X_2$])
  boxl(112, 120, 55, 30, [$X_4$])
  boxl(370, 132, 55, 30, [$X_3$])
  boxl(120, 244, 55, 30, [$X_6$])
  boxl(296, 244, 55, 30, [$X_1$])
  boxl(142, 498, 42, 30, [$Y$])
  arr(62, 37, 100, 104)
  arr(238, 37, 126, 104)
  arr(258, 37, 286, 226)
  arr(358, 146, 314, 226)
  arr(112, 135, 118, 228)
  curve(40, 36, 126, 482, bend: -0.16)
  arr(286, 259, 152, 482)
})
