// =====================================================================
// 图 31.3 —— 能源消费与生产趋势（1985–2018）
// 原图：fig_31_31_3.png（738×513 px）
// 两条折线：Consumption（蓝）、Production（红）；纵轴 0–2.5。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let W0 = 738
#let H0 = 513
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

#let txt(x, y, s, size: 9pt, fill: luma(30), anchor: "center", weight: "regular") = {
  draw.content(P(x, y), text(size: size, fill: fill, weight: weight)[#s], anchor: anchor)
}

#let c-cons = rgb("#1F5FA8")
#let c-prod = rgb("#C0392B")
#let c-axis = rgb("#BFBFBF")

// 绘图区：x=62..718，y=18（2.5）..455（0）
#let xl = 62
#let xr = 718
#let ytop = 18
#let ybot = 455
#let yy(v) = ybot - v * (ybot - ytop) / 2.5
#let xof(yr) = xl + (yr - 1985) * (xr - xl) / (2018 - 1985)

// 数据（1985–2018，逐年）
#let cons = (
  0.45,0.47,0.50,0.52,0.55,0.58,0.60,0.63,0.67,0.68,0.68,0.68,0.67,0.69,0.71,0.72,
  0.75,0.80,0.90,1.05,1.30,1.45,1.58,1.63,1.68,1.80,1.90,1.94,1.98,1.95,1.91,1.89,1.90,1.93,
)
#let prod = (
  0.44,0.46,0.49,0.52,0.54,0.56,0.57,0.60,0.64,0.68,0.70,0.69,0.67,0.69,0.72,0.73,
  0.75,0.78,0.88,1.02,1.22,1.35,1.44,1.50,1.53,1.85,1.87,1.90,1.88,1.85,1.70,1.72,1.80,1.85,
)

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 轴与网格
  draw.line(P(xl, ytop), P(xl, ybot), stroke: (paint: c-axis, thickness: 0.8pt))
  draw.line(P(xl, ybot), P(xr + 20, ybot), stroke: (paint: c-axis, thickness: 0.8pt))
  for k in range(6) {
    let v = k * 0.5
    draw.line(P(xl, yy(v)), P(xr, yy(v)), stroke: (paint: rgb("#E8E8E8"), thickness: 0.5pt))
    txt(xl - 10, yy(v), str(v), size: 9.5pt, anchor: "east")
  }
  for yr in (1985, 1990, 1995, 2000, 2005, 2010, 2015) {
    let x = xof(yr)
    draw.line(P(x, ybot), P(x, ybot + 6), stroke: (paint: c-axis, thickness: 0.7pt))
    txt(x, ybot + 22, str(yr), size: 9.5pt)
  }

  // 折线
  let cpts = ()
  let ppts = ()
  for (i, yr) in range(1985, 2019).enumerate() {
    cpts.push(P(xof(yr), yy(cons.at(i))))
    ppts.push(P(xof(yr), yy(prod.at(i))))
  }
  draw.line(..cpts, stroke: (paint: c-cons, thickness: 2.4pt))
  draw.line(..ppts, stroke: (paint: c-prod, thickness: 2.4pt))

  // 顶部图例
  draw.line(P(180, 58), P(250, 58), stroke: (paint: c-cons, thickness: 2.8pt))
  txt(256, 58, "消费", size: 11pt, anchor: "west")
  draw.line(P(405, 58), P(475, 58), stroke: (paint: c-prod, thickness: 2.8pt))
  txt(481, 58, "生产", size: 11pt, anchor: "west")
})
