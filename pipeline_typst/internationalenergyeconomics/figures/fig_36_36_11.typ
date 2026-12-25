// =====================================================================
// 图 36.11 —— 发电用能源结构（1971–2018p，TWh）与 1973/2018 结构对比
// 原图：fig_36_36_11.png（880×546 px）
// 左：六类燃料堆叠面积，纵轴 0–300；右：1973 与 2018p 的 100% 堆叠柱；
// 类别（自下而上）：Coal、Oil、Gas、Nuclear、Hydro/Other¹、Biofuels/Waste。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 880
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

// 左图绘图区：x=58..582，y=12..438
#let xl = 58
#let xr = 572
#let ytop = 12
#let ybot = 438
#let yy(v) = ybot - v * (ybot - ytop) / 300
#let xof(yr) = xl + (yr - 1971) * (xr - xl) / (2018 - 1971)

// 年份节点与各层累计上界（TWh）
#let yrs = (1971, 1973, 1975, 1977, 1980, 1983, 1985, 1988, 1990, 1993, 1995, 1998, 2000, 2003, 2005, 2008, 2010, 2013, 2015, 2018)
#let layers = (
  (33, 30, 27, 25, 33, 27, 22, 20, 18, 15, 15, 14, 13, 13, 13, 12, 11, 11, 10, 9),
  (142, 150, 130, 160, 150, 140, 110, 103, 105, 98, 100, 100, 100, 100, 100, 92, 85, 85, 82, 78),
  (158, 168, 150, 180, 168, 165, 140, 130, 138, 122, 125, 130, 140, 148, 150, 135, 120, 122, 120, 118),
  (160, 170, 154, 185, 175, 175, 160, 155, 165, 172, 195, 215, 225, 232, 235, 220, 208, 210, 213, 208),
  (165, 176, 160, 191, 180, 182, 170, 163, 172, 180, 200, 220, 230, 236, 240, 226, 213, 216, 218, 213),
  (167, 178, 162, 193, 182, 184, 172, 166, 176, 184, 204, 226, 235, 242, 247, 234, 235, 240, 244, 240),
)

// 右图柱：1973 与 2018p 百分比（自下而上同序）
#let rdata = (
  (1973, (16.0, 69.0, 9.0, 1.0, 2.5, 2.5)),
  (2018, (3.5, 30.5, 12.0, 46.0, 3.0, 5.0)),
)
#let ry0 = 438
#let ry1 = 12
#let ry(v) = ry0 - v * (ry0 - ry1) / 100
#let rcenters = (665, 760)
#let rbw = 48

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // ============ 左图 ============
  for k in range(7) {
    let v = k * 50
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
  for yr in (1971, 1980, 1990, 2000, 2010, 2018) {
    txt(xof(yr), 462, if yr == 2018 { "2018p" } else { str(yr) }, size: 8.8pt)
  }

  // ============ 右图：100% 堆叠柱 ============
  for k in range(11) {
    let v = k * 10
    draw.line(P(610, ry(v)), P(825, ry(v)), stroke: (paint: rgb("#D0D0D0"), thickness: 0.5pt))
    txt(596, ry(v), str(v) + "%", size: 9pt, anchor: "east")
  }
  for (i, (yr, vals)) in rdata.enumerate() {
    let cx = rcenters.at(i)
    let acc = 0
    for (j, v) in vals.enumerate() {
      draw.rect(P(cx - rbw / 2, ry(acc + v)), P(cx + rbw / 2, ry(acc)), fill: cols.at(j), stroke: none)
      acc += v
    }
    txt(cx, 462, if yr == 2018 { "2018p" } else { str(yr) }, size: 9pt)
  }

  // 底部图例
  let leg = (
    ("煤炭", c-coal), ("石油", c-oil), ("天然气", c-gas), ("核能", c-nuc),
    ("水电/其他¹", c-hyd), ("生物燃料/废弃物", c-bio),
  )
  for (i, (name, col)) in leg.enumerate() {
    let lx = 20 + i * 72
    if i >= 3 { lx = 20 + (i - 3) * 110 + 0 }
    // 按原图均匀摆放
    let xpositions = (18, 92, 158, 242, 332, 488)
    let lx2 = xpositions.at(i)
    draw.rect(P(lx2, 505), P(lx2 + 12, 517), fill: col, stroke: none)
    txt(lx2 + 16, 511, name, size: 8.6pt, anchor: "west")
  }
})
