// =====================================================================
// 图 36.7 —— 区域发电能源结构（1971–2018p，TWh）与 1973/2018 对比
// 原图：fig_36_36_7.png（877×550 px）
// 左：堆叠面积（Coal、Oil、Gas、Nuclear、Hydro/Other¹、Biofuels/Waste），
//     纵轴 0–250；右：1973 与 2018p 的 100% 堆叠柱。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 877
#let H0 = 550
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

// 左图绘图区：x=48..660，y=10..438
#let xl = 48
#let xr = 660
#let ytop = 10
#let ybot = 438
#let yy(v) = ybot - v * (ybot - ytop) / 250
#let xof(yr) = xl + (yr - 1971) * (xr - xl) / (2018 - 1971)

#let yrs = (1971, 1975, 1978, 1980, 1983, 1985, 1988, 1990, 1992, 1995, 1998, 2000, 2003, 2005, 2008, 2010, 2012, 2014, 2016, 2018)
#let layers = (
  (78, 68, 70, 68, 58, 66, 62, 65, 58, 45, 38, 37, 40, 40, 35, 30, 30, 37, 25, 15),
  (178, 158, 152, 162, 140, 132, 142, 142, 130, 118, 110, 112, 112, 112, 105, 96, 98, 95, 73, 75),
  (200, 188, 182, 190, 178, 185, 182, 188, 188, 194, 190, 196, 194, 192, 188, 168, 163, 160, 138, 142),
  (210, 195, 215, 198, 190, 198, 208, 208, 205, 218, 215, 208, 212, 212, 202, 185, 178, 172, 152, 146),
  (212, 197, 217, 200, 192, 200, 210, 210, 207, 220, 218, 211, 215, 215, 205, 190, 183, 177, 157, 158),
  (214, 198, 220, 204, 194, 202, 212, 212, 209, 222, 220, 213, 217, 218, 208, 192, 185, 180, 168, 172),
)

// 右图 100% 柱
#let rdata = (
  (1973, (35, 50, 10, 3, 1, 1)),
  (2018, (5, 35, 38, 11, 5, 6)),
)
#let ry0 = 438
#let ry1 = 10
#let ry(v) = ry0 - v * (ry0 - ry1) / 100
#let rcenters = (720, 825)
#let rbw = 48

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // ============ 左图 ============
  for k in range(6) {
    let v = k * 50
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

  // ============ 右图 ============
  for k in range(11) {
    let v = k * 10
    draw.line(P(675, ry(v)), P(870, ry(v)), stroke: (paint: rgb("#D0D0D0"), thickness: 0.5pt))
    txt(665, ry(v), str(v) + "%", size: 9pt, anchor: "east")
  }
  draw.rect(P(675, ry1), P(870, ry0), fill: none, stroke: (paint: black, thickness: 1.4pt))
  for (i, (yr, vals)) in rdata.enumerate() {
    let cx = rcenters.at(i)
    let acc = 0
    for (j, v) in vals.enumerate() {
      draw.rect(P(cx - rbw / 2, ry(acc + v)), P(cx + rbw / 2, ry(acc)), fill: cols.at(j), stroke: none)
      acc += v
    }
    txt(cx, 465, if yr == 2018 { "2018p" } else { str(yr) }, size: 9pt)
  }

  // 底部图例
  let leg = (("煤炭", c-coal, 20), ("石油", c-oil, 86), ("天然气", c-gas, 142), ("核能", c-nuc, 204), ("水电/其他¹", c-hyd, 275), ("生物燃料/废弃物", c-bio, 415))
  for (name, col, lx) in leg {
    draw.rect(P(lx, 505), P(lx + 13, 517), fill: col, stroke: none)
    txt(lx + 18, 511, name, size: 9pt, anchor: "west")
  }
})
