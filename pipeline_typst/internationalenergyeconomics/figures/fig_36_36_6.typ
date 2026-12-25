// =====================================================================
// 图 36.6 —— 石油与天然气生产/消费（1970–2018，双轴，另一区域）
// 原图：fig_36_36_6.png（878×415 px）
// 左轴 Oil (Mt) 0–180；右轴 Natural Gas (bcm) 0–140。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 878
#let H0 = 446
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let txt(x, y, s, size: 8pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}

#let c-oilp = rgb("#2E5A9A")
#let c-oilc = rgb("#ED7D31")
#let c-gasp = rgb("#A6A6A6")
#let c-gasc = rgb("#FFC000")

#let xl = 72
#let xr = 795
#let ytop = 18
#let ybot = 330
#let yyOil(v) = ybot - v * (ybot - ytop) / 180
#let yyGas(v) = ybot - v * (ybot - ytop) / 140
#let xof(yr) = xl + (yr - 1970) * (xr - xl) / (2018 - 1970)

#let ay = (1970, 1972, 1974, 1976, 1978, 1980, 1982, 1984, 1986, 1988, 1990, 1992, 1994, 1996, 1998, 2000, 2002, 2004, 2006, 2008, 2010, 2012, 2014, 2016, 2018)
#let oilp = (1, 2, 2, 5, 16, 22, 16, 28, 34, 42, 54, 75, 95, 112, 155, 153, 162, 150, 148, 114, 104, 94, 84, 91, 82)
#let oilc = (10, 10, 9, 9, 8, 8, 8, 8, 7, 7, 6, 5, 5, 5, 5, 4, 5, 5, 5, 6, 5, 4, 3, 3, 3)
#let gasp = (0, 0, 0, 4, 12, 22, 20, 27, 29, 30, 27, 26, 30, 46, 54, 60, 70, 80, 94, 98, 104, 110, 95, 108, 98)
#let gasc = (3, 4, 4, 4, 4, 4, 5, 5, 4, 4, 4, 5, 5, 6, 6, 6, 7, 8, 8, 9, 9, 9, 8, 9, 8)

#let interp(anchors, yr) = {
  let res = anchors.at(anchors.len() - 1)
  for i in range(anchors.len() - 1) {
    if yr >= ay.at(i) and yr <= ay.at(i + 1) {
      let t = (yr - ay.at(i)) / (ay.at(i + 1) - ay.at(i))
      res = anchors.at(i) + (anchors.at(i + 1) - anchors.at(i)) * t
    }
  }
  res
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  for k in range(10) {
    let v = k * 20
    draw.line(P(xl, yyOil(v)), P(xr, yyOil(v)), stroke: (paint: rgb("#E0E0E0"), thickness: 0.5pt))
    txt(xl - 10, yyOil(v), if k == 0 { "-" } else { str(v) + ".0" }, size: 8.5pt, anchor: "east")
  }
  for k in range(8) {
    let v = k * 20
    txt(xr + 24, yyGas(v), if k == 0 { "-" } else { str(v) + ".0" }, size: 8.5pt, anchor: "west")
  }
  draw.line(P(xl, ytop), P(xl, ybot), stroke: (paint: luma(70), thickness: 0.8pt))
  draw.line(P(xl, ybot), P(xr, ybot), stroke: (paint: luma(70), thickness: 0.8pt))

  draw.content(P(22, 165), rotate(-90deg, reflow: true, text(size: 9.5pt)[石油（百万吨）]), anchor: "center")
  draw.content(P(870, 165), rotate(-90deg, reflow: true, text(size: 9.5pt)[天然气（十亿立方米）]), anchor: "center")

  let plot(anchors, yfn, col) = {
    let pts = ()
    for yr in range(1970, 2019) {
      pts.push(P(xof(yr), yfn(interp(anchors, yr))))
    }
    draw.line(..pts, stroke: (paint: col, thickness: 2.4pt))
  }
  plot(gasp, yyGas, c-gasp)
  plot(gasc, yyGas, c-gasc)
  plot(oilc, yyOil, c-oilc)
  plot(oilp, yyOil, c-oilp)

  for kk in range(25) {
    let yr = 1970 + kk * 2
    draw.content(P(xof(yr) + 3, 338), rotate(-90deg, reflow: true, text(size: 8pt)[#str(yr)]), anchor: "north-east")
  }

  let leg = (
    ("石油产量（左轴）", c-oilp, 20, 383),
    ("石油消费（左轴）", c-oilc, 320, 383),
    ("天然气产量（右轴）", c-gasp, 20, 403),
    ("天然气消费（右轴）", c-gasc, 320, 403),
  )
  for (name, col, lx, ly) in leg {
    draw.line(P(lx, ly), P(lx + 32, ly), stroke: (paint: col, thickness: 2.6pt))
    txt(lx + 38, ly, name, size: 8.6pt, anchor: "west")
  }
})
