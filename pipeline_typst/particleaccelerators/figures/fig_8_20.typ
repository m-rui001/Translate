// 图 8.20  自旋进动的三维几何：坐标 x,y,s，椭圆轨迹（虚线/点划线），S(0)、S(m)、|S| 与 n0
// 原图 591×897 px，黑白线稿 + 蓝色 |S|
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 10.5cm, height: 15.94cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.9pt)
#let W = 591
#let H = 897
#let u = 10.5 / W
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
  // 坐标轴：原点 (55, 680)
  let ox = 55
  let oy = 680
  // y 轴向上
  draw.line(P(ox, oy + 80), P(ox, 5), stroke: 1.3pt, mark: (end: "stealth", fill: blk, scale: 0.45))
  // s 轴向右上
  draw.line(P(ox, oy), P(500, 520), stroke: 1.3pt, mark: (end: "stealth", fill: blk, scale: 0.45))
  // x 轴向右下
  draw.line(P(ox, oy), P(520, 880), stroke: 1.3pt, mark: (end: "stealth", fill: blk, scale: 0.45))
  draw.content(P(60, 26), anchor: "center", text(size: 12pt)[$y$])
  draw.content(P(488, 548), anchor: "center", text(size: 12pt)[$s$])
  draw.content(P(490, 850), anchor: "center", text(size: 12pt)[$x$])
  // 两个椭圆：虚线（水平）与点划线（倾斜）
  draw.line(..ell(320, 235, 285, 105, 0.42), close: true, stroke: (paint: blk, thickness: 1.3pt, dash: "dashed"))
  draw.line(..ell(350, 280, 300, 110, 0.55), close: true, stroke: (paint: blk, thickness: 1.3pt, dash: "dash-dotted"))
  // S(0) 向上
  draw.line(P(ox, oy), P(ox, 110), stroke: 1.4pt, mark: (end: "stealth", fill: blk, scale: 0.45))
  draw.content(P(38, 200), anchor: "center", rotate(-90deg, reflow: true, text(size: 13pt)[$S (0)$]))
  // S(m) 指向椭圆上一点
  draw.line(P(ox, oy), P(230, 150), stroke: 1.4pt, mark: (end: "stealth", fill: blk, scale: 0.45))
  draw.content(P(150, 420), anchor: "center", rotate(72deg, reflow: true, text(size: 13pt)[$S (m)$]))
  // |S| 蓝色向量
  draw.line(P(ox, oy), P(285, 270), stroke: (paint: blue, thickness: 4pt))
  draw.content(P(240, 430), anchor: "center", rotate(62deg, reflow: true, text(size: 13pt, fill: blue)[$abs(S)$]))
  // n0
  draw.line(P(285, 270), P(350, 215), stroke: 1.4pt, mark: (end: "stealth", fill: blk, scale: 0.45))
  draw.content(P(340, 250), anchor: "center", rotate(62deg, reflow: true, text(size: 12pt)[$n_0$]))
  // 点线投影
  draw.line(P(285, 270), P(320, 680), stroke: (paint: blk, thickness: 1.1pt, dash: "dotted"))
  draw.line(P(93, 612), P(320, 680), stroke: (paint: blk, thickness: 1.1pt, dash: "dotted"))
  draw.line(P(320, 680), P(330, 710), stroke: (paint: blk, thickness: 1.1pt, dash: "dotted"))
  draw.line(P(55, 690), P(330, 710), stroke: (paint: blk, thickness: 1.1pt, dash: "dotted"))
})
