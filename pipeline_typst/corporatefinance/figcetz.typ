#import "@preview/cetz:0.5.3": canvas, draw

#let fbox(x, y, w, h, fill, txt, size: 8.2pt, tc: white, stroke: none) = {
  draw.rect((x, y), (x + w, y + h), fill: fill, stroke: stroke, radius: 0.06)
  draw.content((x + w/2, y + h/2), text(size: size, fill: tc, weight: "bold", align(center, txt)), anchor: "center")
}
#let fcirc(x, y, r, fill, txt, size: 8pt, tc: white, stroke: none) = {
  draw.circle((x, y), radius: r, fill: fill, stroke: stroke)
  draw.content((x, y), text(size: size, fill: tc, weight: "bold", align(center, txt)), anchor: "center")
}
#let arr(a, b, color: luma(40), thick: 1.1pt) = draw.line(a, b, stroke: (paint: color, thickness: thick), mark: (end: "triangle"))

// 图 1.1 综合价值
#let fig-1-1() = canvas({
  import draw: *
  fcirc(3.55, 2.25, 0.52, luma(35), [FV], size: 9pt)
  fcirc(2.85, 1.18, 0.52, rgb("#d94b3d"), [SV], size: 9pt)
  fcirc(4.25, 1.18, 0.52, rgb("#46b26b"), [EV], size: 9pt)
  content((0.1, 2.35), text(size: 8.8pt, weight: "bold")[综合价值 IV], anchor: "west")
  content((0.1, 1.5), text(size: 8.8pt, "= FV + SV + EV"), anchor: "west")
})

// 图 1.9 改善 S 和 E 对价值的预期影响
#let fig-1-9() = canvas({
  import draw: *
  fbox(3.55, 3.55, 1.45, 0.7, rgb("#c46a1e"), [预期影响], size: 8pt)
  fbox(2.55, 2.6, 1.35, 0.7, rgb("#d37a2a"), [短期], size: 8pt)
  fbox(4.45, 2.6, 1.35, 0.7, rgb("#d37a2a"), [长期], size: 8pt)
  arr((3.85, 3.55), (3.2, 3.3), thick: 0.9pt)
  arr((4.55, 3.55), (5.05, 3.3), thick: 0.9pt)
  fbox(1.2, 1.9, 1.45, 0.65, rgb("#2f5b9e"), [价值流], size: 8pt)
  fbox(1.2, 0.95, 1.45, 0.65, rgb("#2f5b9e"), [资本成本], size: 8pt)
  fbox(0.05, 1.45, 0.85, 0.65, rgb("#2f5b9e"), [S 与 E], size: 7.4pt)
  fbox(1.2, 0.05, 1.45, 0.65, rgb("#2f5b9e"), [价值], size: 8pt)
  arr((0.9, 2.25), (1.2, 2.35), thick: 0.9pt)
  arr((0.9, 1.35), (1.2, 1.25), thick: 0.9pt)
  content((1.92, 1.7), text(size: 9pt)[÷], anchor: "center")
  content((1.92, 0.75), text(size: 9pt)[=], anchor: "center")
  content((3.23, 2.25), text(size: 9pt, weight: "bold")[未定], anchor: "center")
  content((3.23, 1.3), text(size: 9pt, weight: "bold")[较低], anchor: "center")
  content((3.23, 0.4), text(size: 9pt, weight: "bold")[未定], anchor: "center")
  content((5.1, 2.25), text(size: 9pt, weight: "bold")[较高], anchor: "center")
  content((5.1, 1.3), text(size: 9pt, weight: "bold")[较低], anchor: "center")
  content((5.1, 0.4), text(size: 9pt, weight: "bold")[较高], anchor: "center")
})

