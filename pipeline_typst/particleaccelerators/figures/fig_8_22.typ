// 图 8.22  自旋在动量方向（n）与进动角 (Gγ)、(ω) 下的三维几何关系
// 原图 709×804 px，黑白线稿 + 蓝色 |S|
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12.5cm, height: 14.17cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.9pt)
#let W = 709
#let H = 804
#let u = 12.5 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#111111")
#let blue = rgb("#2647b8")

#let ell(cx, cy, rx, ry, rot, n: 90) = range(n + 1).map(i => {
  let t = 2 * calc.pi * i / n
  let x = rx * calc.cos(t)
  let y = ry * calc.sin(t)
  let c = calc.cos(rot)
  let s = calc.sin(rot)
  P(cx + x * c - y * s, cy + x * s + y * c)
})

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ox = 235
  let oy = 600
  // 坐标轴
  draw.line(P(ox, oy + 60), P(ox, 8), stroke: 1.4pt, mark: (end: "stealth", fill: blk, scale: 0.45))
  draw.line(P(ox, oy), P(630, 500), stroke: 1.4pt, mark: (end: "stealth", fill: blk, scale: 0.45))
  draw.line(P(ox, oy), P(650, 780), stroke: 1.4pt, mark: (end: "stealth", fill: blk, scale: 0.45))
  draw.content(P(245, 30), anchor: "center", text(size: 12pt)[$y$])
  draw.content(P(615, 530), anchor: "center", text(size: 12pt)[$s$])
  draw.content(P(625, 750), anchor: "center", text(size: 12pt)[$x$])
  // 两个虚线椭圆
  draw.line(..ell(180, 195, 175, 62, 0.08), close: true, stroke: (paint: blk, thickness: 1.3pt, dash: "dotted"))
  draw.line(..ell(410, 195, 165, 62, 0.35), close: true, stroke: (paint: blk, thickness: 1.3pt, dash: "dashed"))
  // s(m) 向量指向右上交点
  draw.line(P(ox, oy), P(425, 265), stroke: 1.4pt, mark: (end: "stealth", fill: blk, scale: 0.45))
  draw.content(P(430, 460), anchor: "center", rotate(65deg, reflow: true, text(size: 13pt)[$s (m)$]))
  // |S| 蓝色
  draw.line(P(ox, oy), P(370, 240), stroke: (paint: blue, thickness: 4pt))
  draw.content(P(320, 420), anchor: "center", rotate(64deg, reflow: true, text(size: 13pt, fill: blue)[$abs(S)$]))
  // n 与 (ω)
  draw.line(P(370, 240), P(430, 195), stroke: 1.4pt, mark: (end: "stealth", fill: blk, scale: 0.45))
  draw.content(P(410, 220), anchor: "center", rotate(60deg, reflow: true, text(size: 12pt)[$n$]))
  draw.line(P(370, 240), P(560, 300), stroke: 1.4pt, mark: (end: "stealth", fill: blk, scale: 0.45))
  draw.content(P(560, 275), anchor: "center", text(size: 12pt)[$(omega)$])
  // (Gγ) 水平箭头
  draw.line(P(250, 250), P(110, 255), stroke: 1.4pt, mark: (end: "stealth", fill: blk, scale: 0.45))
  draw.content(P(175, 290), anchor: "center", text(size: 12pt)[$(G gamma)$])
  // 辅助虚线
  draw.line(P(370, 240), P(400, 600), stroke: (paint: blk, thickness: 1.1pt, dash: "dotted"))
  draw.line(P(265, 530), P(400, 600), stroke: (paint: blk, thickness: 1.1pt, dash: "dotted"))
  draw.line(P(400, 600), P(405, 640), stroke: (paint: blk, thickness: 1.1pt, dash: "dotted"))
  draw.line(P(235, 610), P(405, 640), stroke: (paint: blk, thickness: 1.1pt, dash: "dotted"))
})
