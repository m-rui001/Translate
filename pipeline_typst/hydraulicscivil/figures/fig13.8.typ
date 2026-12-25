// =====================================================================
// 图 13.8 —— H = 2.0 m 时的单宽流量 q(y) 关系（q = y√(2g(H−y))）
// 原图：figures/fig13.8.png（889×561）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 889
#let H = 561
#let k = kit(W, H, wcm: 12.5)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 12.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let blue = rgb("#00008b")
#let gridc = rgb("#909090")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 绘图区：q ∈ [0,6] 对应 x 110..855；y ∈ [0,2] 对应 y 470..50
  let X(q) = 110 + q * (855 - 110) / 6
  let Y(y) = 470 - y * (470 - 50) / 2

  // 网格
  for i in range(0, 7) {
    draw.line(P(X(i), Y(0)), P(X(i), Y(2)), stroke: st(gridc, 0.6pt))
  }
  for i in range(0, 11) {
    draw.line(P(X(0), Y(i * 0.2)), P(X(6), Y(i * 0.2)), stroke: st(gridc, 0.6pt))
  }
  draw.rect(P(X(0), Y(2)), P(X(6), Y(0)), stroke: st(ink, 1.2pt))

  // 刻度标签
  for i in range(0, 7) {
    txt(X(i), 497, if i == 0 { "0.0" } else { str(i) + ".0" }, size: 11pt)
  }
  for i in range(0, 11) {
    txt(85, Y(i * 0.2), if i == 0 { "0.0" } else { str(i * 0.2) }, size: 11pt, anchor: "east")
  }
  txt(480, 528, [$q$ [m³/(s·m)]], size: 13pt, weight: "bold")
  txt(28, Y(1.0), [$y$ [m]], size: 13pt, weight: "bold")
  txt(470, 30, [$H = 2.0$ m], size: 14pt, weight: "bold")

  // 曲线 q = y√(2g(H−y))
  let pts = ()
  for i in range(0, 101) {
    let y = 2.0 * i / 100
    let q = y * calc.sqrt(19.62 * (2.0 - y))
    pts.push(P(X(q), Y(y)))
  }
  draw.line(..pts, stroke: st(blue, 2.2pt))
})
