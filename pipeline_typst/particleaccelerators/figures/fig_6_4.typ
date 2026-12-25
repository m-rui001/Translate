// 图 6.4  经典微加速器：每圈轨道长度（左轴，绿色方块）与动能（右轴，蓝色圆圈）随圈数变化
// 原图 256×182 px，双纵轴 gnuplot 图，手工量取各圈数据点
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 9.6cm, height: 6.83cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4.6pt)
#let W = 256
#let H = 182
#let u = 9.6 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#222222")
#let grn = rgb("#1fa36b")
#let blu = rgb("#2a3fd0")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标框：左 24，右 232，上 8，下 158
  let x0 = 24
  let x1 = 232
  let y0 = 8
  let y1 = 158
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: blk, thickness: 0.45pt), fill: none)
  // x：圈数 1..10；左 y：轨道长度 0..700；右 y：动能 1..10
  let xm(t) = x0 + (t - 1) / 9 * (x1 - x0)
  let yl(v) = y1 - v / 700 * (y1 - y0)
  let yr(v) = y1 - (v - 1) / 9 * (y1 - y0)
  for t in range(1, 11) {
    draw.line(P(xm(t), y1), P(xm(t), y1 + 2.5), stroke: (paint: blk, thickness: 0.35pt))
    draw.content(P(xm(t), y1 + 6), anchor: "center", text(size: 4pt)[#t])
  }
  for v in range(1, 8) {
    let yy = yl(v * 100)
    draw.line(P(x0, yy), P(x0 - 2.5, yy), stroke: (paint: blk, thickness: 0.35pt))
    draw.content(P(x0 - 4, yy), anchor: "east", text(size: 4pt)[#(v * 100)])
    let y2 = yr(v + 0)
  }
  for v in range(1, 11) {
    let y2 = yr(v)
    draw.line(P(x1, y2), P(x1 + 2.5, y2), stroke: (paint: blk, thickness: 0.35pt))
    draw.content(P(x1 + 4, y2), anchor: "west", text(size: 4pt)[#v])
  }
  // 轨道长度数据（左轴）
  let L = (38, 60, 92, 144, 208, 282, 368, 472, 594, 692)
  // 动能数据（右轴）
  let E = (1.35, 2.15, 3.05, 3.95, 4.85, 5.85, 6.85, 7.80, 8.65, 9.90)
  // 绿色连线 + 空心方块
  let ptsL = range(0, 10).map(i => P(xm(i + 1), yl(L.at(i))))
  draw.line(..ptsL, stroke: (paint: grn, thickness: 0.8pt))
  for i in range(0, 10) {
    let p = P(xm(i + 1), yl(L.at(i)))
    draw.rect((p.at(0) - 2.2 * u, p.at(1) - 2.2 * u), (p.at(0) + 2.2 * u, p.at(1) + 2.2 * u),
      fill: white, stroke: (paint: blk, thickness: 0.55pt))
  }
  // 蓝色连线 + 空心圆
  let ptsE = range(0, 10).map(i => P(xm(i + 1), yr(E.at(i))))
  draw.line(..ptsE, stroke: (paint: blu, thickness: 0.8pt))
  for i in range(0, 10) {
    draw.circle(P(xm(i + 1), yr(E.at(i))), radius: 2.3 * u, fill: white,
      stroke: (paint: blu, thickness: 0.6pt))
  }
  // 图例（顶部中央，两项）
  draw.line(P(140, 16), P(154, 16), stroke: (paint: grn, thickness: 0.7pt))
  draw.content(P(162, 16), anchor: "west", text(size: 4.2pt)[zpop1.plt : (M, 1) L 随 圈数 变化])
  draw.line(P(140, 26), P(154, 26), stroke: (paint: blu, thickness: 0.7pt))
  draw.circle(P(147, 26), radius: 2.1 * u, fill: white, stroke: (paint: blu, thickness: 0.6pt))
  draw.content(P(162, 26), anchor: "west", text(size: 4.2pt)[zpop1.plt : (M, 2) E 随 圈数 变化])
  // 轴标
  draw.content(P(128, 174), anchor: "center", text(size: 4.6pt)[圈数])
  draw.content(P(5, 80), anchor: "center", rotate(-90deg, reflow: true, text(size: 4.6pt)[轨道长度 (m)]))
  draw.content(P(248, 80), anchor: "center", rotate(-90deg, reflow: true, text(size: 4.6pt)[动能 (MeV)]))
})
