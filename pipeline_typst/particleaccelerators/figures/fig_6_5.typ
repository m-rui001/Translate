// 图 6.5  经典微加速器中 β 随路程 s 的振荡（zpop1.plt 曲线，振幅随 s 增大）
// 原图 213×163 px；页面按原图比例，曲线由解析式采样得到
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 8.6cm, height: 6.58cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4.6pt)
#let W = 213
#let H = 163
#let u = 8.6 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#222222")
#let pur = rgb("#5b14a8")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标框：左 34，右 204，上 8，下 140
  let x0 = 34
  let x1 = 204
  let y0 = 8
  let y1 = 140
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: blk, thickness: 0.45pt), fill: none)
  let xm(s) = x0 + s / 7 * (x1 - x0)
  let ym(v) = y1 - (v - 0.161) / 0.0015 * (y1 - y0)
  // 刻度：s = 0..7；β = 0.161..0.1625
  for s in range(0, 8) {
    draw.line(P(xm(s), y1), P(xm(s), y1 + 2.5), stroke: (paint: blk, thickness: 0.35pt))
    draw.content(P(xm(s), y1 + 6), anchor: "center", text(size: 4pt)[#s])
  }
  for i in range(0, 7) {
    let v = 0.161 + i * 0.00025
    draw.line(P(x0, ym(v)), P(x0 - 2.5, ym(v)), stroke: (paint: blk, thickness: 0.35pt))
    draw.content(P(x0 - 4, ym(v)), anchor: "east", text(size: 3.8pt)[#calc.round(v, digits: 4)])
  }
  // 曲线：β(s) ≈ 0.16172 + A(s) cos(2π s / 0.79)，A 随 s 指数增大
  let pts = range(0, 420).map(i => {
    let s = i / 419 * 6.72
    let A = 0.00012 + 0.00005 * s * calc.exp(0.42 * s)
    let v = 0.16172 + A * calc.cos(2 * calc.pi * s / 0.79) + 0.00045 * calc.exp(-s * 9)
    P(xm(s), ym(v))
  })
  draw.line(..pts, stroke: (paint: pur, thickness: 0.85pt))
  // 图例
  draw.line(P(148, 12), P(164, 12), stroke: (paint: pur, thickness: 0.8pt))
  draw.content(P(146, 12), anchor: "east", text(size: 3.8pt)[zpop1.plt : u=0.1614])
  // 轴标
  draw.content(P(119, 152), anchor: "center", text(size: 4.6pt)[s (m)])
  draw.content(P(7, 74), anchor: "center", rotate(-90deg, reflow: true, text(size: 4.6pt)[β (m)]))
})
