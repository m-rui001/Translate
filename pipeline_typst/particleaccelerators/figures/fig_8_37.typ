// 图 8.37  工作点 νy（紫色空心三角）与 νz（绿色实心三角）随圈数的噪声演化
// 原图 1063×764 px，双纵轴 gnuplot 图
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 10.06cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt)
#let W = 1063
#let H = 764
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#222222")
#let pur = rgb("#8a20b0")
#let grn = rgb("#1a9850")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 85
  let x1 = 900
  let y0 = 25
  let y1 = 650
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: blk, thickness: 0.8pt), fill: none)
  let xm(t) = x0 + t / 50000 * (x1 - x0)
  let ym(v) = y1 - (v - 0.0058) / 0.0003 * (y1 - y0)
  for i in range(0, 6) {
    draw.line(P(xm(i * 10000), y1), P(xm(i * 10000), y1 + 8), stroke: 0.7pt)
    draw.content(P(xm(i * 10000), y1 + 22), anchor: "center", text(size: 9pt)[#(i * 10000)])
  }
  for (v, lab) in ((0.0058, "0.0058"), (0.00585, "0.00585"), (0.0059, "0.0059"), (0.00595, "0.00595"), (0.006, "0.006"), (0.00605, "0.00605"), (0.0061, "0.0061")) {
    draw.line(P(x0, ym(v)), P(x0 - 8, ym(v)), stroke: 0.7pt)
    draw.content(P(x0 - 12, ym(v)), anchor: "east", text(size: 9pt)[#lab])
    draw.line(P(x1, ym(v)), P(x1 + 8, ym(v)), stroke: 0.7pt)
    draw.content(P(x1 + 12, ym(v)), anchor: "west", text(size: 9pt)[#calc.round((v - 0.0058) / 0.0003 * 4 - 4, digits: 1)])
  }
  // 紫色空心三角噪声序列
  for i in range(0, 160) {
    let t = i / 159 * 49000
    let v = 0.0059 + 0.00007 * calc.sin(i * 0.37) + 0.00005 * calc.sin(i * 1.13) + 0.00004 * calc.sin(i * 2.7)
    let px = xm(t)
    let py = ym(v)
    let d = 4.5 * u
    draw.line(P(px - d / u, py + d / u), P(px, py - d / u), P(px + d / u, py + d / u), P(px - d / u, py + d / u),
      stroke: (paint: pur, thickness: 0.6pt))
  }
  // 绿色实心三角
  for i in range(0, 160) {
    let t = i / 159 * 49000
    let v = 0.00587 + 0.00006 * calc.sin(i * 0.53 + 1) + 0.00004 * calc.sin(i * 1.31) + 0.00003 * calc.sin(i * 2.1)
    let px = xm(t)
    let py = ym(v)
    let d = 4.5 * u
    draw.line(P(px - d / u, py + d / u), P(px, py - d / u), P(px + d / u, py + d / u), P(px - d / u, py + d / u),
      close: true, fill: grn, stroke: (paint: grn, thickness: 0.5pt))
  }
  // 图例
  draw.content(P(x0 + 120, y0 + 30), anchor: "west", text(size: 10pt)[`zpop1.plt` : (M,1) $nu_y$])
  draw.content(P(x0 + 120, y0 + 60), anchor: "west", text(size: 10pt)[`zpop1.plt` : (M,2) $nu_z$])
  draw.content(P(500, 705), anchor: "center", text(size: 11pt)[圈数])
  draw.content(P(28, 330), anchor: "center", rotate(-90deg, reflow: true, text(size: 11pt)[$nu_y$]))
  draw.content(P(1020, 330), anchor: "center", rotate(90deg, reflow: true, text(size: 11pt)[$nu_z$]))
})
