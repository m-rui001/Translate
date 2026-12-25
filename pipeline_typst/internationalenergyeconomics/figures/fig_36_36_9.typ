// =====================================================================
// 图 36.9 —— 区域发电能源结构（1971–2018p，TWh）与 1973/2018 对比
// 原图：fig_36_36_9.png（883×546 px）
// 左：堆叠面积（Coal、Oil、Gas、Nuclear、Hydro/Other¹、Biofuels/Waste），
//     纵轴 0–200；右：1973 与 2018p 的 100% 堆叠柱。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 883
#let H0 = 546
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
#let c-nuc = rgb("#FFC000")
#let c-hyd = rgb("#7E1E5A")
#let c-bio = rgb("#548235")
#let cols = (c-coal, c-oil, c-gas, c-nuc, c-hyd, c-bio)

#let xl = 48
#let xr = 660
#let ytop = 10
#let ybot = 438
#let yy(v) = ybot - v * (ybot - ytop) / 200
#let xof(yr) = xl + (yr - 1971) * (xr - xl) / (2018 - 1971)

#let yrs = (1971, 1975, 1978, 1980, 1983, 1985, 1988, 1990, 1995, 1998, 2000, 2003, 2005, 2008, 2010, 2012, 2014, 2016, 2018)
#let layers = (
  (8, 8, 9, 10, 10, 11, 11, 12, 11, 12, 12, 13, 14, 13, 13, 12, 12, 12, 9),
  (92, 92, 98, 92, 96, 90, 94, 94, 98, 100, 98, 98, 92, 72, 65, 68, 63, 65, 60),
  (102, 112, 120, 122, 124, 122, 128, 136, 145, 155, 158, 162, 164, 148, 144, 142, 132, 135, 122),
  (102, 112, 120, 122, 124, 120, 128, 136, 145, 155, 158, 162, 166, 152, 148, 146, 138, 142, 128),
  (106, 116, 124, 126, 128, 128, 132, 140, 150, 160, 164, 168, 172, 158, 154, 150, 142, 145, 134),
  (108, 118, 127, 130, 132, 131, 136, 144, 154, 164, 168, 172, 180, 172, 160, 165, 145, 152, 148),
)

#let rdata = (
  (1973, (5, 77, 11, 0, 5, 2)),
  (2018, (4, 36, 40, 0, 9, 11)),
)
#let ry0 = 438
#let ry1 = 10
#let ry(v) = ry0 - v * (ry0 - ry1) / 100
#let rcenters = (725, 830)
#let rbw = 48

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  for k in range(11) {
    let v = k * 20
    draw.line(P(xl, yy(v)), P(xr, yy(v)), stroke: (paint: rgb("#D0D0D0"), thickness: 0.5pt))
    txt(xl - 10, yy(v), str(v), size: 9.5pt, anchor: "east")
  }
  draw.rect(P(xl, ytop), P(xr, ybot), fill: none, stroke: (paint: black, thickness: 1.4pt))

  let lower = yrs.map(_ => 0)
  for (li, upper) in layers.enumerate() {
    let pts = ()
    for (i, yr) in yrs.enumerate() { pts.push(P(xof(yr), yy(upper.at(i)))) }
    for (i, yr) in yrs.enumerate().rev() { pts.push(P(xof(yr), yy(lower.at(i)))) }
    draw.line(..pts, close: true, fill: cols.at(li), stroke: none)
    lower = upper
  }
  for yr in (1971, 1975, 1980, 1985, 1990, 1995, 2000, 2005, 2010, 2018) {
    txt(xof(yr), 465, if yr == 2018 { "2018p" } else { str(yr) }, size: 9pt)
  }

  for k in range(11) {
    let v = k * 10
    draw.line(P(675, ry(v)), P(872, ry(v)), stroke: (paint: rgb("#D0D0D0"), thickness: 0.5pt))
    txt(665, ry(v), str(v) + "%", size: 9pt, anchor: "east")
  }
  draw.rect(P(675, ry1), P(872, ry0), fill: none, stroke: (paint: black, thickness: 1.4pt))
  for (i, (yr, vals)) in rdata.enumerate() {
    let cx = rcenters.at(i)
    let acc = 0
    for (j, v) in vals.enumerate() {
      draw.rect(P(cx - rbw / 2, ry(acc + v)), P(cx + rbw / 2, ry(acc)), fill: cols.at(j), stroke: none)
      acc += v
    }
    txt(cx, 465, if yr == 2018 { "2018p" } else { str(yr) }, size: 9pt)
  }

  let leg = (("煤炭", c-coal, 20), ("石油", c-oil, 86), ("天然气", c-gas, 142), ("核能", c-nuc, 204), ("水电/其他¹", c-hyd, 275), ("生物燃料/废弃物", c-bio, 415))
  for (name, col, lx) in leg {
    draw.rect(P(lx, 505), P(lx + 13, 517), fill: col, stroke: none)
    txt(lx + 18, 511, name, size: 9pt, anchor: "west")
  }
})
