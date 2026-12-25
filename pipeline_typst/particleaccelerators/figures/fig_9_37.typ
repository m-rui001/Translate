// 图 9.27  在 PU 处观测到的缺陷闭轨与 SVDOC 校正后闭轨（左 H、右 V，SVDOrbits.out）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 5.10cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt)
#let W = 1358
#let H = 462
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
// 标记绘制：kind = "sq-open"（红方框）、"dot"（红实心圆）、"sq-fill"（绿实心方框）、"circ-open"（蓝空心圆）
#let marker(x, y, kind, s: 4.5) = {
  let pos = P(x, y)
  if kind == "sq-open" {
    draw.rect((pos.at(0) - s * u, pos.at(1) - s * u), (pos.at(0) + s * u, pos.at(1) + s * u), fill: white, stroke: (paint: rgb("#c0392b"), thickness: 1pt))
  } else if kind == "dot" {
    draw.circle(pos, radius: s * u, fill: rgb("#9b1c1c"), stroke: none)
  } else if kind == "sq-fill" {
    draw.rect((pos.at(0) - s * u, pos.at(1) - s * u), (pos.at(0) + s * u, pos.at(1) + s * u), fill: rgb("#3aa845"), stroke: none)
  } else if kind == "circ-open" {
    draw.circle(pos, radius: s * u, fill: none, stroke: (paint: rgb("#2c5aa0"), thickness: 1pt))
  }
}
// 一帧面板：左 H；右 V
#let panel(ox, ow, oy0, oy1, xrange, yrange, ylab, title_extra) = {
  draw.rect(P(ox, oy0), P(ox + ow, oy1), stroke: (paint: black, thickness: 0.8pt), fill: none)
  let X(v) = ox + (v - xrange.at(0)) / (xrange.at(1) - xrange.at(0)) * ow
  let Y(v) = oy1 - (v - yrange.at(0)) / (yrange.at(1) - yrange.at(0)) * (oy1 - oy0)
  draw.line(P(ox, Y(0)), P(ox + ow, Y(0)), stroke: (paint: black, thickness: 0.6pt))
  // x 轴：PU 编号 0..25
  for k in range(0, 6) {
    let v = k * 5
    draw.line(P(X(v), oy1), P(X(v), oy1 - 6), stroke: 0.5pt)
    draw.line(P(X(v), oy0), P(X(v), oy0 + 6), stroke: 0.5pt)
    draw.content(P(X(v), oy1 + 14), anchor: "center", text(7.5pt)[#v])
  }
  for k in range(0, 5) {
    let v = k * 0.5
    draw.line(P(ox, Y(v)), P(ox + 6, Y(v)), stroke: 0.5pt)
    draw.line(P(ox + ow, Y(v)), P(ox + ow - 6, Y(v)), stroke: 0.5pt)
    draw.content(P(ox - 5, Y(v)), anchor: "east", text(7.5pt)[#(if k == 0 { "0" } else { str(v) })])
    draw.content(P(ox + ow + 5, Y(v)), anchor: "west", text(7.5pt)[#(if k == 0 { "0" } else { str(v) })])
  }
  draw.content(P((ox + ow) / 2, oy1 + 32), anchor: "center", text(9pt)[PU 数目])
  draw.content(P(ox - 34, (oy0 + oy1) / 2), anchor: "center", text(9pt, rotate(-90deg)[#ylab]))
  draw.content(P(ox + ow + 32, (oy0 + oy1) / 2), anchor: "center", text(9pt, rotate(90deg)[#ylab]))
  draw.content(P(ox + ow / 2, oy0 - 12), anchor: "center", text(9.5pt)[SVD Orbits, 来自 SVDOC->zgoubi.SVDOrbits.out])
  return p => (X(p.at(0)), Y(p.at(1)))
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ============ 左面板：H 平面 ============
  let m1 = panel(64, 562, 40, 405, (0.45, 24.9), (-1.45, 1.5), [x [cm]], "H")
  // 非校正 H（红空心方框）
  let h_nc = ((1, -0.94), (2, 1.45), (3, 0.03), (5, 0.07), (6, -0.45), (8, -0.99), (9, 0.06), (10, 0.18),
    (12, 0.19), (14, -0.98), (15, 0.03), (17, 0.29), (19, 0.27), (20, -0.41), (21, 0.04), (24, 0.04))
  for p in h_nc { let q = m1(p); marker(q.at(0), q.at(1), "sq-open") }
  // 校正后 H（红实心圆）
  let h_c = ((1, 0.02), (2, 0.04), (3, 0.03), (4, 0.02), (5, 0.04), (6, 0.03), (7, 0.03), (8, 0.04),
    (9, 0.03), (10, 0.03), (11, 0.04), (12, 0.03), (13, 0.04), (14, 0.03), (15, 0.03), (16, 0.03),
    (17, 0.04), (18, 0.03), (19, 0.04), (20, 0.03), (21, 0.03), (22, 0.03), (23, 0.03), (24, 0.03))
  for p in h_c { let q = m1(p); marker(q.at(0), q.at(1), "dot") }
  // 非校正 V（蓝空心圆）
  let v_nc = ((1, 0.83), (2, 1.28), (5, 0.08), (6, 0.11), (7, 0.04), (9, 1.32), (11, 0.98), (14, -0.60),
    (15, 0.06), (17, -0.62), (19, 0.29), (21, -0.49), (23, -0.60), (24, -0.89))
  for p in v_nc { let q = m1(p); marker(q.at(0), q.at(1), "circ-open") }
  // 校正后 V（绿实心方框）
  let v_c = ((1, 0.0), (2, 0.0), (3, 0.0), (4, 0.0), (5, 0.0), (6, 0.0), (7, 0.0), (8, 0.0), (9, 0.0),
    (10, 0.0), (11, 0.0), (12, 0.0), (13, 0.0), (14, 0.0), (15, 0.0), (16, 0.0), (17, 0.0),
    (18, 0.0), (19, 0.0), (20, 0.0), (21, 0.0), (22, 0.0), (23, 0.0), (24, 0.0))
  for p in v_c { let q = m1(p); marker(q.at(0), q.at(1), "sq-fill") }
  // 图例
  let leg(x0, y0, kind, lab) = { marker(x0, y0, kind); draw.content(P(x0 + 12, y0), anchor: "west", text(7pt)[#lab]) }
  leg(290, 372, "sq-open", [H，未校正])
  leg(420, 372, "sq-fill", [V，校正后])
  leg(290, 390, "circ-open", [V，未校正])
  leg(420, 390, "dot", [H，校正后])

  // ============ 右面板：V 平面 ============
  let m2 = panel(752, 570, 40, 405, (0.45, 24.9), (-1.0, 1.5), [y [cm]], "V")
  let r_nc = ((1, 0.68), (2, -0.62), (4, 0.42), (5, 0.48), (6, 0.47), (7, 0.62), (9, -0.34), (10, 0.18),
    (12, 0.72), (14, 0.22), (15, 1.31), (17, 0.02), (19, 1.08), (20, 0.48), (21, -0.42), (23, -0.49))
  for p in r_nc { let q = m2(p); marker(q.at(0), q.at(1), "sq-open") }
  let r_c = ((2, -0.41), (3, 0.16), (4, 0.48), (5, 0.47), (6, 0.62), (7, 0.67), (8, 0.38), (9, -0.14),
    (11, -0.09), (12, 0.04), (13, 0.19), (15, 0.26), (16, 0.09), (17, 0.63), (19, 0.50), (21, 0.33),
    (22, -0.17), (23, -0.41))
  for p in r_c { let q = m2(p); marker(q.at(0), q.at(1), "dot") }
  let b_nc = ((2, 0.88), (3, 0.80), (7, 1.34), (8, 0.90), (14, 0.72), (17, -0.34), (21, -0.42), (23, -0.24))
  for p in b_nc { let q = m2(p); marker(q.at(0), q.at(1), "circ-open") }
  let g_c = ((1, -0.11), (2, -0.12), (3, -0.11), (4, -0.14), (5, -0.12), (6, 0.03), (7, 0.09), (12, 0.02),
    (14, 0.0), (18, 0.83), (21, -0.17), (23, -0.4))
  for p in g_c { let q = m2(p); marker(q.at(0), q.at(1), "sq-fill") }
  leg(986, 372, "sq-open", [H，未校正])
  leg(1116, 372, "sq-fill", [H，校正后])
  leg(986, 390, "circ-open", [V，未校正])
  leg(1116, 390, "dot", [V，校正后])
})
