// 图 7.10 部分国家的收入基尼系数长期趋势（1970–2022）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1168
#let H = 616
#let wcm = 16.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#666666")
#let kb = rgb("#2a7ab0")
#let jr = rgb("#b03a4a")
#let us = rgb("#d0703a")
#let no = rgb("#8a3a8a")
#let X(y) = 45 + (y - 1970) * (1120 - 45) / (2022 - 1970)
#let Y(v) = 520 - (v - 5) * (490 / 45)
#let rnd(i) = calc.rem(calc.abs(calc.sin(i * 12.9898 + 3.1) * 43758.5453), 1)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  for (v, t) in ((50, "50"), (45, "45"), (40, "40"), (35, "35"), (30, "30"), (25, "25"), (20, "20"), (15, "15"), (10, "10"), (5, "5")) {
    ln((40, Y(v)), (1140, Y(v)), col: gridc, t: 1.0pt)
    txt(32, Y(v), t, size: fs(17), anchor: "east")
  }
  ln((45, 40), (45, 522), col: gray, t: 2.0pt)
  ln((45, 520), (1140, 520), col: gray, t: 2.0pt)
  for (yr, t) in ((1970, "1970"), (1975, "1975"), (1980, "1980"), (1985, "1985"), (1990, "1990"), (1995, "1995"), (2000, "2000"), (2005, "2005"), (2010, "2010"), (2015, "2015"), (2020, "2020")) { txt(X(yr), 536, t, size: fs(17)) }
  // 背景国家（浅灰细线，示意众多其他国家）
  for k in range(22) {
    let pts = ()
    for yi in range(12) {
      let yr = 1970 + yi * 52 / 11
      let v = 12 + rnd(k * 17 + yi) * 28
      pts.push((X(yr), Y(v)))
    }
    pl(pts, stroke: (paint: rgb("#b9c6cf"), thickness: 1.1pt))
  }
  // 韩国（蓝）
  let kor = ((1985,52),(1988,47.0),(1990,45.5),(1992,43.3),(1994,42.0),(1996,41.6),(1998,41.0),(2000,39.6),(2002,39.8),(2004,39.0),(2006,39.6),(2008,39.6),(2010,36.3),(2012,36.6),(2014,36.7),(2016,34.1),(2018,31.4),(2020,31.2),(2022,31.2))
  pl(((X(1975), Y(38)), (X(1985), Y(52))), stroke: (paint: kb, thickness: 2.2pt), dash: (2pt, 4pt))
  circle(X(1985), Y(52), 6, fill: kb)
  pl(kor.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: (paint: kb, thickness: 3.0pt))
  for p in kor { circle(X(p.at(0)), Y(p.at(1)), 5.5, fill: kb) }
  // 日本（红）
  let jpn = ((1975,39.1),(1978,39.7),(1980,40.6),(1982,41.7),(1984,42.2),(1986,41.9),(1988,41.6),(1990,41.0),(1992,40.6),(1994,38.9),(1996,37.8),(1998,36.9),(2000,35.3),(2002,33.9),(2004,32.5),(2006,31.1),(2008,33.0),(2010,30.7),(2012,28.7),(2014,26.5),(2016,25.9),(2018,24.6),(2020,23.5),(2022,22.5))
  pl(jpn.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: (paint: jr, thickness: 3.0pt))
  for p in jpn { circle(X(p.at(0)), Y(p.at(1)), 5.5, fill: jr) }
  // 美国（橙）
  let usa = ((1974,39.1),(1976,40.6),(1978,39.7),(1980,38.0),(1983,37.3),(1986,36.5),(1989,34.7),(1992,33.4),(1994,32.2),(1996,30.1),(1998,28.5),(2000,25.1),(2002,23.9),(2004,23.8),(2006,23.5),(2008,23.1),(2010,22.1),(2012,19.6),(2014,19.3),(2016,20.1),(2018,18.8),(2020,17.6),(2022,17.0))
  pl(usa.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: (paint: us, thickness: 3.0pt))
  for p in usa { circle(X(p.at(0)), Y(p.at(1)), 5.5, fill: us) }
  // 挪威（紫）
  let nor = ((1979,8.9),(1982,9.2),(1985,9.7),(1988,8.4),(1991,8.7),(1994,8.8),(1997,7.2),(2000,5.8),(2003,5.8),(2006,6.3),(2009,5.1),(2012,4.8),(2015,4.5))
  pl(nor.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: (paint: no, thickness: 3.0pt))
  for p in nor { circle(X(p.at(0)), Y(p.at(1)), 5.5, fill: no) }
  // 端点标签
  txt(1110, Y(31.2) - 4, [韩国], size: fs(18), fill: kb, anchor: "east")
  txt(1110, Y(22.5) - 4, [日本], size: fs(18), fill: jr, anchor: "east")
  txt(1110, Y(17.0) - 4, [美国], size: fs(18), fill: us, anchor: "east")
  txt(1110, Y(4.5) - 4, [挪威], size: fs(18), fill: no, anchor: "east")
})
