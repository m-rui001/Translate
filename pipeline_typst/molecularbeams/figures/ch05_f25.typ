// 图 5.25　95 K 源产生的普通分子氢分子束偏转曲线（Frisch & Stern 1933）
// 横轴为偏转位置（10⁻² mm），纵轴为束流强度（任意单位）；空心圆为测量点。
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 887
#let H = 732
#let w-cm = 10
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 5.9pt)
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let st = 1.0pt + rgb("#111111")
  // x 轴：-20 在 x=70，+20 在 x=848，每单位 19.45px
  let X(v) = 459 + v * 19.45
  draw.line(P(40, 640), P(870, 640), stroke: 1.1pt + rgb("#111111"))
  for k in range(-20, 21) {
    let len = if calc.rem(k, 10) == 0 { 26 } else if calc.rem(k, 5) == 0 { 17 } else { 10 }
    draw.line(P(X(k), 640), P(X(k), 640 - len), stroke: 0.8pt + rgb("#111111"))
  }
  for v in (-20, -10, 0, 10, 20) {
    draw.content(P(X(v), 675), text(size: 6.8pt, style: "italic")[#v])
  }
  draw.content(P(745, 682), text(size: 6.5pt, style: "italic")[mm])
  draw.content(P(832, 668), text(size: 6.5pt, style: "italic")[·10⁻²])

  // 曲线控制点：(位置, 强度)，峰值在 0.5 附近
  let pts = ((-20.5, 4), (-18, 12), (-15.5, 22), (-13.5, 38), (-11, 55), (-9, 88), (-7.5, 122), (-6, 135), (-4.5, 130), (-3.2, 140), (-2.6, 205), (-1.8, 330), (-1.0, 470), (-0.3, 555), (0.35, 612), (0.7, 590), (1.2, 480), (1.8, 355), (2.5, 245), (3.2, 175), (4, 152), (5, 140), (6.2, 128), (7.6, 135), (9, 148), (10.5, 125), (12, 95), (13.5, 68), (15.5, 42), (17.5, 24), (19.5, 15), (20.5, 12))
  draw.line(..pts.map(p => P(X(p.at(0)), 640 - p.at(1) * 0.95)), stroke: 2.2pt + rgb("#111111"))
  // 测量点（空心圆）
  let dots = ((-20.5, 4), (-18.2, 12), (-15.6, 22), (-11, 55), (-8, 105), (-6.2, 135), (-3.8, 132), (-2.7, 200), (-1.2, 430), (0.4, 610), (1.3, 450), (2.6, 240), (3.4, 168), (5, 140), (6.5, 126), (8, 138), (9.5, 140), (12.5, 78), (15.5, 42), (17.5, 24), (19.5, 15), (20.5, 12))
  for d in dots {
    draw.circle(P(X(d.at(0)), 640 - d.at(1) * 0.95), radius: 4.4 * u, fill: white, stroke: 1.5pt + rgb("#111111"))
  }
})
