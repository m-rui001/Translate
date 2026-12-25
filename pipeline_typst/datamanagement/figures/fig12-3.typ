// 原图 fig12-3.png：美国在联合国大会一般性辩论演讲中提及（不）平等的次数（1968–2016）
#set page(width: 15cm, height: 15 * 682 / 1144 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.4pt, fill: black)
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1144
#let H = 682
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)

#let X0 = 118.0; #let X1 = 1110.0
#let Y0 = 28.0; #let Y1 = 560.0
#let xp(yr) = X0 + (yr - 1968) / 48 * (X1 - X0)
#let yp(v) = Y1 - v / 3.0 * (Y1 - Y0)
#let counts = ((1970, 3), (1971, 1), (1974, 1), (1975, 2), (1976, 1), (1977, 1), (1978, 1), (1980, 1), (1997, 1), (2002, 1), (2008, 1), (2010, 1), (2014, 1), (2016, 3))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.line(P(X0, Y0), P(X1, Y0), P(X1, Y1), P(X0, Y1), close: true, stroke: 0.8pt + black)

  // 纵轴刻度与网格
  for v in (0.0, 0.5, 1.0, 1.5, 2.0, 2.5, 3.0) {
    let lab = if v == 0 or v == 1 or v == 2 or v == 3 { str(int(v)) + ".0" } else { "0.5" }
    if v == 0.0 { lab = "0.0" } else if v == 1.0 { lab = "1.0" } else if v == 2.0 { lab = "2.0" } else if v == 3.0 { lab = "3.0" }
    draw.line(P(X0 - 8, yp(v)), P(X0, yp(v)), stroke: 0.6pt + black)
    draw.content(P(X0 - 12, yp(v)), text(size: 8.4pt, fill: black, lab), anchor: "east")
  }
  // 横轴刻度
  for yr in (1970, 1980, 1990, 2000, 2010) {
    draw.line(P(xp(yr), Y1), P(xp(yr), Y1 + 8), stroke: 0.6pt + black)
    draw.content(P(xp(yr), Y1 + 24), text(size: 8.4pt, fill: black, str(yr)), anchor: "center")
  }
  draw.content(P(614, 648), text(size: 9.6pt, fill: black, "年份"), anchor: "center")
  draw.content(P(42, 294), text(size: 9.6pt, fill: black, rotate(-90deg, reflow: true)[对（不）平等的提及次数]), anchor: "center")

  // 零值年份：基线上的实心小圆点
  let nz = counts.map(c => c.at(0))
  for yr in range(1968, 2017) {
    if yr not in nz {
      draw.circle(P(xp(yr), Y1), radius: 2.6 * u, fill: black, stroke: none)
    }
  }
  // 非零年份：竖线与圆点
  for (yr, val) in counts {
    let x = xp(yr)
    draw.line(P(x, Y1), P(x, yp(val)), stroke: 1pt + black)
    draw.circle(P(x, yp(val)), radius: 4.2 * u, fill: black, stroke: none)
  }
})
