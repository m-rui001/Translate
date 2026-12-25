// =====================================================================
// 图 34  1880 年以来全球海洋累积海平面变化
// 原图：pipeline_typst/molecularecology/figures/fig34_sea_level.jpg（900×506 px）
// 蓝色实线 = 长期验潮仪测量（含浅蓝不确定带）；绿色虚线 = 1993 年以来的卫星测量。
// 左轴单位 mm，右轴单位英寸（0″–10″）。
// =====================================================================
#import "../figkit.typ": *

#let W = 13
#let u = W / 900
#let H = 506 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

// 坐标换算：1880–2020 映射到 x=78..822；0–254 mm 映射到 y=383..95
#let X(year) = 78 + (year - 1880) * (822 - 78) / 140
#let Y(mm) = 383 - mm * (383 - 95) / 254

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(900, 506), fill: white, stroke: none)

  // 标题（绘图区左上方两行）
  tx(P(330, 78), "Global average", size: 15pt)
  tx(P(330, 108), "sea level rise", size: 15pt)

  // 网格与刻度：每 25 mm 细虚线，只标 0/127/254
  for k in range(11) {
    let mm = k * 25.4
    ln(P(X(1880), Y(mm)), P(X(2020), Y(mm)), thick: 0.4pt, fill: rgb("#e5e5e5"), dash: "dashed")
  }
  for mm in (0, 127, 254) {
    tx(P(X(1880) - 12, Y(mm)), str(mm), size: 12pt, anchor: "east")
  }
  tx(P(32, 92), "mm", size: 10pt)
  // 右轴英寸
  for inch in (0, 5, 10) {
    tx(P(835, Y(inch * 25.4)), str(inch) + "″", size: 12pt, anchor: "west")
  }
  // 年份竖直网格线
  for k in range(15) {
    let yr = 1880 + k * 10
    ln(P(X(yr), 383), P(X(yr), 80), thick: 0.4pt, fill: rgb("#e5e5e5"))
  }
  // 年份刻度
  for k in range(8) {
    let yr = 1880 + k * 20
    ln(P(X(yr), 383), P(X(yr), 392), thick: 0.6pt)
    tx(P(X(yr), 405), str(yr), size: 9pt)
  }

  // 蓝色验潮仪曲线（每年近似值）
  let tide = (
    (1880, -3), (1884, 4), (1888, 0), (1892, 2), (1896, 8), (1900, 12), (1904, 25),
    (1908, 22), (1912, 27), (1916, 30), (1920, 28), (1924, 35), (1928, 40), (1932, 48),
    (1936, 52), (1940, 55), (1944, 62), (1948, 68), (1952, 72), (1956, 80), (1960, 85),
    (1964, 95), (1968, 102), (1972, 112), (1976, 130), (1980, 140), (1984, 148), (1988, 157),
    (1992, 166), (1996, 175), (2000, 185), (2004, 195), (2008, 208), (2012, 228), (2013, 230),
  )
  // 浅蓝不确定带（±18 mm）
  let upper = ()
  let lower = ()
  for (yr, v) in tide {
    upper.push(P(X(yr), Y(v + 18)))
    lower.push(P(X(yr), Y(v - 18)))
  }
  let band = upper + lower.rev()
  poly(band, area: rgb("#cfe0f4").transparentize(20%), fill: none, close: true)

  let pts = ()
  for (yr, v) in tide {
    pts.push(P(X(yr), Y(v)))
  }
  draw.line(..pts, stroke: (paint: rgb("#2b6cb0"), thickness: 1.6pt))

  // 绿色卫星曲线（1993–2020）
  let sat = (
    (1993, 176), (1995, 181), (1997, 186), (1999, 190), (2001, 195), (2003, 200), (2005, 205),
    (2007, 209), (2009, 214), (2011, 218), (2013, 222), (2015, 226), (2017, 230), (2019, 234), (2020, 236),
  )
  let spts = ()
  for (yr, v) in sat {
    spts.push(P(X(yr), Y(v)))
  }
  draw.line(..spts, stroke: (paint: rgb("#2f9e44"), thickness: 1.6pt, dash: "dashed"))

  // 图例（直接标在曲线旁）
  tx(P(X(1944), Y(62)), "Tide gauges", size: 13pt, fill: rgb("#2b6cb0"))
  tx(P(X(2000), Y(152)), "Satellite", size: 13pt, fill: rgb("#2f9e44"))
  // 底部来源
  tx(P(78, 480), "Source: NASA; NOAA; CSIRO", size: 6.5pt, fill: rgb("#777777"), anchor: "west")
})
