// =====================================================================
// 图 36.10 —— 全球一次能源供应结构（1971–2018，Mtoe）
// 原图：fig_36_36_10.png（758×534 px）
// 堆叠面积（自下而上）：Coal、Oil、Gas、Nuclear、Hydro、
// Other renewables/Wasteᵃ。纵轴 0–350 Mtoe。
// 数值按原图各层边界量取近似（关键年份）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 758
#let H0 = 534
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
#let c-oth = rgb("#A6A6A6")
#let cols = (c-coal, c-oil, c-gas, c-nuc, c-hyd, c-oth)

// 绘图区：x=58..750，y=10（350）..420（0）
#let xl = 58
#let xr = 726
#let ytop = 10
#let ybot = 420
#let yy(v) = ybot - v * (ybot - ytop) / 350
#let xof(yr) = xl + (yr - 1971) * (xr - xl) / (2018 - 1971)

// 累计边界（自下而上 6 层，单位 Mtoe）；年份节点
#let yrs = (1971, 1973, 1975, 1977, 1980, 1982, 1984, 1986, 1988, 1990, 1992, 1995, 1998, 2000, 2002, 2005, 2007, 2008, 2010, 2011, 2012, 2014, 2015, 2016, 2018)
// 各层累计上边界
#let layers = (
  // Coal 上界
  (4, 6, 8, 12, 22, 26, 30, 30, 30, 34, 32, 23, 24, 28, 30, 42, 48, 46, 48, 46, 45, 46, 44, 43, 40),
  // Oil 上界（含 Coal）
  (78, 82, 96, 102, 118, 112, 115, 118, 120, 135, 132, 140, 142, 155, 158, 168, 172, 168, 90, 92, 88, 78, 72, 68, 45),
  // Gas 上界
  (82, 86, 102, 108, 127, 122, 130, 133, 136, 175, 170, 195, 205, 220, 228, 248, 255, 253, 210, 207, 205, 195, 165, 172, 185),
  // Nuclear 上界
  (82, 86, 102, 108, 128, 123, 136, 138, 140, 178, 172, 197, 207, 222, 230, 251, 258, 256, 215, 211, 210, 205, 175, 182, 188),
  // Hydro 上界
  (118, 122, 143, 150, 150, 155, 165, 175, 180, 205, 200, 225, 238, 250, 260, 280, 292, 295, 265, 262, 260, 252, 215, 222, 222),
  // Other renewables 上界
  (120, 124, 145, 152, 153, 158, 168, 178, 183, 208, 203, 228, 241, 253, 263, 285, 305, 312, 302, 298, 287, 283, 280, 282, 295),
)

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 网格与 y 轴刻度 0..350（步长 50）
  for k in range(8) {
    let v = k * 50
    draw.line(P(xl, yy(v)), P(xr, yy(v)), stroke: (paint: rgb("#D0D0D0"), thickness: 0.5pt))
    txt(xl - 10, yy(v), str(v), size: 9.5pt, anchor: "east")
  }
  draw.line(P(xl, ytop), P(xl, ybot), stroke: (paint: luma(60), thickness: 1pt))
  draw.line(P(xl, ybot), P(xr, ybot), stroke: (paint: luma(60), thickness: 1pt))

  // 堆叠面积
  let lower = yrs.map(_ => 0)
  for (li, upper) in layers.enumerate() {
    let pts = ()
    for (i, yr) in yrs.enumerate() {
      pts.push(P(xof(yr), yy(upper.at(i))))
    }
    for (i, yr) in yrs.enumerate().rev() {
      pts.push(P(xof(yr), yy(lower.at(i))))
    }
    draw.line(..pts, close: true, fill: cols.at(li), stroke: none)
    lower = upper
  }

  // x 轴年份
  let xlabs = (1971, 1975, 1980, 1985, 1990, 1995, 2000, 2005, 2010, 2018)
  for yr in xlabs {
    txt(xof(yr), 446, str(yr), size: 9.5pt)
  }

  // 底部图例
  let leg = (
    ("煤炭", c-coal), ("石油", c-oil), ("天然气", c-gas),
    ("核能", c-nuc), ("水电", c-hyd), ("其他可再生能源/废弃物ᵃ", c-oth),
  )
  let lx = 28
  for (i, (name, col)) in leg.enumerate() {
    let xoff = if i == 0 { 0 } else if i == 1 { 62 } else if i == 2 { 118 } else if i == 3 { 178 } else if i == 4 { 250 } else { 318 }
    draw.rect(P(lx + xoff, 502), P(lx + xoff + 12, 514), fill: col, stroke: none)
    txt(lx + xoff + 16, 508, name, size: 9pt, anchor: "west")
  }
})
