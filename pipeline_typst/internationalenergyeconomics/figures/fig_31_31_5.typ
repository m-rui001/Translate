// =====================================================================
// 图 31.5 —— 能源消费与生产指数（1990–2018，1990=100 基准约）
// 原图：fig_31_31_5.png（879×514 px）
// Consumption（蓝）与 Production（红）两条折线；纵轴 0–300（步长 50）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 879
#let H0 = 514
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

// 绘图区：x=62..864，y=16..450
#let xl = 62
#let xr = 850
#let ytop = 16
#let ybot = 450
#let yy(v) = ybot - v * (ybot - ytop) / 300
#let xof(yr) = xl + (yr - 1990) * (xr - xl) / (2018 - 1990)

// 数据点（关键年份，逐年近似）
#let years = (1990, 1991, 1992, 1993, 1994, 1995, 1996, 1997, 1998, 1999, 2000, 2001, 2002, 2003, 2004, 2005, 2006, 2007, 2008, 2009, 2010, 2011, 2012, 2013, 2014, 2015, 2016, 2017, 2018)
#let cons = (
  14, 14, 15, 16, 17, 18, 19, 20, 21, 22, 24, 26, 29, 34, 39, 45, 52, 63, 75, 84, 100,
  135, 152, 170, 186, 193, 202, 225, 270,
)
#let prod = (
  14, 15, 17, 18, 19, 20, 21, 22, 23, 25, 26, 28, 30, 33, 36, 45, 53, 66, 75, 84, 92,
  105, 112, 122, 132, 135, 137, 148, 162,
)

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  draw.line(P(xl, ytop), P(xl, ybot), stroke: (paint: c-axis, thickness: 0.8pt))
  draw.line(P(xl, ybot), P(xr + 12, ybot), stroke: (paint: c-axis, thickness: 0.8pt))
  txt((xl + xr) / 2, ybot + 46, "年份", size: 10pt)
  for k in range(7) {
    let v = k * 50
    draw.line(P(xl, yy(v)), P(xr, yy(v)), stroke: (paint: rgb("#E8E8E8"), thickness: 0.5pt))
    txt(xl - 10, yy(v), str(v), size: 9.5pt, anchor: "east")
  }
  for yr in (1990, 1995, 2000, 2005, 2010, 2015, 2018) {
    let x = xof(yr)
    draw.line(P(x, ybot), P(x, ybot + 6), stroke: (paint: c-axis, thickness: 0.7pt))
    txt(x, ybot + 22, str(yr), size: 9.5pt)
  }

  let cpts = ()
  let ppts = ()
  for (i, yr) in years.enumerate() {
    cpts.push(P(xof(yr), yy(cons.at(i))))
    ppts.push(P(xof(yr), yy(prod.at(i))))
  }
  draw.line(..cpts, stroke: (paint: c-cons, thickness: 2.4pt))
  draw.line(..ppts, stroke: (paint: c-prod, thickness: 2.4pt))

  // 顶部图例
  draw.line(P(240, 58), P(306, 58), stroke: (paint: c-cons, thickness: 2.8pt))
  txt(312, 58, "消费", size: 11pt, anchor: "west")
  draw.line(P(466, 58), P(532, 58), stroke: (paint: c-prod, thickness: 2.8pt))
  txt(538, 58, "生产", size: 11pt, anchor: "west")
})
