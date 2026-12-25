// =====================================================================
// 图 7.60 —— 全局变量数量与千行代码（KLOC）的关系（对数坐标）
// 原图：figures/7.60.png（760×772 px）
// 横轴：KLOC（10–50）；纵轴：全局变量（50–250）。
// Vsf tpd（红）、Openssh（绿）、Apache（蓝）散点。
// 顶部文字：Data from Gallaba et al.  [1484]  Github–Local。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 760
#set page(width: W*1cm, height: 772 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let RD = rgb("#D02020")
#let GR = rgb("#30A020")
#let BL = rgb("#2020D0")

#context canvas({
  draw.rect(P(0, 0), P(760, 772), fill: white, stroke: none)
  let (x0, y0, x1, y1) = (90, 50, 680, 590)
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.1pt + K)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.1pt + K)
  for (i, t) in ("10", "20", "50").enumerate() {
    let x = x0 + i * (x1 - x0) / 2
    draw.line(P(x, y1), P(x, y1 + 6), stroke: 1pt + K)
    draw.content(P(x, y1 + 24), [#t], anchor: "center")
  }
  for (i, t) in ("50", "100", "150", "200", "250").enumerate() {
    let y = y1 - i * (y1 - y0) / 4
    draw.line(P(x0 - 6, y), P(x0, y), stroke: 1pt + K)
    draw.content(P(x0 - 10, y), [#t], anchor: "east")
  }
  draw.content(P(385, 690), [KLOC], anchor: "center")
  draw.content(P(34, 315), text(rotate(-90deg, reflow: true)[全局变量]), anchor: "center")
  // 三组近似数据点
  let groups = (
    (RD, ((10, 140), (11, 160), (14, 206), (16, 225), (12, 50), (13, 145))),
    (GR, ((10, 50), (21, 100), (47, 140), (48, 200), (50, 235), (52, 225), (53, 260))),
    (BL, ((45, 190), (46, 200), (51, 175), (53, 200), (56, 180), (59, 125))),
  )
  let X(k) = x0 + (calc.ln(calc.max(1, k / 10)) / calc.ln(5)) * (x1 - x0)
  let Y(v) = y1 - (calc.ln(v / 50) / calc.ln(5)) * (y1 - y0)
  for (col, pts) in groups {
    for (k, v) in pts {
      let px = X(k); let py = Y(v)
      draw.line(P(px - 6, py), P(px + 6, py), stroke: 1.2pt + col)
      draw.line(P(px, py - 6), P(px, py + 6), stroke: 1.2pt + col)
    }
  }
  for (k, lab) in ("Vsftpd", "Openssh", "Apache").enumerate() {
    let ly = 70 + k * 30
    draw.rect(P(100, ly - 12), P(120, ly + 4), fill: (RD, GR, BL).at(k), stroke: 0.6pt + K)
    draw.content(P(126, ly - 4), text(size: 8pt)[#lab], anchor: "west")
  }
  draw.content(P(290, 25), text(size: 8pt)[Data from Gallaba et al.], anchor: "west")
  draw.content(P(510, 25), text(size: 10pt, fill: rgb("#D020A0"))[Github–Local], anchor: "west")
})