// 图 2.6 双重重要性与社会/环境影响内部化
#let fig-2-6() = canvas({
  import draw: *
  fcirc(1.15, 1.25, 0.6, rgb("#2f5b9e"), [社会与\ 自然], size: 7.2pt)
  fcirc(3.5, 1.25, 0.6, rgb("#2f5b9e"), [商业与\ 财务价值], size: 7.2pt)
  line((1.75, 1.45), (2.9, 1.45), stroke: 1.0pt, mark: (end: "triangle"))
  line((2.9, 1.05), (1.75, 1.05), stroke: 1.0pt, mark: (end: "triangle"))
  content((2.32, 1.68), text(size: 6.6pt)[依赖], anchor: "center")
  content((2.32, 0.82), text(size: 6.6pt)[影响], anchor: "center")
  content((0.55, 2.35), text(size: 7pt)[向内], anchor: "center")
  content((4.15, 2.35), text(size: 7pt)[向外], anchor: "center")
  content((2.35, 2.35), text(size: 7pt, weight: "bold")[内部化率], anchor: "center")
  line((0.95, 2.18), (1.35, 1.86), stroke: 0.7pt, mark: (end: "triangle"))
  line((3.75, 2.18), (3.35, 1.86), stroke: 0.7pt, mark: (end: "triangle"))
})

// 期权图辅助
#let optplot(pts, ymin, ymax, ylab, color: rgb("#2f5b9e"), x0: 0.95, x1: 8.15, y0: 0.88, y1: 4.5) = {
  let xmap(v) = x0 + v / 20 * (x1 - x0)
  let ymap(v) = y0 + (v - ymin) / (ymax - ymin) * (y1 - y0)
  // 网格
  for k in range(0, 5) {
    let yy = y0 + k / 4 * (y1 - y0)
    draw.line((x0, yy), (x1, yy), stroke: 0.25pt + luma(215))
  }
  // 坐标轴
  draw.line((x0, y0), (x1, y0), stroke: 0.8pt + luma(30))
  draw.line((x0, y0), (x0, y1), stroke: 0.8pt + luma(30))
  // 刻度
  for v in range(0, 21, step: 2) {
    let xx = xmap(v)
    draw.line((xx, y0), (xx, y0 - 0.08), stroke: 0.6pt + luma(30))
    draw.content((xx, y0 - 0.2), text(size: 5.8pt)[#v], anchor: "north")
  }
  // y 刻度
  let ticks = ()
  for v in range(-12, 13, step: 4) {
    if v >= ymin and v <= ymax { ticks.push(v) }
  }
  if not ticks.contains(ymax) { ticks.push(ymax) }
  for v in ticks {
    let yy = ymap(v)
    draw.line((x0 - 0.08, yy), (x0, yy), stroke: 0.6pt + luma(30))
    draw.content((x0 - 0.14, yy), text(size: 5.8pt)[#v], anchor: "east")
  }
  // 曲线分段
  let P = pts.map(((a, b)) => (xmap(a), ymap(b)))
  for i in range(P.len() - 1) {
    draw.line(P.at(i), P.at(i+1), stroke: (paint: color, thickness: 1.6pt))
  }
  draw.content(((x0 + x1) / 2, 0.08), text(size: 7.2pt)[标的资产价值：小麦价格], anchor: "south")
  draw.content((0.06, (y0 + y1) / 2), text(size: 7.2pt)[#ylab], anchor: "west")
}

#let fig-19-2() = canvas({ optplot(((0, 0), (10, 0), (20, 9.7)), -2, 12, [收益], color: rgb("#c0392b")) })
#let fig-19-3() = canvas({ optplot(((0, -0.3), (10, -0.3), (20, 9.7)), -2, 12, [利润], color: rgb("#2f5b9e")) })
#let fig-19-4() = canvas({ optplot(((0, 0), (10, 0), (20, -9.7)), -12, 2, [收益], color: rgb("#c0392b")) })
#let fig-19-5() = canvas({ optplot(((0, 0.3), (10, 0.3), (20, -9.4)), -12, 2, [利润], color: rgb("#c0392b")) })
#let fig-19-6() = canvas({ optplot(((0, 9.7), (10, 0), (20, 0)), 0, 12, [收益], color: rgb("#2f5b9e")) })
#let fig-19-7() = canvas({ optplot(((0, -9.7), (10, 0), (20, 0)), -12, 2, [收益], color: rgb("#c0392b")) })
