// =====================================================================
// 图 36.16 —— 建筑/供热部门能源结构（1971–2018p，Mtoe）与 1973/2018 对比
// 原图：fig_36_36_16.png（881×550 px）
// 左：堆叠面积（Coal、Oil、Gas、Hydro/Other¹、Biofuels/Waste），纵轴 0–140；
// 右：1973 与 2018p 的 100% 堆叠柱。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 881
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
#let c-hyd = rgb("#7E1E5A")
#let c-bio = rgb("#548235")
#let cols = (c-coal, c-oil, c-gas, c-hyd, c-bio)

// 左图绘图区：x=58..672，y=12..455
#let xl = 58
#let xr = 672
#let ytop = 12
#let ybot = 455
#let yy(v) = ybot - v * (ybot - ytop) / 140
#let xof(yr) = xl + (yr - 1971) * (xr - xl) / (2018 - 1971)

#let yrs = (1971, 1975, 1978, 1980, 1982, 1985, 1988, 1990, 1993, 1995, 2000, 2005, 2008, 2010, 2012, 2015, 2018)
#let layers = (
  (70, 88, 100, 92, 102, 96, 105, 78, 70, 73, 58, 58, 56, 51, 54, 50, 51),
  (86, 100, 112, 108, 117, 118, 122, 87, 84, 91, 76, 78, 78, 70, 73, 70, 71),
  (88, 102, 113, 108, 119, 120, 126, 95, 92, 97, 86, 93, 90, 91, 92, 92, 101),
  (89, 103, 114, 109, 120, 121, 127, 96, 93, 98, 87, 94, 91, 92, 93, 93, 102),
  (90, 104, 115, 110, 121, 123, 130, 103, 99, 104, 91, 98, 99, 104, 103, 105, 110),
)

// 右侧 100% 柱
#let rdata = (
  (1973, (80, 12, 3, 1, 4)),
  (2018, (47, 28, 16, 1, 8)),
)
#let ry0 = 455
#let ry1 = 12
#let ry(v) = ry0 - v * (ry0 - ry1) / 100
#let rcenters = (756, 850)
#let rbw = 46

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // ============ 左图 ============
  for k in range(8) {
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
    txt(xof(yr), 482, if yr == 2018 { "2018p" } else { str(yr) }, size: 9pt)
  }

  // ============ 右图 ============
  for k in range(11) {
    let v = k * 10
    draw.line(P(700, ry(v)), P(870, ry(v)), stroke: (paint: rgb("#D0D0D0"), thickness: 0.5pt))
    txt(690, ry(v), if k == 0 { "0%" } else { str(v) + "%" }, size: 9.5pt, anchor: "east")
  }
  for (i, (yr, vals)) in rdata.enumerate() {
    let cx = rcenters.at(i)
    let acc = 0
    for (j, v) in vals.enumerate() {
      draw.rect(P(cx - rbw / 2, ry(acc + v)), P(cx + rbw / 2, ry(acc)), fill: cols.at(j), stroke: none)
      acc += v
    }
    txt(cx, 482, if yr == 2018 { "2018p" } else { str(yr) }, size: 9pt)
  }

  // 底部图例
  let leg = (("煤炭", c-coal, 78), ("石油", c-oil, 172), ("天然气", c-gas, 246), ("水电/其他¹", c-hyd, 318), ("生物燃料/废弃物", c-bio, 500))
  for (name, col, lx) in leg {
    draw.rect(P(lx, 520), P(lx + 14, 532), fill: col, stroke: none)
    txt(lx + 19, 526, name, size: 9pt, anchor: "west")
  }
})
