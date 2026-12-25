// 图 7.4 美国各组别贫困率（2009–2022）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1020
#let H = 442
#let wcm = 15.5
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#666666")
#let X(i) = 105 + i * (755 - 105) / 13
#let Y(v) = 410 - v * (400 / 30)

#let Xmark(x, y, s: 7) = { ln((x - s, y - s), (x + s, y + s), col: ink, t: 1.8pt); ln((x - s, y + s), (x + s, y - s), col: ink, t: 1.8pt) }
#let diamond(x, y, s: 8) = pl(((x - s, y), (x, y - s), (x + s, y), (x, y + s)), fill: white, stroke: (paint: ink, thickness: 1.8pt), close: true)
#let sqr(x, y, s: 7) = rect(x - s, y - s, x + s, y + s, fill: white, stroke: (paint: ink, thickness: 1.8pt))
#let circ(x, y, s: 7) = circle(x, y, s, fill: white, stroke: (paint: ink, thickness: 1.8pt))
#let plusm(x, y, s: 7) = { ln((x - s, y), (x + s, y), col: ink, t: 1.8pt); ln((x, y - s), (x, y + s), col: ink, t: 1.8pt) }
#let star(x, y, s: 7) = { for a in (0deg, 60deg, 120deg) { let dx = s * calc.cos(a); let dy = s * calc.sin(a); ln((x - dx, y - dy), (x + dx, y + dy), col: ink, t: 1.8pt) } }
#let tri(x, y, s: 8) = pl(((x - s, y + s), (x + s, y + s), (x, y - s)), fill: white, stroke: (paint: ink, thickness: 1.8pt), close: true)

#let series = (
  ((24.5,18.8,19.5,18.0,18.8,21.0,20.3,17.8,15.8,14.5,13.5,12.0,11.8,23.0), "x"),
  ((27.3,27.7,27.8,28.0,27.5,26.0,23.5,22.0,20.8,20.0,18.8,14.8,11.6,19.0), "d"),
  ((22.8,25.2,25.8,25.8,24.5,24.1,23.6,21.5,21.0,20.6,19.0,15.8,12.0,17.3), "s"),
  ((15.0,15.8,16.4,16.5,16.0,15.5,14.8,13.8,13.3,13.0,12.0,9.0,7.5,12.4), "o"),
  ((12.5,15.0,15.1,15.5,16.0,16.4,14.5,12.5,12.0,11.5,9.5,8.5,7.5,11.2), "+"),
  ((17.0,19.1,17.8,19.0,21.0,22.5,21.0,19.0,20.5,19.0,15.5,12.5,8.5,11.0), "a"),
  ((10.0,10.7,10.9,10.8,11.0,11.0,10.3,9.7,9.0,8.7,7.8,6.5,5.8,9.0), "t"),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(20, 150, [人口百分比], size: fs(19), angle: -90deg, anchor: "center")
  for v in (0, 5, 10, 15, 20, 25, 30) {
    let y = Y(v)
    ln((50, y), (755, y), col: gridc, t: 1.1pt)
    txt(42, y, str(v), size: fs(16))
  }
  ln((50, 30), (50, 412), col: gray, t: 2.0pt)
  ln((50, 410), (755, 410), col: gray, t: 2.0pt)
  for i in range(14) { txt(X(i), 424, str(2009 + i), size: fs(15)) }
  for (vals, kind) in series {
    let pts = vals.enumerate().map(p => (X(p.at(0)), Y(p.at(1))))
    pl(pts, stroke: (paint: rgb("#555555"), thickness: 2.4pt))
    for (i, v) in vals.enumerate() {
      let x = X(i)
      let y = Y(v)
      if kind == "x" { Xmark(x, y) } else if kind == "d" { diamond(x, y) } else if kind == "s" { sqr(x, y) } else if kind == "o" { circ(x, y) } else if kind == "+" { plusm(x, y) } else if kind == "a" { star(x, y) } else { tri(x, y) }
    }
  }
  // 图例
  let lx = 775
  let names = ("American Indian and \ Alaska Native alone", "Hispanic (any race)", "Black alone, not Hispanic", "All racial categories", "Asian alone", "Two or more races", "white alone, not Hispanic")
  for (idx, (vals, kind)) in series.enumerate() {
    let y = 78 + idx * 43
    ln((lx - 8, y), (lx + 28, y), col: rgb("#555555"), t: 2.4pt)
    if kind == "x" { Xmark(lx + 10, y) } else if kind == "d" { diamond(lx + 10, y) } else if kind == "s" { sqr(lx + 10, y) } else if kind == "o" { circ(lx + 10, y) } else if kind == "+" { plusm(lx + 10, y) } else if kind == "a" { star(lx + 10, y) } else { tri(lx + 10, y) }
    txt(lx + 42, y - 12, names.at(idx), size: fs(16.5), anchor: "north-west")
  }
})
