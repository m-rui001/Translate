// 图 3.3：不同倾角与自旋参数下 Kerr 黑洞的阴影
#set page(width: 15cm, height: (15 * 318 / 1132) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 1132
#let H = 318
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let panels = ((0, "i = 0°"), (1, "i = 45°"), (2, "i = 90°"))
  for (pi, lab) in panels {
    let ox = 40 + pi * 370
    let oy = 30
    let w = 330
    let h = 260
    let cx = ox + w / 2
    let cy = oy + h / 2
    draw.rect(P(ox, oy), P(ox + w, oy + h), stroke: 0.6pt + ink)
    draw.line(P(cx - 140, cy), P(cx + 140, cy), stroke: 0.4pt + gray)
    draw.line(P(cx, cy - 110), P(cx, cy + 110), stroke: 0.4pt + gray)
    // 12 条自旋参数曲线：a 从 0（黑）到 0.999（红）
    for k in range(0, 13) {
      let t = k / 12
      let col = if t < 0.4 { rgb("#333333") } else if t < 0.75 { rgb("#e67e22") } else { rgb("#c0392b") }
      let a = t * 0.999
      let shift = a * 38 * (pi + 1) / 3
      let rx = 62 - a * 18 * (pi + 1) / 3
      let ry = 62 - a * 14 * (pi + 1) / 3
      let pts = ()
      for j in range(0, 49) {
        let th = j / 48 * 2 * calc.pi
        let rr = 1 + 0.12 * calc.sin(th) * (pi / 2) * a
        let xx = rx * calc.cos(th) * rr
        let yy = ry * calc.sin(th) * (1 - 0.35 * a * (pi / 2) * calc.max(0, calc.sin(th)))
        pts.push(P(cx + shift + xx, cy - yy))
      }
      draw.line(..pts, stroke: 0.8pt + col, close: true)
    }
    draw.content(P(cx, oy + h + 22), text(size: 8pt, lab))
  }
  draw.content(P(40, 10), anchor: "west", text(size: 7pt)[$i = 0°, 45°, 90°$；$a: 0 arrow.r 0.999$])
})
