// =====================================================================
// 图 14.3 —— 生态和环境科学文献中提到“多重压力源”的文章数量增长
// 原图：figures/fig14.3.jpg（717×418 px，书内中文版）
// 1996–2020 年逐年数据点（黑色圆点 + 浅灰连线），纵轴 0–400 篇。
// 全部用 CeTZ 手绘，坐标取原图像素（左上原点、y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let px-w = 717
#let px-h = 418
#let u = W / px-w
#let P(x, y) = (x * u, -y * u)
#let L(v) = v * u * 1cm

#set page(width: W * 1cm, height: px-h * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let c-ink = rgb("#222222")

// 数据（年份，文章数）
#let data = (
  (1996, 0), (1997, 3), (1998, 5), (1999, 30), (2000, 20), (2001, 18),
  (2002, 21), (2003, 24), (2004, 26), (2005, 32), (2006, 38), (2007, 40),
  (2008, 38), (2009, 72), (2010, 97), (2011, 111), (2012, 130), (2013, 155),
  (2014, 165), (2015, 215), (2016, 255), (2017, 285), (2018, 328),
  (2019, 380), (2020, 360),
)
#let X(yr) = 68 + (yr - 1995) * 25.0
#let Y(v) = 360 - v / 400 * 345

#context canvas({
  draw.rect(P(0, 0), P(px-w, px-h), fill: white, stroke: none)
  // 坐标框
  draw.rect(P(68, 10), P(703, 360), fill: none, stroke: (paint: c-ink, thickness: 1.1pt))
  // y 刻度 0–400
  for i in range(5) {
    let v = i * 100
    let yy = Y(v)
    draw.line(P(68, yy), P(76, yy), stroke: (paint: c-ink, thickness: 1.0pt))
    draw.content(P(60, yy), anchor: "east", text(size: 9pt, fill: c-ink)[#v])
  }
  // x 刻度 1995–2020（每 5 年）
  for yr in (1995, 2000, 2005, 2010, 2015, 2020) {
    let xx = X(yr)
    draw.line(P(xx, 360), P(xx, 368), stroke: (paint: c-ink, thickness: 1.0pt))
    draw.content(P(xx, 382), anchor: "center", text(size: 9pt, fill: c-ink)[#yr])
  }
  // 纵轴标题
  draw.content(P(22, 185), anchor: "center",
    text(size: 8.5pt, fill: c-ink, rotate(-90deg, reflow: true)[论文数量]))
  draw.content(P(385, 408), anchor: "center", text(size: 9pt, fill: c-ink)[年])

  // 浅灰连线
  for i in range(data.len() - 1) {
    draw.line(P(X(data.at(i).at(0)), Y(data.at(i).at(1))),
      P(X(data.at(i + 1).at(0)), Y(data.at(i + 1).at(1))),
      stroke: (paint: rgb("#b0b0b0"), thickness: 1.4pt))
  }
  // 黑色圆点
  for d in data {
    draw.circle(P(X(d.at(0)), Y(d.at(1))), radius: L(4.0), fill: rgb("#111111"), stroke: none)
  }
})
