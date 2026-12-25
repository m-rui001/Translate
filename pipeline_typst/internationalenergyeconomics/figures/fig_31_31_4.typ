// =====================================================================
// 图 31.4 —— 能源需求与供给（1980–2018）
// 原图：fig_31_31_4.png（880×516 px）
// Demand（蓝）与 Supply（红）两条折线；纵轴 0–16（步长 2）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 880
#let H0 = 516
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

#let txt(x, y, s, size: 9pt, fill: luma(30), anchor: "center", weight: "regular") = {
  draw.content(P(x, y), text(size: size, fill: fill, weight: weight)[#s], anchor: anchor)
}

#let c-dem = rgb("#1F5FA8")
#let c-sup = rgb("#C0392B")
#let c-axis = rgb("#BFBFBF")

// 绘图区：x=58..864，y=18..455
#let xl = 58
#let xr = 864
#let ytop = 18
#let ybot = 455
#let yy(v) = ybot - v * (ybot - ytop) / 16
#let xof(yr) = xl + (yr - 1980) * (xr - xl) / (2019 - 1980)

// 数据（1980–2019）
#let dem = (
  1.70,1.60,1.55,1.60,1.70,1.80,1.90,2.00,2.10,2.20,2.30,2.30,2.50,2.70,2.90,3.10,
  3.40,3.90,4.10,4.40,4.70,4.80,5.00,5.30,6.00,6.80,6.90,7.20,7.80,7.90,8.10,9.50,
  9.70,10.0,10.4,10.8,11.2,12.0,12.4,13.5,
)
#let sup = (
  2.20,2.10,2.08,2.10,2.15,2.25,2.45,2.55,2.65,2.75,2.80,2.82,2.85,2.88,2.92,2.98,
  3.05,3.12,3.18,3.25,3.30,3.35,3.40,3.45,3.50,3.55,3.60,3.65,3.75,3.85,3.95,4.05,
  4.10,4.12,4.20,4.28,4.20,4.05,3.95,3.80,
)

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  draw.line(P(xl, ytop), P(xl, ybot), stroke: (paint: c-axis, thickness: 0.8pt))
  draw.line(P(xl, ybot), P(xr + 16, ybot), stroke: (paint: c-axis, thickness: 0.8pt))
  for k in range(9) {
    let v = k * 2
    draw.line(P(xl, yy(v)), P(xr, yy(v)), stroke: (paint: rgb("#E8E8E8"), thickness: 0.5pt))
    txt(xl - 10, yy(v), str(v), size: 9.5pt, anchor: "east")
  }
  for yr in (1980, 1985, 1990, 1995, 2000, 2005, 2010, 2015) {
    let x = xof(yr)
    draw.line(P(x, ybot), P(x, ybot + 6), stroke: (paint: c-axis, thickness: 0.7pt))
    txt(x, ybot + 22, str(yr), size: 9.5pt)
  }

  let dpts = ()
  let spts = ()
  for (i, yr) in range(1980, 2020).enumerate() {
    dpts.push(P(xof(yr), yy(dem.at(i))))
    spts.push(P(xof(yr), yy(sup.at(i))))
  }
  draw.line(..dpts, stroke: (paint: c-dem, thickness: 2.4pt))
  draw.line(..spts, stroke: (paint: c-sup, thickness: 2.4pt))

  // 顶部图例
  draw.line(P(285, 58), P(350, 58), stroke: (paint: c-dem, thickness: 2.8pt))
  txt(356, 58, "需求", size: 11pt, anchor: "west")
  draw.line(P(462, 58), P(527, 58), stroke: (paint: c-sup, thickness: 2.8pt))
  txt(533, 58, "供给", size: 11pt, anchor: "west")
})
