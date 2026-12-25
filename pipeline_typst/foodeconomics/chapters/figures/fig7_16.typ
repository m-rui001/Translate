// 图 7.16 各类家庭的食品不安全发生率（1995–2021）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1022
#let H = 533
#let wcm = 15.5
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#666666")
#let X(y) = 65 + (y - 1995) * (710 - 65) / (2021 - 1995)
#let Y(v) = 480 - v * (455 / 30)
#let black = rgb("#222222")
#let grayc = rgb("#8a8a8a")

#let sqr(x, y, s: 5) = rect(x - s, y - s, x + s, y + s, fill: black)
#let diamond(x, y, s: 6) = pl(((x - s, y), (x, y - s), (x + s, y), (x, y + s)), fill: black, stroke: (paint: black, thickness: 1pt), close: true)
#let circ(x, y, s: 5, col: black) = circle(x, y, s, fill: col)
#let tri(x, y, s: 6) = pl(((x - s, y + s), (x + s, y + s), (x, y - s)), fill: black, stroke: (paint: black, thickness: 1pt), close: true)
#let pline(data, kind) = {
  pl(data.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: (paint: black, thickness: 2.4pt))
  for p in data {
    let x = X(p.at(0)); let y = Y(p.at(1))
    if kind == "s" { sqr(x, y) } else if kind == "d" { diamond(x, y) } else if kind == "c" { circ(x, y) } else if kind == "t" { tri(x, y) } else { circ(x, y, s: 3.6, col: grayc) }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(22, 160, [家庭百分比], size: fs(20), angle: -90deg, anchor: "center")
  for v in (0, 5, 10, 15, 20, 25, 30) {
    ln((60, Y(v)), (720, Y(v)), col: gridc, t: 1.1pt)
    txt(52, Y(v), str(v), size: fs(17), anchor: "east")
  }
  ln((65, 25), (65, 482), col: gray, t: 2.0pt)
  ln((65, 480), (720, 480), col: gray, t: 2.0pt)
  for yr in range(1995, 2022) { txt(X(yr), 495, str(yr), size: fs(14), angle: -55deg, anchor: "north-east") }

  pline(((1995,21.8),(1996,22.0),(1997,22.2),(1998,22.0),(1999,23.8),(2000,22.4),(2001,21.8),(2002,20.4),(2003,22.0),(2004,21.8),(2005,22.0),(2006,19.5),(2007,20.0),(2008,25.0),(2009,26.8),(2010,26.2),(2011,25.8),(2012,25.5),(2013,26.2),(2014,26.1),(2015,21.7),(2016,22.5),(2017,21.8),(2018,21.6),(2019,19.3),(2020,21.7),(2021,19.9)), "s")
  pline(((2001,21.4),(2002,21.5),(2003,22.0),(2004,23.8),(2005,22.5),(2007,20.3),(2008,26.0),(2009,27.0),(2010,26.2),(2012,24.5),(2013,22.5),(2014,23.5),(2017,18.0),(2018,17.4),(2019,15.8),(2020,16.2),(2021,16.8)), "d")
  pline(((2001,17.5),(2002,17.8),(2003,17.6),(2004,18.3),(2005,16.5),(2006,16.8),(2007,16.9),(2008,22.8),(2009,22.4),(2010,21.8),(2011,21.5),(2012,21.3),(2013,20.2),(2014,20.8),(2015,16.8),(2016,16.4),(2017,16.5),(2018,14.3),(2019,14.2),(2020,15.5),(2021,13.1)), "g")
  pline(((1995,11.8),(1996,12.0),(1997,10.0),(1998,11.6),(1999,10.0),(2000,10.3),(2001,10.7),(2002,10.9),(2003,11.3),(2004,11.5),(2005,11.0),(2006,10.9),(2007,11.1),(2008,14.8),(2009,14.7),(2010,14.9),(2011,14.8),(2012,14.6),(2013,14.2),(2014,14.0),(2015,12.0),(2016,11.7),(2017,11.2),(2018,10.8),(2019,10.5),(2020,10.7),(2021,10.4)), "c")
  pline(((2001,7.6),(2002,7.8),(2003,8.4),(2004,8.7),(2005,8.7),(2006,7.9),(2007,7.6),(2008,11.2),(2009,11.3),(2010,11.7),(2011,11.8),(2012,12.0),(2013,11.9),(2014,11.9),(2015,10.0),(2016,9.6),(2017,9.0),(2018,8.2),(2019,8.4),(2020,9.5),(2021,8.9)), "g")
  pline(((1995,11.8),(1996,11.9),(1997,10.0),(1998,11.6),(1999,10.0),(2000,10.3),(2001,10.7),(2002,10.9),(2003,11.2),(2004,11.6),(2005,11.1),(2006,10.9),(2007,11.0),(2008,14.7),(2009,14.8),(2010,14.9),(2011,14.8),(2012,14.9),(2013,14.7),(2014,14.6),(2015,12.0),(2016,12.1),(2017,11.3),(2018,10.3),(2019,10.5),(2020,10.9),(2021,9.6)), "t")
  // 图例
  let lx = 760
  for (i, (kind, name)) in (("s", "Black non-Hispanic"), ("d", "Hispanic"), ("g", "With children \< 6 years"), ("c", "Total"), ("g2", "With no children"), ("t", "White non-Hispanic")).enumerate() {
    let y = 180 + i * 36
    ln((lx - 10, y), (lx + 32, y), col: black, t: 2.2pt)
    if kind == "s" { sqr(lx + 12, y) } else if kind == "d" { diamond(lx + 12, y) } else if kind == "c" { circ(lx + 12, y) } else if kind == "t" { tri(lx + 12, y) } else if kind == "g2" { circ(lx + 12, y, s: 3.6, col: grayc) } else { circ(lx + 12, y, s: 5, col: grayc) }
    txt(lx + 44, y - 12, name, size: fs(18), anchor: "north-west")
  }
})
