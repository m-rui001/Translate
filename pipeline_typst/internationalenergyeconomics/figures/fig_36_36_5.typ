// =====================================================================
// 图 36.5 —— 石油与天然气生产/消费（1970–2018，双轴）
// 原图：fig_36_36_5.png（878×414 px）
// 左轴 Oil (Mt) 0–160；右轴 Natural Gas (bcm) 0–120。
// 蓝=Oil Production，橙=Oil Consumption，灰=Gas Production，黄=Gas Consumption。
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

// 绘图区：x=72..795，y=18..330
#let xl = 72
#let xr = 795
#let ytop = 18
#let ybot = 330
#let yyOil(v) = ybot - v * (ybot - ytop) / 160
#let yyGas(v) = ybot - v * (ybot - ytop) / 120
#let xof(yr) = xl + (yr - 1970) * (xr - xl) / (2018 - 1970)

// 关键年份锚点（1970..2018 每 2 年），其余年份线性插值
#let ay = (1970, 1972, 1974, 1976, 1978, 1980, 1982, 1984, 1986, 1988, 1990, 1992, 1994, 1996, 1998, 2000, 2002, 2004, 2006, 2008, 2010, 2012, 2014, 2016, 2018)
#let oilp = (1, 1, 1, 3, 28, 78, 82, 126, 127, 124, 92, 92, 128, 129, 127, 139, 115, 112, 100, 75, 64, 44, 40, 48, 51)
#let oilc = (102, 110, 112, 91, 94, 94, 78, 88, 66, 77, 81, 81, 85, 82, 80, 78, 79, 80, 80, 86, 80, 72, 70, 75, 71)
#let gasp = (0, 2, 5, 8, 28, 35, 30, 32, 38, 41, 40, 30, 36, 42, 52, 78, 94, 88, 90, 78, 70, 36, 32, 37, 34)
#let gasc = (14, 26, 34, 40, 47, 54, 58, 63, 69, 69, 77, 81, 87, 94, 108, 100, 100, 103, 100, 92, 100, 77, 67, 78, 72)

// 线性插值到逐年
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

  // 网格与双轴刻度
  for k in range(9) {
    let v = k * 20
    draw.line(P(xl, yyOil(v)), P(xr, yyOil(v)), stroke: (paint: rgb("#E0E0E0"), thickness: 0.5pt))
    txt(xl - 10, yyOil(v), if k == 0 { "-" } else { str(v) + ".0" }, size: 8.5pt, anchor: "east")
  }
  for k in range(7) {
    let v = k * 20
    txt(xr + 6, yyGas(v), if k == 0 { "-" } else { str(v) + ".0" }, size: 8.5pt, anchor: "west")
  }
  draw.line(P(xl, ytop), P(xl, ybot), stroke: (paint: luma(70), thickness: 0.8pt))
  draw.line(P(xl, ybot), P(xr, ybot), stroke: (paint: luma(70), thickness: 0.8pt))

  // 轴标题
  draw.content(P(22, 165), rotate(-90deg, reflow: true, text(size: 9.5pt)[石油（百万吨）]), anchor: "center")
  draw.content(P(870, 165), rotate(-90deg, reflow: true, text(size: 9.5pt)[天然气（十亿立方米）]), anchor: "center")

  // 折线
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

  // x 轴年份（每 2 年，竖排）
  for kk in range(25) {
    let yr = 1970 + kk * 2
    draw.content(P(xof(yr) + 3, 338), rotate(-90deg, reflow: true, text(size: 8pt)[#str(yr)]), anchor: "north-east")
  }

  // 底部图例（2×2）
  let leg = (
    ("石油产量（左轴）", c-oilp, 20, 402),
    ("石油消费（左轴）", c-oilc, 320, 402),
    ("天然气产量（右轴）", c-gasp, 20, 424),
    ("天然气消费（右轴）", c-gasc, 320, 424),
  )
  for (name, col, lx, ly) in leg {
    draw.line(P(lx, ly), P(lx + 32, ly), stroke: (paint: col, thickness: 2.6pt))
    txt(lx + 38, ly, name, size: 8.6pt, anchor: "west")
  }
})
