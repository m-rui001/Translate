// ============================================================
// 图 4.2 P91 钢 600°C 蠕变速率—应变曲线（双对数）
// 原图：figures/fig4.2.png。四条应力：180/150/130/110 MPa。
// 实线/虚线为 φΩ 模型，散点为实验值。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1064
#let H = 671
#let k = kit(W, H, wcm: 12.8)
#let (P, ln, pl, txt, marker, lmap, lgmap) = (k.P, k.ln, k.pl, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.8cm, height: 671 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X(v) = lgmap(v, 0.02, 25, 95, 815)
  let Y(v) = lgmap(v, 2e-10, 5e-6, 560, 30)
  // 坐标框
  ln((95, 30), (815, 30), stroke: st(ink, 0.75pt))
  ln((815, 30), (815, 560), stroke: st(ink, 0.75pt))
  ln((95, 560), (815, 560), stroke: st(ink, 0.75pt))
  ln((95, 30), (95, 560), stroke: st(ink, 0.75pt))
  // 刻度
  for (v, lab) in ((0.05, [0.05]), (0.1, [0.1]), (0.5, [0.5]), (1, [1]), (5, [5]), (10, [10])) {
    let px = X(v)
    ln((px, 560), (px, 566), stroke: st(ink, 0.75pt))
    txt(px, 580, lab, size: 8.6pt)
  }
  for (v, lab) in ((1e-9, [$10^(-9)$]), (1e-8, [$10^(-8)$]), (1e-7, [$10^(-7)$]), (1e-6, [$10^(-6)$])) {
    let py = Y(v)
    ln((95, py), (89, py), stroke: st(ink, 0.75pt))
    txt(85, py, lab, size: 8.6pt, anchor: "east")
  }
  // 模型曲线（φΩ）
  let m180 = ((0.35, 5.2e-7), (0.55, 3.2e-7), (0.9, 1.9e-7), (1.4, 1.4e-7), (2.2, 1.7e-7), (4, 3.2e-7), (8, 1.0e-6), (14, 2.6e-6))
  pl(m180.map(q => (X(q.at(0)), Y(q.at(1)))), stroke: st(rgb("#b050a0"), 1.8pt, dash: "dash-dotted"))
  let m150 = ((0.25, 2.6e-7), (0.5, 1.1e-7), (0.9, 5.2e-8), (1.5, 3.0e-8), (2.4, 3.8e-8), (4, 9e-8), (7, 3.4e-7), (11, 9e-7))
  pl(m150.map(q => (X(q.at(0)), Y(q.at(1)))), stroke: st(rgb("#111111"), 1.8pt, dash: "dashed"))
  let m130 = ((0.035, 7.5e-8), (0.1, 4.2e-8), (0.3, 2.2e-8), (0.8, 1.3e-8), (1.5, 1.0e-8), (2.5, 1.4e-8), (4, 4e-8), (7, 2.2e-7), (11, 9e-7))
  pl(m130.map(q => (X(q.at(0)), Y(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.8pt))
  let m110 = ((0.035, 6.5e-8), (0.08, 2.4e-8), (0.2, 8e-9), (0.5, 3.2e-9), (1.0, 2.2e-9), (1.7, 2.6e-9), (2.8, 6e-9), (4.5, 2.2e-8), (6.5, 1.0e-7))
  pl(m110.map(q => (X(q.at(0)), Y(q.at(1)))), stroke: st(rgb("#b050a0"), 1.8pt, dash: "dotted"))
  // 实验点
  for (x, y) in ((0.65, 4.3e-7), (0.8, 2.6e-7), (1.0, 2.1e-7), (1.2, 1.7e-7), (1.5, 1.5e-7), (2.0, 1.6e-7), (2.8, 2.1e-7), (4.0, 3.4e-7), (5.5, 5.2e-7), (7.5, 8.5e-7), (10, 1.5e-6), (13, 2.6e-6)) {
    marker(X(x), Y(y), shape: "o", r: 3.4, col: rgb("#d62728"), fill: rgb("#d62728"), t: 0.6pt)
  }
  for (x, y) in ((0.035, 1.5e-6), (0.08, 7e-7), (0.5, 1.1e-7), (1.0, 3.2e-8), (1.4, 2.8e-8), (2.0, 3.2e-8), (3.0, 5e-8), (4.5, 1.1e-7), (6.5, 3e-7), (9, 8e-7)) {
    marker(X(x), Y(y), shape: "x", r: 3.6, col: rgb("#1f4e9c"), fill: none, t: 1.6pt)
  }
  for (x, y) in ((0.05, 2.0e-8), (0.12, 1.2e-8), (0.35, 6.2e-9), (0.7, 4.3e-9), (1.2, 3.4e-9), (1.8, 4.6e-9), (2.6, 9e-9), (4.0, 2.6e-8), (6.0, 8.5e-8), (9.5, 4e-7)) {
    marker(X(x), Y(y), shape: "o", r: 3.0, col: rgb("#9467bd"), fill: rgb("#9467bd"), t: 0.5pt)
  }
  for (x, y) in ((0.03, 3.4e-8), (0.06, 1.9e-8), (0.15, 6.2e-9), (0.35, 2.1e-9), (0.7, 1.05e-9), (1.3, 1.0e-9), (2.0, 1.5e-9), (3.0, 4.5e-9), (4.2, 3.2e-8), (5.6, 1.5e-7), (7.2, 4.2e-7)) {
    marker(X(x), Y(y), shape: "o", r: 3.0, col: rgb("#111111"), fill: rgb("#111111"), t: 0.5pt)
  }
  // 标题与轴标签
  txt(300, 50, [P91, 600°C], size: 13pt, fill: ink, anchor: "center", weight: "bold")
  txt(455, 630, [应变，%], size: 12pt, fill: ink, anchor: "center")
  txt(30, 300, [应变速率，1/s], size: 12pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  let lx = 845
  let ly = 150
  let lh = 43
  draw.rect(P(835, 118), P(1050, 545), stroke: st(ink, 0.7pt), fill: white)
  let rows = (
    ("dashdot", rgb("#b050a0"), "180 MPa  φΩ"),
    ("dotfill", rgb("#d62728"), "180 MPa 实验"),
    ("dash", rgb("#111111"), "150 MPa  φΩ"),
    ("x", rgb("#1f4e9c"), "150 MPa 实验"),
    ("line", rgb("#1f4e9c"), "130 MPa  φΩ"),
    ("dotfill", rgb("#9467bd"), "130 MPa 实验"),
    ("dotted", rgb("#b050a0"), "110 MPa  φΩ"),
    ("dotfill", rgb("#111111"), "110 MPa 实验"),
  )
  for (i, (kind, col, lab)) in rows.enumerate() {
    let cy = ly + i * lh
    if kind == "dotfill" {
      marker(lx + 24, cy, shape: "o", r: 3.4, col: col, fill: col, t: 0.6pt)
    } else if kind == "x" {
      marker(lx + 24, cy, shape: "x", r: 3.8, col: col, fill: none, t: 1.6pt)
    } else {
      ln((lx + 2, cy), (lx + 46, cy), stroke: st(col, 1.8pt, dash: if kind == "dashdot" { "dash-dotted" } else if kind == "dotted" { "dotted" } else if kind == "dash" { "dashed" } else { none }))
    }
    txt(lx + 56, cy, lab, size: 8.6pt, anchor: "west")
  }
})
