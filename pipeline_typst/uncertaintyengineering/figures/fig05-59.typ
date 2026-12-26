// =====================================================================
// 图 5.59 —— (a) |G_w^RL| 与 (b) |G_w^RLC| 频响（dB）随频率变化（40~140 Hz）
// 原图：figures/fig05-59.png（871×393）
// 说明：曲线含共振峰（约 76 Hz）与反共振谷（约 120 Hz）；按原图峰谷近似重建。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 871
#let H = 393
#let wcm = 14.5
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.50 * 1cm + 0.40 * 1cm, height: H * u * 1cm + 0.50 * 1cm + 0.40 * 1cm, margin: 0.45cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal", rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)
#let interp(x, tab) = {
  if x <= tab.at(0).at(0) { return tab.at(0).at(1) }
  for i in range(tab.len() - 1) {
    let a = tab.at(i)
    let b = tab.at(i + 1)
    if x <= b.at(0) {
      let k = (x - a.at(0)) / (b.at(0) - a.at(0))
      return a.at(1) + k * (b.at(1) - a.at(1))
    }
  }
  return tab.at(tab.len() - 1).at(1)
}
// 面板：ox 左界，ow 宽；f 40~140；dB -25~40
#let panel(ox, ow, uid) = {
  let X(f) = ox + (f - 40) / 100 * ow
  let Y(d) = 315 - (d + 25) / 65 * 286
  draw.line(P(ox, 315), P(ox + ow, 315), stroke: st(1pt, black))
  draw.line(P(ox, 315), P(ox, 24), stroke: st(1pt, black))
  draw.line(P(ox, Y(-25)), P(ox - 8, Y(-25)), stroke: st(0.8pt, black))
  txt(ox - 14, Y(-25), "-25", size: 12pt, anchor: "east")
  draw.line(P(ox, Y(40)), P(ox - 8, Y(40)), stroke: st(0.8pt, black))
  txt(ox - 14, Y(40), "40", size: 12pt, anchor: "east")
  draw.line(P(X(40), 315), P(X(40), 323), stroke: st(0.8pt, black))
  txt(X(40), 342, "40", size: 12pt)
  draw.line(P(X(140), 315), P(X(140), 323), stroke: st(0.8pt, black))
  txt(X(140), 342, "140", size: 12pt)
  txt(ox + ow / 2, 360, [频率 $f$（Hz）], size: 12.5pt, style: "italic")
  let curve(tab, t: 1pt, col: black, dash: none) = {
    let pts = ()
    for i in range(0, 1000) {
      let f = 40 + i * 0.1
      pts.push(P(X(f), Y(interp(f, tab))))
    }
    draw.line(..pts, stroke: (paint: col, thickness: t, dash: dash))
  }
  if uid == "a" {
    // 参考虚线
    for (d, label) in ((31, [$hat(G)_w$]), (15, [$hat(G)_w^"RL"$])) {
      draw.line(P(ox + 4, Y(d)), P(ox + ow, Y(d)), stroke: (paint: black, thickness: 0.7pt, dash: (7pt, 4pt)))
    }
    draw.content(P(ox - 4, Y(31) - 12), text(size: 12.5pt)[$hat(G)_w$], anchor: "east", padding: 0pt)
    draw.content(P(ox - 4, Y(15) - 12), text(size: 12.5pt)[$hat(G)_w^"RL"$], anchor: "east", padding: 0pt)
    // 四组曲线（黑实线、灰实线、黑虚线、黑点线）
    curve(((40, -11), (55, -5), (65, 2), (72, 11), (76, 19), (78, 12), (84, 5), (95, -2),
      (110, -6), (118, -10), (120, -23), (123, -4), (125, 12), (128, 4), (132, 0), (140, -8)),
      t: 1.3pt, col: rgb("#111111"))
    curve(((40, -11), (56, -5), (67, 2), (74, 7), (79, 6), (92, -2), (108, -7), (119, -12),
      (121, -20), (125, 7), (132, -1), (140, -8)), t: 0.9pt, col: rgb("#8a8a8a"))
    curve(((40, -11), (58, -1), (70, 7), (75, 11), (80, 7), (98, -3), (118, -9), (120, -22),
      (125, 10), (132, 0), (140, -8)), t: 0.9pt, col: rgb("#222222"), dash: (5pt, 3pt))
    curve(((40, -11), (56, -2), (68, 6), (74, 9), (80, 5), (98, -3), (118, -9), (120, -22),
      (125, 9), (132, 0), (140, -8)), t: 0.9pt, col: rgb("#222222"), dash: (1.2pt, 2pt))
    draw.content(P(4, (Y(-25) + Y(40)) / 2), text(size: 12.5pt)[#rotate(-90deg, reflow: true)[$|G_w^"RL"|$ in dB]], anchor: "center", padding: 0pt)
    txt(ox + ow / 2, 386, [(a)], size: 13pt)
  } else {
    // 参考虚线
    draw.line(P(ox + 4, Y(31)), P(ox + ow, Y(31)), stroke: (paint: black, thickness: 0.7pt, dash: (7pt, 4pt)))
    draw.line(P(ox + 4, Y(10)), P(ox + ow, Y(10)), stroke: (paint: black, thickness: 0.7pt, dash: (7pt, 4pt)))
    draw.content(P(ox - 4, Y(31) - 12), text(size: 12.5pt)[$hat(G)_w$], anchor: "east", padding: 0pt)
    draw.content(P(ox - 4, Y(10) - 12), text(size: 12.5pt)[$hat(G)_w^"RLC"$], anchor: "east", padding: 0pt)
    // 灰实线：主峰 30 dB，反共振谷 -23 dB
    curve(((40, -8), (55, 2), (67, 12), (74, 24), (76, 30), (78, 24), (85, 12), (95, 5),
      (105, 4), (115, 3), (120, -22), (123, -8), (126, 10), (129, 8), (133, 2), (140, -4)),
      t: 0.9pt, col: rgb("#8a8a8a"))
    // 黑/深灰虚线：平缓抬升后反共振
    curve(((40, -8), (55, -1), (70, 2), (85, 4), (100, 8), (112, 12), (119, 13), (120, -21),
      (124, -5), (127, 9), (132, 2), (140, -4)), t: 0.9pt, col: rgb("#555555"))
    curve(((40, -8), (55, -2), (70, -3), (85, -1), (100, 2), (112, 4), (119, 5), (120, -21),
      (124, -6), (127, 7), (132, 0), (140, -5)), t: 0.9pt, col: rgb("#555555"), dash: (5pt, 3pt))
    curve(((40, -8), (55, 0), (68, 1), (82, -1), (98, 1), (112, 3), (119, 3), (120, -22),
      (124, -6), (127, 6), (132, 0), (140, -5)), t: 0.9pt, col: rgb("#555555"), dash: (1.2pt, 2pt))
    draw.content(P(496, (Y(-25) + Y(40)) / 2), text(size: 12.5pt)[#rotate(-90deg, reflow: true)[$|G_w^"RLC"|$ in dB]], anchor:"center", padding: 0pt)
    txt(ox + ow / 2, 386, [(b)], size: 13pt)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  panel(82, 322, "a")
  panel(592, 278, "b")
})
