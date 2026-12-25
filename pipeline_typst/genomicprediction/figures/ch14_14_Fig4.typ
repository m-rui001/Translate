// 图 14.4：内节点为 2,7 的 6 个 B 样条基函数（4 阶），红色虚线标出内节点
#import "../fig_common.typ": *
#let W = 920
#let H = 852
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 78.0
  let x1 = 862.0
  let y0 = 72.0
  let y1 = 778.0
  let vmax = 1.02
  let xm(t) = x0 + t / 12 * (x1 - x0)
  let ym(v) = y1 - v / vmax * (y1 - y0)
  draw.line(P(x0, y0), P(x1, y0), P(x1, y1), P(x0, y1), close: true, stroke: (paint: black, thickness: 1pt))
  for t in (0, 2, 4, 6, 8, 10, 12) {
    draw.line(P(xm(t), y1), P(xm(t), y1 + 10), stroke: (paint: black, thickness: 0.8pt))
    draw.content(P(xm(t), y1 + 32), text(font: sans-font, size: 12pt, str(t)), anchor: "center", padding: 0pt)
  }
  for v in (0.0, 0.2, 0.4, 0.6, 0.8, 1.0) {
    draw.line(P(x0, ym(v)), P(x0 - 10, ym(v)), stroke: (paint: black, thickness: 0.8pt))
    draw.content(P(x0 - 34, ym(v)), text(font: sans-font, size: 13pt, str(v)), anchor: "center", padding: 0pt)
  }
  // 内节点 2、7 处的红色虚线
  for t in (2, 7) {
    draw.line(P(xm(t), y0), P(xm(t), y1), stroke: (paint: rgb("#e41a1c"), thickness: 1.3pt, dash: (5pt, 3pt)))
  }
  // 夹紧节点向量：0,0,0,0,2,7,12,12,12,12
  let kn = (0, 0, 0, 0, 2, 7, 12, 12, 12, 12)
  let cols = (black, rgb("#e41a1c"), rgb("#4daf4a"), rgb("#377eb8"), rgb("#4dd0e1"), rgb("#d81b8c"))
  let dashes = (none, (6pt, 4pt), (1.5pt, 2pt), none, (6pt, 4pt), (1.5pt, 2pt))
  for i in range(6) {
    let pts = range(201).map(j => {
      let t = 0.001 + j * 11.998 / 200
      (xm(t), ym(bspline(t, kn, i, 4)))
    })
    let st = if dashes.at(i) == none { (paint: cols.at(i), thickness: 1.4pt) } else { (paint: cols.at(i), thickness: 1.4pt, dash: dashes.at(i)) }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st)
  }
  draw.content(P((x0 + x1) / 2, y1 + 64), text(font: sans-font, size: 13pt, "t"), anchor: "center", padding: 0pt)
})
