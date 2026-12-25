// =====================================================================
// 图 36.14 —— 工业/建筑部门终端能源消费结构（1971–2018，Mtoe）
// 原图：fig_36_36_14.png（758×527 px）
// 堆叠面积：Coal、Oil、Gas、Nuclear、Hydro、Other renewables/Waste；
// 纵轴 0–700 Mtoe。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 758
#let H0 = 527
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

// 绘图区：x=58..750，y=10（700）..420（0）
#let xl = 58
#let xr = 726
#let ytop = 10
#let ybot = 420
#let yy(v) = ybot - v * (ybot - ytop) / 700
#let xof(yr) = xl + (yr - 1971) * (xr - xl) / (2018 - 1971)

#let yrs = (1971, 1973, 1975, 1977, 1980, 1985, 1990, 1995, 2000, 2005, 2007, 2009, 2010, 2014, 2016, 2018)
#let layers = (
  (320, 340, 320, 355, 370, 375, 405, 395, 395, 400, 395, 365, 355, 360, 345, 315),
  (378, 382, 365, 385, 400, 430, 460, 450, 450, 455, 445, 415, 405, 415, 400, 370),
  (410, 414, 400, 415, 440, 475, 505, 500, 500, 510, 500, 468, 460, 470, 450, 420),
  (420, 424, 410, 425, 450, 490, 560, 545, 540, 555, 565, 535, 525, 545, 520, 470),
  (426, 430, 416, 431, 456, 496, 568, 552, 548, 565, 575, 545, 535, 555, 528, 478),
  (445, 455, 470, 455, 475, 520, 570, 550, 555, 575, 590, 590, 585, 620, 600, 590),
)

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  for k in range(8) {
    let v = k * 100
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
    txt(xof(yr), 445, str(yr), size: 9pt)
  }

  // 底部图例
  let leg = (
    ("煤炭", c-coal), ("石油", c-oil), ("天然气", c-gas), ("核能", c-nuc),
    ("水电", c-hyd), ("其他可再生能源/废弃物", c-oth),
  )
  let xpos = (28, 78, 124, 182, 258, 318)
  for (i, (name, col)) in leg.enumerate() {
    draw.rect(P(xpos.at(i), 496), P(xpos.at(i) + 12, 508), fill: col, stroke: none)
    txt(xpos.at(i) + 16, 502, name, size: 8.6pt, anchor: "west")
  }
})
