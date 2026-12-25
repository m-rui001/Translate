// =====================================================================
// 图 16.5 —— 1976–2011 年全球海洋废物的许可/处置情况
// 原图：figures/fig16.5.jpg（920×774 px，书内中文版）
// 上：每年许可/处置事件数量（个，0–25，蓝圆点）；下：许可或处置量
// （×10^6 吨，对数纵轴 1–100 000，蓝菱形）。横轴年份 1975–2010。
// 数值按原图点位置读取；全部用 CeTZ 手绘。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let px-w = 920
#let px-h = 774
#let u = W / px-w
#let P(x, y) = (x * u, -y * u)
#let L(v) = v * u * 1cm

#set page(width: W * 1cm, height: px-h * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let c-ink = rgb("#333333")
#let c-blue = rgb("#4472a8")
#let c-bg = rgb("#dfe6f0")

// 上幅数据（年份，事件数）
#let top-data = (
  (1976,21),(1977,16),(1978,15),(1979,16),(1980,16),(1981,21),(1982,17),(1983,10),
  (1984,17),(1985,21),(1986,12),(1987,14),(1988,20),(1989,21),(1990,11),(1991,12),
  (1992,13),(1993,14),(1994,16),(1995,15),(1996,16),(1997,12),(1998,2),(1999,8),
  (2000,9),(2001,5),(2002,5),(2003,1),(2004,1),(2005,1),(2006,5),(2007,4),(2008,1),
  (2009,1),(2010,0),
)
// 下幅数据（年份，10^6 吨）
#let bot-data = (
  (1976,90),(1977,50),(1978,160),(1979,160),(1980,160),(1981,160),(1982,160),(1983,160),
  (1984,165),(1985,200),(1986,170),(1987,180),(1988,250),(1989,270),(1990,320),(1991,160),
  (1992,400),(1993,430),(1994,550),(1995,500),(1996,350),(1997,260),(1998,270),(1999,300),
  (2000,480),(2001,520),(2002,520),(2003,520),(2004,430),(2005,400),(2006,400),
  (2007,10000),(2008,5500),(2009,550),(2010,520),
)

#let X(yr) = 185 + (yr - 1976) / 34 * 690
#let Ytop(v) = 288 - v / 25 * 262
#let Ybot(v) = 588 - ((calc.log(v) / calc.ln(10)) - 0) / 5 * 230

#context canvas({
  draw.rect(P(0, 0), P(px-w, px-h), fill: white, stroke: none)

  // ---------- 上图 ----------
  draw.rect(P(185, 20), P(900, 288), fill: c-bg, stroke: (paint: c-ink, thickness: 1pt))
  for i in range(6) {
    let v = i * 5
    let yy = Ytop(v)
    draw.line(P(185, yy), P(900, yy), stroke: (paint: rgb("#c0c8d4"), thickness: 0.5pt))
    draw.content(P(172, yy), anchor: "east", text(size: 9pt, fill: c-ink)[#v])
  }
  for yr in range(1975, 2011) {
    draw.line(P(X(yr), 20), P(X(yr), 288), stroke: (paint: rgb("#b8c2d2"), thickness: 0.5pt))
  }
  draw.content(P(80, 150), anchor: "center",
    text(size: 5.6pt, fill: c-ink, rotate(-90deg, reflow: true)[安全/许可/其他]))
  for d in top-data {
    if d.at(1) > 0 {
      draw.circle(P(X(d.at(0)), Ytop(d.at(1))), radius: L(4.2), fill: c-blue, stroke: none)
    }
  }

  // ---------- 下图 ----------
  draw.rect(P(185, 350), P(900, 588), fill: c-bg, stroke: (paint: c-ink, thickness: 1pt))
  for (v, lab) in ((1, "1"), (10, "10"), (100, "100"), (1000, "1 000"), (10000, "10 000"), (100000, "100 000")) {
    let yy = Ybot(v)
    draw.line(P(185, yy), P(900, yy), stroke: (paint: rgb("#c0c8d4"), thickness: 0.5pt))
    draw.content(P(172, yy), anchor: "east", text(size: 9pt, fill: c-ink)[#lab])
  }
  for yr in range(1975, 2011) {
    draw.line(P(X(yr), 350), P(X(yr), 588), stroke: (paint: rgb("#b8c2d2"), thickness: 0.5pt))
  }
  draw.content(P(46, 469), anchor: "center",
    text(size: 10pt, fill: c-ink, rotate(-90deg, reflow: true)[Licensed or disposed (×#super[6] tonnes)]))
  // 菱形标记
  for d in bot-data {
    let c = P(X(d.at(0)), Ybot(d.at(1)))
    let r = 5.0 * u
    draw.line((c.at(0), c.at(1) + r), (c.at(0) + r, c.at(1)), (c.at(0), c.at(1) - r), (c.at(0) - r, c.at(1)),
      close: true, fill: c-blue, stroke: none)
  }

  // 横轴
  for yr in (1975, 1980, 1985, 1990, 1995, 2000, 2005, 2010) {
    let xx = X(yr)
    draw.line(P(xx, 588), P(xx, 598), stroke: (paint: c-ink, thickness: 1pt))
    draw.content(P(xx, 622), anchor: "center",
      text(size: 10pt, fill: c-ink, rotate(-32deg, reflow: true)[#yr]))
  }
  draw.content(P(542, 756), anchor: "center", text(size: 10pt, fill: c-ink)[年])
})
