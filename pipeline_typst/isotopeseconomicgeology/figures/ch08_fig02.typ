// 图 8.2  250 °C 下 (A) Δ34S_H2S-fluid 与 (B) Δ13C_H2CO3-fluid 随 fO2 和 pH 变化
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.2
#let H = 7.8
#let c-ink = rgb("#1a1a1a")
#let c-grid = rgb("#e2e2e2")
#let c-gray = rgb("#8a8a8a")
#let c-graph = rgb("#c4c4c4")

#let ylab = rotate(-90deg, reflow: true, text(size: 9pt, weight: "bold")[$log f_("O"_2)$])

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect((0cm, 0cm), (W * 1cm, H * 1cm), fill: white, stroke: none)

  let panel(x0, title, tag) = {
    let w = 5.8
    let y0 = 0.95
    let h = 5.45
    let X(pH) = x0 + (pH - 2) / 8 * w
    let Y(v) = y0 + (v + 45) / 15 * h
    let pt(p) = (X(p.at(0)) * 1cm, Y(p.at(1)) * 1cm)
    let curve(pts, paint: c-ink, th: 1.1pt) = {
      draw.line(..pts.map(pt), stroke: (paint: paint, thickness: th, join: "round", cap: "round"))
    }
    let lab(pH, v, s, size: 8.6pt, fill: c-ink, anchor: "center", style: "normal") = {
      draw.content((X(pH) * 1cm, Y(v) * 1cm), anchor: anchor,
        text(size: size, fill: fill, style: style)[#s])
    }

    // 面板标题
    draw.content(((x0 + w / 2) * 1cm, 7.02cm), anchor: "center", text(size: 9.2pt)[#title])

    // 网格、刻度和图框
    for v in (-45, -40, -35, -30) {
      draw.line((x0 * 1cm, Y(v) * 1cm), ((x0 + w) * 1cm, Y(v) * 1cm), stroke: (paint: c-grid, thickness: 0.45pt))
      draw.line(((x0 - 0.08) * 1cm, Y(v) * 1cm), (x0 * 1cm, Y(v) * 1cm), stroke: 0.6pt + c-ink)
      draw.content(((x0 - 0.13) * 1cm, Y(v) * 1cm), anchor: "east", text(size: 7.6pt)[#str(v)])
    }
    for v in (2, 4, 6, 8, 10) {
      draw.line((X(v) * 1cm, y0 * 1cm), (X(v) * 1cm, (y0 + h) * 1cm), stroke: (paint: c-grid, thickness: 0.45pt))
      draw.line((X(v) * 1cm, y0 * 1cm), (X(v) * 1cm, (y0 - 0.08) * 1cm), stroke: 0.6pt + c-ink)
      draw.content((X(v) * 1cm, (y0 - 0.14) * 1cm), anchor: "north", text(size: 7.6pt)[#str(v)])
    }
    draw.rect((x0 * 1cm, y0 * 1cm), ((x0 + w) * 1cm, (y0 + h) * 1cm), stroke: 0.8pt + c-ink)
    draw.content(((x0 + w / 2) * 1cm, 0.32cm), anchor: "center", text(size: 8.4pt)[pH])
    draw.content(((x0 - 0.6) * 1cm, (y0 + h / 2) * 1cm), anchor: "center", ylab)
    lab(2.35, -44.2, tag, size: 10.5pt, anchor: "center")
  }

  // ==================== A：硫 ====================
  let xA = 1.15
  panel(xA, [（A）硫（$Delta^(34) "S"_("H" 2 "S-fluid")$）], [A])
  let w = 5.8
  let y0 = 0.95
  let h = 5.45
  let XA(pH) = xA + (pH - 2) / 8 * w
  let YA(v) = y0 + (v + 45) / 15 * h
  let P(p) = (XA(p.at(0)) * 1cm, YA(p.at(1)) * 1cm)

  // 细等值线（Pyrite 区）
  let contours = (
    ((2, -31.8), (3, -32.9), (4, -34.0), (5, -34.9), (6, -35.6), (7, -36.4), (8, -36.9), (9, -37.2), (10, -37.4)),
    ((2, -32.2), (3, -33.3), (4, -34.4), (5, -35.3), (6, -36.0), (7, -36.8), (8, -37.3), (9, -37.6), (10, -37.8)),
    ((2, -32.6), (3, -33.7), (4, -34.8), (5, -35.7), (6, -36.4), (7, -37.2), (8, -37.7), (9, -38.0), (10, -38.2)),
    ((2, -33.0), (3, -34.1), (4, -35.2), (5, -36.1), (6, -36.8), (7, -37.6), (8, -38.1), (9, -38.4), (10, -38.5)),
    ((2, -33.4), (3, -34.5), (4, -35.6), (5, -36.5), (6, -37.2), (7, -38.0), (8, -38.4), (9, -38.7), (10, -38.8)),
  )
  for c in contours { draw.line(..c.map(P), stroke: (paint: c-gray, thickness: 0.45pt)) }
  for (pH, v, s) in ((3.4, -33.6, "-10‰"), (4.6, -35.4, "-1‰"), (5.4, -34.7, "-23‰"), (7.5, -36.8, "-20‰"), (6.7, -37.7, "1‰"), (8.5, -37.7, "-5‰")) {
    draw.content((XA(pH) * 1cm, YA(v) * 1cm), anchor: "center", text(size: 6.8pt, fill: c-ink)[#s])
  }

  // 相边界
  draw.line(..((2, -31.2), (3, -32.4), (4, -33.5), (5, -34.3), (6, -34.9), (6.6, -35.0), (7.05, -35.2), (7.12, -36.0), (7.15, -37.2), (7.15, -38.6)).map(P), stroke: (paint: c-ink, thickness: 1.15pt, join: "round"))
  draw.line(P((7.05, -35.0)), P((10, -35.0)), stroke: 1.05pt + c-ink)
  draw.line(..((2, -39.7), (5.8, -39.7), (6.2, -39.65), (6.55, -39.5), (6.85, -39.2), (7.05, -38.9), (7.15, -38.6)).map(P), stroke: (paint: c-ink, thickness: 1.15pt, join: "round"))
  draw.line(..((7.15, -38.6), (7.4, -40.2), (7.8, -42.4), (8.15, -44.2), (8.4, -45)).map(P), stroke: 1.15pt + c-ink)

  // 矿物区标注
  draw.content((XA(8.2) * 1cm, YA(-32.5) * 1cm), anchor: "center", text(size: 9pt)[赤铁矿])
  draw.content((XA(3.7) * 1cm, YA(-37.2) * 1cm), anchor: "center", text(size: 9.4pt)[黄铁矿])
  draw.content((XA(3.7) * 1cm, YA(-42.8) * 1cm), anchor: "center", text(size: 9.4pt)[磁黄铁矿])
  draw.content((XA(8.35) * 1cm, YA(-43.2) * 1cm), anchor: "center", text(size: 9.4pt)[磁铁矿])

  // ==================== B：碳 ====================
  let xB = 8.35
  panel(xB, [（B）碳（$Delta^(13) "C"_("H" 2 "CO" 3 "-fluid")$）], [B])
  let XB(pH) = xB + (pH - 2) / 8 * w
  let YB(v) = y0 + (v + 45) / 15 * h
  let Q(p) = (XB(p.at(0)) * 1cm, YB(p.at(1)) * 1cm)

  // 灰色石墨稳定区
  let gtop = ((2, -36.8), (4, -36.8), (6, -36.9), (7.0, -37.1), (7.8, -37.5), (8.6, -38.2), (9.3, -39.0), (10, -39.8))
  let gbot = ((10, -39.8), (8.5, -39.8), (6.5, -39.9), (2, -39.9))
  draw.line(..(gtop + gbot).map(Q), close: true, fill: c-graph, stroke: none)
  for c in (
    ((2, -37.3), (4, -37.3), (6, -37.4), (7.5, -37.9), (8.5, -38.4), (9.5, -39.2), (10, -39.6)),
    ((2, -38.3), (4, -38.3), (6, -38.4), (7.5, -38.8), (8.5, -39.2), (9.5, -39.6), (10, -39.7)),
    ((2, -38.8), (4, -38.8), (6, -38.8), (7.5, -39.2), (8.5, -39.5), (9.5, -39.7), (10, -39.8)),
  ) { draw.line(..c.map(Q), stroke: (paint: c-gray, thickness: 0.4pt)) }
  for (pH, v, s) in ((4.8, -37.35, "1‰"), (4.1, -38.25, "20‰"), (4.1, -38.85, "28‰"), (6.1, -37.65, "10‰"), (8.0, -37.75, "5‰")) {
    draw.content((XB(pH) * 1cm, YB(v) * 1cm), anchor: "center", text(size: 6.6pt, fill: c-ink)[#s])
  }

  // 相边界
  draw.line(..((2, -31.8), (3, -32.8), (4, -33.8), (5, -34.7), (6, -35.4), (6.5, -35.9), (6.9, -36.6), (7.1, -37.5), (7.15, -38.5), (7.15, -39.5)).map(Q), stroke: (paint: c-ink, thickness: 1.15pt, join: "round"))
  draw.line(Q((7.05, -35.0)), Q((10, -35.0)), stroke: 1.05pt + c-ink)
  draw.line(..((7.15, -39.5), (7.45, -40.6), (7.9, -42.5), (8.2, -44.2), (8.4, -45)).map(Q), stroke: 1.15pt + c-ink)
  draw.line(..gtop.map(Q), stroke: 0.85pt + c-ink)
  draw.line(Q((2, -39.9)), Q((7.15, -39.9)), stroke: 1.1pt + c-ink)

  // 矿物区标注
  draw.content((XB(8.15) * 1cm, YB(-32.5) * 1cm), anchor: "center", text(size: 9pt)[赤铁矿])
  draw.content((XB(3.5) * 1cm, YB(-36.0) * 1cm), anchor: "center", text(size: 9.4pt)[黄铁矿])
  draw.content((XB(5.1) * 1cm, YB(-38.75) * 1cm), anchor: "center", text(size: 9pt, style: "italic")[石墨])
  draw.content((XB(3.7) * 1cm, YB(-42.8) * 1cm), anchor: "center", text(size: 9.4pt)[磁黄铁矿])
  draw.content((XB(8.35) * 1cm, YB(-43.2) * 1cm), anchor: "center", text(size: 9.4pt)[磁铁矿])
})
