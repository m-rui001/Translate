// 图 14.2：定义在 (0, 12) 上、内节点为 3,6,9 的 7 个 4 阶 B 样条基函数
#import "../fig_common.typ": *
#let W = 1381
#let H = 1185
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 95.0
  let x1 = 1310.0
  let y0 = 80.0
  let y1 = 1040.0
  let vmax = 1.06
  let xm(t) = x0 + t / 12 * (x1 - x0)
  let ym(v) = y1 - v / vmax * (y1 - y0)
  draw.line(P(x0, y0), P(x1, y0), P(x1, y1), P(x0, y1), close: true, stroke: (paint: black, thickness: 1pt))
  for t in (0, 2, 4, 6, 8, 10, 12) {
    draw.line(P(xm(t), y1), P(xm(t), y1 + 12), stroke: (paint: black, thickness: 0.8pt))
    draw.content(P(xm(t), y1 + 38), text(font: sans-font, size: 13pt, str(t)), anchor: "center", padding: 0pt)
  }
  draw.content(P((x0 + x1) / 2, y1 + 82), text(font: sans-font, size: 15pt, "t"), anchor: "center", padding: 0pt)
  for v in (0.0, 0.2, 0.4, 0.6, 0.8, 1.0) {
    draw.line(P(x0, ym(v)), P(x0 - 12, ym(v)), stroke: (paint: black, thickness: 0.8pt))
    draw.content(P(x0 - 42, ym(v)), text(font: sans-font, size: 13pt, str(v)), anchor: "center", padding: 0pt)
  }
  // 内节点 3、6、9 处的红色虚线
  for t in (3, 6, 9) {
    draw.line(P(xm(t), y0), P(xm(t), y1), stroke: (paint: rgb("#e41a1c"), thickness: 1.3pt, dash: (6pt, 4pt)))
  }
  // 夹紧节点向量：0,0,0,0,3,6,9,12,12,12,12 -> 7 个 4 阶基函数
  let kn = (0, 0, 0, 0, 3, 6, 9, 12, 12, 12, 12)
  let cols = (black, rgb("#e41a1c"), rgb("#4daf4a"), rgb("#3b4cc0"), rgb("#56c1c1"), rgb("#d81b8c"), black)
  let dashes = (none, (5pt, 3pt), (1.6pt, 1.8pt), none, (5pt, 3pt), (1.6pt, 1.8pt), none)
  for i in range(7) {
    let pts = range(241).map(j => {
      let t = 0.001 + j * 11.998 / 240
      (xm(t), ym(bspline(t, kn, i, 4)))
    })
    let st = if dashes.at(i) == none { (paint: cols.at(i), thickness: 1.4pt) } else { (paint: cols.at(i), thickness: 1.4pt, dash: dashes.at(i)) }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st)
    // 采样点处的小“+”标记（步长 0.3）
    for j in range(1, 40) {
      let t = j * 0.3
      let px = xm(t)
      let py = ym(bspline(t, kn, i, 4))
      if py > y0 + 2 and py < y1 - 2 {
        draw.line(P(px - 6, py), P(px + 6, py), stroke: (paint: cols.at(i), thickness: 1.4pt))
        draw.line(P(px, py - 6), P(px, py + 6), stroke: (paint: cols.at(i), thickness: 1.4pt))
      }
    }
  }
})
