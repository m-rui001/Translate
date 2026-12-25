// =====================================================================
// 图 33.14 —— 阿拉伯区域能源强度（1990–2016，MJ/USD2011 PPP）
// 原图：fig_33_33_14.png（882×381 px）
// 5 条折线：GCC-countries、Mashreq-countries、Maghreb-countries、
// LDC-countries、Arab countries；纵轴 0–6（步长 1）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 882
#let H0 = 450
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let txt(x, y, s, size: 8pt, fill: luma(30), anchor: "center", weight: "regular") = {
  draw.content(P(x, y), text(size: size, fill: fill, weight: weight)[#s], anchor: anchor)
}

#let c-gcc = rgb("#C55A11")
#let c-mash = rgb("#70AD47")
#let c-magh = rgb("#2E5A9A")
#let c-ldc = rgb("#E0A800")
#let c-arab = rgb("#7F6000")

// 绘图区：x=72..872，y=16（6）..300（0）
#let xl = 72
#let xr = 872
#let ytop = 16
#let ybot = 300
#let yy(v) = ybot - v * (ybot - ytop) / 6
// 年份 1990..2016，共 27 年
#let xof(yr) = xl + (yr - 1990) * (xr - xl) / (2016 - 1990)

#let gcc = (
  3.65,3.70,4.35,4.70,4.65,4.60,4.65,4.70,4.55,4.45,4.90,4.45,5.25,5.05,4.95,4.90,5.00,5.15,5.55,5.95,5.95,5.50,5.70,5.65,5.75,5.70,5.40,
)
#let mash = (
  4.55,5.20,5.40,5.50,5.60,5.50,5.55,5.35,5.05,4.60,4.00,4.05,4.15,4.40,4.30,4.40,4.55,4.65,4.30,4.15,4.15,4.15,4.00,3.95,4.10,3.85,4.15,
)
#let magh = (
  3.75,3.80,3.85,3.90,3.95,4.15,4.05,4.00,4.05,4.00,3.95,4.05,4.00,3.95,3.90,3.85,3.85,3.75,3.65,3.65,3.80,3.85,4.00,4.15,4.15,4.05,3.95,
)
#let ldc = (
  6.35,6.10,5.95,5.30,5.70,5.65,5.45,5.45,5.05,5.15,5.30,5.20,5.00,4.90,4.75,4.70,4.55,4.60,4.30,4.20,4.15,4.00,3.90,3.95,4.20,4.20,4.10,
)
#let arab = (
  3.95,4.10,4.45,4.75,4.65,4.60,4.75,4.55,4.40,4.35,4.50,4.65,4.75,4.70,4.50,4.55,4.60,4.55,4.55,4.60,4.80,4.90,4.75,4.75,4.85,4.90,4.75,
)

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 网格与 y 轴刻度 0..6
  for k in range(7) {
    let v = k
    draw.line(P(xl, yy(v)), P(xr, yy(v)), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(xl - 10, yy(v), str(v) + ".00", size: 9pt, anchor: "east")
  }
  draw.line(P(xl, ytop), P(xl, ybot), stroke: (paint: rgb("#BFBFBF"), thickness: 0.8pt))
  draw.line(P(xl, ybot), P(xr, ybot), stroke: (paint: rgb("#BFBFBF"), thickness: 0.8pt))

  // 折线
  let plot(series, col) = {
    let pts = ()
    for (i, v) in series.enumerate() {
      pts.push(P(xof(1990 + i), yy(v)))
    }
    draw.line(..pts, stroke: (paint: col, thickness: 2.2pt))
  }
  plot(gcc, c-gcc)
  plot(mash, c-mash)
  plot(magh, c-magh)
  plot(ldc, c-ldc)
  plot(arab, c-arab)

  // 年份（竖排）
  for yr in range(1990, 2017) {
    let x = xof(yr)
    draw.content(P(x + 4, 308), rotate(-90deg, reflow: true, text(size: 8pt)[#str(yr)]), anchor: "north-east")
  }

  // 底部图例
  let leg = (
    ("海合会国家", c-gcc, 28), ("马什雷克国家", c-mash, 186),
    ("马格里布国家", c-magh, 352), ("最不发达国家", c-ldc, 520),
    ("阿拉伯国家", c-arab, 672),
  )
  for (name, col, lx) in leg {
    draw.line(P(lx, 430), P(lx + 34, 430), stroke: (paint: col, thickness: 2.6pt))
    txt(lx + 40, 430, name, size: 8.6pt, anchor: "west")
  }
})
