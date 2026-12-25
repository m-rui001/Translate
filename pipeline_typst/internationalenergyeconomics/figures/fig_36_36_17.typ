// =====================================================================
// 图 36.17 —— 农业/渔业等部门能源消费结构（1971–2018，Mtoe）
// 原图：fig_36_36_17.png（757×544 px）
// 堆叠面积：Coal、Oil、Gas、Hydro、Other renewables/Waste；纵轴 0–180。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 757
#let H0 = 544
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "en")

#let txt(x, y, s, size: 8.5pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}

#let c-coal = rgb("#C55A11")
#let c-oil = rgb("#1F4E79")
#let c-gas = rgb("#29B6D8")
#let c-hyd = rgb("#7E1E5A")
#let c-oth = rgb("#A6A6A6")
#let cols = (c-coal, c-oil, c-gas, c-hyd, c-oth)

// 绘图区：x=56..748，y=10（180）..455（0）
#let xl = 56
#let xr = 724
#let ytop = 10
#let ybot = 455
#let yy(v) = ybot - v * (ybot - ytop) / 180
#let xof(yr) = xl + (yr - 1971) * (xr - xl) / (2018 - 1971)

#let yrs = (1971, 1975, 1980, 1985, 1988, 1990, 1993, 1995, 2000, 2005, 2006, 2007, 2008, 2009, 2010, 2011, 2012, 2013, 2014, 2015, 2016, 2017, 2018)
#let layers = (
  (66, 95, 117, 133, 140, 130, 128, 137, 138, 148, 148, 148, 150, 142, 142, 142, 142, 142, 138, 133, 133, 133, 132),
  (70, 99, 120, 136, 143, 133, 131, 140, 141, 151, 151, 151, 154, 145, 146, 146, 146, 146, 141, 137, 137, 137, 136),
  (71, 100, 121, 137, 144, 134, 132, 141, 142, 152, 152, 152, 155, 146, 147, 147, 147, 147, 142, 138, 138, 138, 137),
  (72, 101, 122, 138, 145, 135, 133, 142, 143, 153, 153, 153, 156, 147, 148, 148, 148, 148, 143, 142, 145, 146, 148),
  (72, 101, 122, 138, 145, 135, 133, 142, 143, 153, 154, 156, 160, 151, 152, 158, 165, 163, 158, 155, 168, 168, 178),
)

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  for k in range(10) {
    let v = k * 20
    draw.line(P(xl, yy(v)), P(xr, yy(v)), stroke: (paint: rgb("#D0D0D0"), thickness: 0.5pt))
    txt(xl - 10, yy(v), str(v), size: 9.5pt, anchor: "east")
  }
  draw.line(P(xl, ytop), P(xl, ybot), stroke: (paint: luma(50), thickness: 1pt))
  draw.line(P(xl, ybot), P(xr, ybot), stroke: (paint: luma(50), thickness: 1pt))

  let lower = yrs.map(_ => 0)
  for (li, upper) in layers.enumerate() {
    let pts = ()
    for (i, yr) in yrs.enumerate() { pts.push(P(xof(yr), yy(upper.at(i)))) }
    for (i, yr) in yrs.enumerate().rev() { pts.push(P(xof(yr), yy(lower.at(i)))) }
    draw.line(..pts, close: true, fill: cols.at(li), stroke: none)
    lower = upper
  }
  for yr in (1971, 1975, 1980, 1985, 1990, 1995, 2000, 2005, 2010, 2018) {
    txt(xof(yr), 482, str(yr), size: 9pt)
  }

  // 底部图例
  let leg = (("煤炭", c-coal, 40), ("石油", c-oil, 110), ("天然气", c-gas, 162), ("水电", c-hyd, 232), ("其他可再生能源/废弃物", c-oth, 306))
  for (name, col, lx) in leg {
    draw.rect(P(lx, 518), P(lx + 12, 530), fill: col, stroke: none)
    txt(lx + 16, 524, name, size: 8.6pt, anchor: "west")
  }
})
