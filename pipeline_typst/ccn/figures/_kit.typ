// ccn 插图 CeTZ 重绘公用工具（像素坐标、左上原点、y 向下）
#import "@preview/cetz:0.5.3": canvas, draw
#let ink = rgb("#1a1a1a")
#let gray = rgb("#808080")
#let lgray = rgb("#b0b0b0")
#let st(col, t, dash: none) = {
  if dash == none { (paint: col, thickness: t) } else { (paint: col, thickness: t, dash: dash) }
}
#let kit(wpx, hpx, wcm: 14.0) = {
  let u = wcm / wpx
  let P(x, y) = (x * u, -y * u)
  let rect(x0, y0, x1, y1, fill: none, stroke: none, radius: 0pt) = {
    draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: stroke, radius: radius)
  }
  let circle(x, y, r, fill: none, stroke: none) = {
    draw.circle(P(x, y), radius: r * u, fill: fill, stroke: stroke)
  }
  let ln(a, b, stroke: none, mark: none) = {
    if stroke == none { stroke = st(ink, 0.6pt) }
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: mark)
  }
  let arr(a, b, col: ink, t: 0.8pt, scale: 0.5, both: false) = {
    let m = if both { (start: "stealth", end: "stealth", scale: scale, fill: col) } else { (end: "stealth", scale: scale, fill: col) }
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(col, t), mark: m)
  }
  let dash(a, b, col: ink, t: 0.6pt, d: (4pt, 3pt)) = {
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(col, t, dash: d))
  }
  let pl(pts, stroke: none, fill: none, close: false) = {
    if stroke == none { stroke = st(ink, 0.7pt) }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke, fill: fill, close: close)
  }
  let curve(pts, stroke: none, fill: none, close: false) = {
    if stroke == none { stroke = st(ink, 0.9pt) }
    draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke, fill: fill, close: close)
  }
  let txt(x, y, body, size: 8pt, fill: ink, anchor: "center", weight: "regular", style: "normal", angle: 0deg) = {
    let c = text(size: size, fill: fill, weight: weight, style: style, body)
    if angle != 0deg { c = rotate(angle, reflow: true, c) }
    draw.content(P(x, y), anchor: anchor, c)
  }
  let axis(a, b, col: ink, t: 0.9pt, scale: 0.6) = {
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(col, t), mark: (end: "stealth", scale: scale, fill: col))
  }
  (u: u, P: P, rect: rect, circle: circle, ln: ln, arr: arr, dash: dash, pl: pl, curve: curve, txt: txt, axis: axis)
}
