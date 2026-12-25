// ============================================================
// 分子生态学插图公用绘图助手（CeTZ 0.5.3）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let ink = rgb("#111111")
#let gray = rgb("#8a8a8a")
#let sans = ("Arial", "Noto Sans SC")
#let tx(p, s, size: 8pt, fill: ink, anchor: "center", weight: "regular", font: sans) = {
  draw.content(p, text(size: size, fill: fill, weight: weight, font: font, lang: "en", s), anchor: anchor)
}
#let rc(a, b, fill: white, stroke: 0.75pt + ink, radius: 0pt) = {
  draw.rect(a, b, fill: fill, stroke: stroke, radius: radius)
}
#let ln(a, b, thick: 0.8pt, fill: ink, dash: none, arrow: false, scale: 0.55) = {
  let st = if dash == none { (paint: fill, thickness: thick) } else { (paint: fill, thickness: thick, dash: dash) }
  if arrow { draw.line(a, b, stroke: st, mark: (end: "stealth", scale: scale)) }
  else { draw.line(a, b, stroke: st) }
}
#let cir(p, r, fill: white, stroke: 0.75pt + ink) = { draw.circle(p, radius: r, fill: fill, stroke: stroke) }
#let poly(pts, thick: 0.8pt, fill: ink, close: true, area: none) = {
  if area != none { draw.line(..pts, stroke: none, close: close, fill: area) }
  else { draw.line(..pts, stroke: (paint: fill, thickness: thick), close: close) }
}
// 闭合/开口光滑样条
#let blob(pts, thick: 1pt, stroke-col: ink, fill-col: none, samples: 10, closed: true, arrow: false) = {
  let n = pts.len()
  let out = ()
  let m = if closed { n } else { n - 1 }
  for i in range(m) {
    let p1 = pts.at(i)
    let p2 = pts.at(calc.rem(i + 1, n))
    let p0 = if closed { pts.at(calc.rem(i - 1 + n, n)) } else { p1 }
    let p3 = if closed { pts.at(calc.rem(i + 2, n)) } else { p2 }
    for j in range(samples) {
      let t = j / samples
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * (2 * p1.at(0) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * (2 * p1.at(1) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      out.push((x, y))
    }
  }
  let st = (paint: stroke-col, thickness: thick)
  if arrow { draw.line(..out, stroke: st, mark: (end: "stealth", scale: 0.7)) }
  else if fill-col != none { draw.line(..out, stroke: st, close: closed, fill: fill-col) }
  else { draw.line(..out, stroke: st, close: closed) }
}
// 扇形（饼图扇区）
#let wedge(c, r, a0, a1, fill) = {
  let pts = (c,)
  let n = 24
  for i in range(n + 1) {
    let a = (a0 + (a1 - a0) * i / n) * 1deg
    pts.push((c.at(0) + r * calc.cos(a), c.at(1) + r * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: none)
}
