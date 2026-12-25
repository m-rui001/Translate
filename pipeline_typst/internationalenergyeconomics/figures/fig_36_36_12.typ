// =====================================================================
// 图 36.12 —— 电力部门能源消费结构（1971–2018，Mtoe）
// 原图：fig_36_36_12.png（755×523 px）
// 堆叠面积：Coal、Oil、Gas、Nuclear、Hydro、Other renewables/Waste；
// 纵轴 0–600 Mtoe。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 755
#let H0 = 523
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

// 绘图区：x=58..748，y=10（600）..420（0）
#let xl = 58
#let xr = 724
#let ytop = 10
#let ybot = 420
#let yy(v) = ybot - v * (ybot - ytop) / 600
#let xof(yr) = xl + (yr - 1971) * (xr - xl) / (2018 - 1971)

#let yrs = (1971, 1973, 1975, 1977, 1980, 1983, 1985, 1988, 1990, 1993, 1995, 1997, 2000, 2003, 2005, 2007, 2008, 2009, 2010, 2013, 2015, 2018)
#let layers = (
  (35, 40, 45, 50, 55, 45, 40, 35, 32, 30, 28, 27, 25, 24, 22, 20, 18, 15, 22, 20, 25, 20),
  (100, 105, 110, 125, 110, 95, 75, 50, 48, 40, 42, 55, 40, 37, 35, 35, 35, 35, 38, 32, 40, 50),
  (112, 118, 115, 130, 125, 118, 95, 55, 62, 65, 75, 80, 72, 75, 75, 74, 75, 78, 70, 65, 60, 72),
  (135, 140, 140, 145, 140, 138, 165, 200, 280, 320, 370, 400, 420, 435, 500, 512, 505, 490, 495, 485, 465, 465),
  (150, 155, 160, 170, 165, 168, 195, 230, 315, 375, 420, 440, 460, 478, 530, 545, 538, 525, 535, 525, 515, 510),
  (152, 158, 163, 173, 168, 170, 198, 233, 318, 378, 425, 442, 465, 482, 540, 562, 552, 558, 568, 578, 576, 582),
)

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  for k in range(7) {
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
    txt(xof(yr), 444, str(yr), size: 9pt)
  }

  // 底部图例
  let leg = (
    ("煤炭", c-coal), ("石油", c-oil), ("天然气", c-gas), ("核能", c-nuc),
    ("水电", c-hyd), ("其他可再生能源/废弃物", c-oth),
  )
  let xpos = (28, 78, 124, 182, 258, 318)
  for (i, (name, col)) in leg.enumerate() {
    draw.rect(P(xpos.at(i), 492), P(xpos.at(i) + 12, 504), fill: col, stroke: none)
    txt(xpos.at(i) + 16, 498, name, size: 8.6pt, anchor: "west")
  }
})
