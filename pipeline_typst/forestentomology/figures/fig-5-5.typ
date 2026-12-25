// 图 5.5 1950–1992 年叶部/枝条受害程度年际波动（对数纵轴折线图）
// 原图 903×751 px
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 903
#let PH = 751
#let W = 11cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 10pt, lang: "zh", region: "cn")

// 逐年观测值（对数纵轴；按原图走势量取近似）
#let data = (
  (1951, 2.0), (1952, 11), (1953, 155), (1954, 550), (1955, 48), (1956, 24),
  (1957, 20), (1958, 0.6), (1959, 0.09), (1960, 0.35), (1961, 1.0), (1962, 8),
  (1963, 80), (1964, 430), (1965, 55), (1966, 14), (1967, 0.07), (1968, 0.02),
  (1969, 0.6), (1970, 2.0), (1971, 8), (1972, 48), (1973, 800), (1974, 380),
  (1975, 3.0), (1976, 2.4), (1977, 0.02), (1978, 0.08), (1979, 0.14), (1980, 0.7),
  (1981, 17), (1982, 600), (1983, 460), (1984, 90), (1985, 5.2), (1986, 0.07),
  (1987, 1.4), (1988, 5.2), (1989, 120), (1990, 270), (1991, 5.2), (1992, 0.6),
  (1993, 0.04),
)

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  let x0 = 195
  let x1 = 880
  let y0 = 20
  let y1 = 640
  // 纵轴对数范围 0.02–1500（以 log10(-2)..log10(1500)）
  let lo = -2.0
  let hi = 3.1
  let yOf(v) = y1 - (y1 - y0) * (calc.log(calc.max(v, 0.01), base: 10) - lo) / (hi - lo)
  let xOf(yr) = x0 + (x1 - x0) * (yr - 1950) / 42

  draw.line(P(x0, y0), P(x0, y1), stroke: 1.6pt + rgb("#222222"))
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.6pt + rgb("#222222"))

  // 刻度 0.1, 1, 10, 100, 1000
  for (v, lab) in ((0.1, "0.1"), (1, "1"), (10, "10"), (100, "100"), (1000, "1000")) {
    let y = yOf(v)
    draw.line(P(x0 - 10, y), P(x0, y), stroke: 1.4pt)
    draw.content(P(x0 - 20, y), anchor: "east", text(size: 22pt)[#lab])
  }
  // x 刻度 1950, 1960, 1970, 1980, 1990
  for yr in (1950, 1960, 1970, 1980, 1990) {
    let x = xOf(yr)
    draw.line(P(x, y1), P(x, y1 + 12), stroke: 1.4pt)
    draw.content(P(x, y1 + 26), anchor: "north", text(size: 24pt)[#yr])
  }

  // 折线与黑色圆点
  let poly = ()
  for (yr, v) in data {
    poly.push(P(xOf(yr), yOf(v)))
  }
  draw.line(..poly, stroke: 2.2pt + rgb("#2B4CA8"))
  for (yr, v) in data {
    draw.circle(P(xOf(yr), yOf(v)), radius: 12 * u, fill: rgb("#111111"), stroke: none)
  }

  // 轴标题
  draw.content(P(50, 150), anchor: "center",
    text(size: 27pt)[#rotate(-90deg, reflow: true)[分枝]])
  draw.content(P(80, 205), anchor: "center",
    text(size: 5pt)[#rotate(-90deg, reflow: true)[（个/100 g）]])
  draw.content(P(535, 705), anchor: "center", text(size: 26pt)[年份])
})
