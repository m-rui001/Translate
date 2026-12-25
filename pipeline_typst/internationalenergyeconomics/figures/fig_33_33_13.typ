// =====================================================================
// 图 33.13 —— 区域能源强度（MJ/USD2011 PPP）1990–2016
// 原图：fig_33_33_13.png（879×430 px）
// 7 条折线：Northern America and Europe、Central Asia and Southern Asia、
// Sub-Saharan Africa、Arab Region、Latin America and the Caribbean、
// Eastern Asia and South-eastern Asia、Oceania。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 879
#let H0 = 462
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let txt(x, y, s, size: 8pt, fill: luma(30), anchor: "center", weight: "regular") = {
  draw.content(P(x, y), text(size: size, fill: fill, weight: weight)[#s], anchor: anchor)
}

#let c-na = rgb("#2E5A9A")
#let c-ca = rgb("#A6A6A6")
#let c-ssa = rgb("#5B9BD5")
#let c-arab = rgb("#1F3864")
#let c-lac = rgb("#C55A11")
#let c-easia = rgb("#FFC000")
#let c-oce = rgb("#70AD47")

// 绘图区：x=72..860，y=18（12）..330（0）
#let xl = 72
#let xr = 860
#let ytop = 18
#let ybot = 330
#let yy(v) = ybot - v * (ybot - ytop) / 12

#let yrs = (1990, 2000, 2010, 2015, 2016)
// 数据（按五项年份）
#let series = (
  (c-na, (4.0, 4.4, 4.9, 4.8, 4.7)),
  (c-ca, (8.0, 7.0, 6.1, 5.3, 5.0)),
  (c-ssa, (9.8, 10.2, 8.0, 7.2, 7.3)),
  (c-arab, (3.9, 4.1, 5.0, 5.1, 5.1)),
  (c-lac, (4.3, 4.0, 4.0, 3.8, 3.7)),
  (c-easia, (8.5, 7.0, 6.6, 5.7, 5.4)),
  (c-oce, (7.2, 6.6, 5.8, 5.2, 4.8)),
)
#let xpos = (180, 355, 530, 705, 840)

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 网格与 y 轴刻度（0–12，步长 2）
  for k in range(7) {
    let v = k * 2
    draw.line(P(xl, yy(v)), P(xr, yy(v)), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(xl - 10, yy(v), str(v), size: 9.5pt, anchor: "east")
  }
  draw.line(P(xl, ytop), P(xl, ybot), stroke: (paint: rgb("#BFBFBF"), thickness: 0.8pt))
  draw.line(P(xl, ybot), P(xr, ybot), stroke: (paint: rgb("#BFBFBF"), thickness: 0.8pt))

  // 纵轴标题
  let yl = text(size: 9.5pt)[区域能源强度
（兆焦/2011年PPP美元）]
  draw.content(P(26, 174), rotate(-90deg, reflow: true, yl), anchor: "center")

  // 折线
  for (col, vals) in series {
    let pts = ()
    for (i, v) in vals.enumerate() {
      pts.push(P(xpos.at(i), yy(v)))
    }
    draw.line(..pts, stroke: (paint: col, thickness: 2.2pt))
  }
  for (i, yr) in yrs.enumerate() { txt(xpos.at(i), 352, str(yr), size: 9.5pt) }

  // 底部两列图例
  let leg = (
    ("北美与欧洲", c-na, 55, 374),
    ("中亚与南亚", c-ca, 55, 392),
    ("撒哈拉以南非洲", c-ssa, 55, 410),
    ("阿拉伯地区", c-arab, 55, 428),
    ("拉丁美洲与加勒比", c-lac, 420, 374),
    ("东亚与东南亚", c-easia, 420, 392),
    ("大洋洲", c-oce, 420, 410),
  )
  for (name, col, lx, ly) in leg {
    draw.line(P(lx, ly - 4), P(lx + 36, ly - 4), stroke: (paint: col, thickness: 2.4pt))
    txt(lx + 42, ly - 4, name, size: 9.5pt, anchor: "west")
  }
})
