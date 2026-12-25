// ============================================================
// 图 4.6 Sanicro 25 750°C 蠕变速率—应变曲线（双对数）
// 原图：figures/fig4.6.png。四条应力：180/200/220/240 MPa。
// 实线/虚线为 φΩ 模型，散点为实验值。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1064
#let H = 794
#let k = kit(W, H, wcm: 13.0)
#let (P, ln, pl, txt, marker, lmap, lgmap) = (k.P, k.ln, k.pl, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 13.0cm, height: 794 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X(v) = lgmap(v, 0.003, 20, 95, 815)
  let Y(v) = lgmap(v, 1e-9, 2e-5, 690, 30)
  // 坐标框
  ln((95, 30), (815, 30), stroke: st(ink, 0.75pt))
  ln((815, 30), (815, 690), stroke: st(ink, 0.75pt))
  ln((95, 690), (815, 690), stroke: st(ink, 0.75pt))
  ln((95, 30), (95, 690), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0.01, [$10^(-2)$]), (0.1, [$10^(-1)$]), (1, [$10^0$]), (10, [$10^1$])) {
    let px = X(v)
    ln((px, 690), (px, 697), stroke: st(ink, 0.75pt))
    txt(px, 713, lab, size: 9.0pt)
  }
  for (v, lab) in ((1e-8, [$10^(-8)$]), (1e-7, [$10^(-7)$]), (1e-6, [$10^(-6)$]), (1e-5, [$10^(-5)$])) {
    let py = Y(v)
    ln((95, py), (88, py), stroke: st(ink, 0.75pt))
    txt(83, py, lab, size: 9.0pt, anchor: "east")
  }
  // 模型曲线
  let m180 = ((0.02, 3.2e-7), (0.05, 1.2e-7), (0.15, 3.6e-8), (0.4, 1.7e-8), (0.9, 1.5e-8), (1.8, 2.4e-8), (3.5, 7.5e-8), (6, 3.2e-7), (10, 1.4e-6), (16, 4.5e-6))
  pl(m180.map(q => (X(q.at(0)), Y(q.at(1)))), stroke: st(rgb("#b050a0"), 1.9pt, dash: "dash-dotted"))
  let m200 = ((0.03, 1.1e-7), (0.08, 4.2e-8), (0.25, 1.4e-8), (0.7, 5.6e-9), (1.5, 4.2e-9), (3, 7.2e-9), (5.5, 3.0e-8), (9, 1.8e-7), (14, 9e-7))
  pl(m200.map(q => (X(q.at(0)), Y(q.at(1)))), stroke: st(rgb("#111111"), 1.9pt, dash: "dashed"))
  let m220 = ((0.12, 2.4e-7), (0.3, 8.5e-8), (0.8, 2.8e-8), (1.8, 1.6e-8), (3.2, 2.0e-8), (5.0, 5.2e-8), (7.5, 2.4e-7), (10, 8.5e-7))
  pl(m220.map(q => (X(q.at(0)), Y(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.9pt))
  let m240 = ((0.015, 6.8e-8), (0.04, 3.6e-8), (0.12, 1.6e-8), (0.4, 7.2e-9), (0.9, 5.2e-9), (1.8, 8.5e-9), (3.2, 3.2e-8), (5.2, 2.0e-7), (7.5, 1.1e-6))
  pl(m240.map(q => (X(q.at(0)), Y(q.at(1)))), stroke: st(rgb("#b050a0"), 1.9pt, dash: "dotted"))
  // 实验点
  for (x, y) in ((0.2, 6.0e-7), (0.6, 4.4e-7), (1.2, 3.3e-7), (2.2, 4.0e-7), (3.5, 6.8e-7), (5.2, 1.4e-6), (7.2, 3.1e-6), (9.5, 6.8e-6)) {
    marker(X(x), Y(y), shape: "o", r: 3.4, col: rgb("#d62728"), fill: rgb("#d62728"), t: 0.5pt)
  }
  for (x, y) in ((0.007, 5.5e-7), (0.06, 2.4e-7), (0.2, 5.6e-8), (0.8, 2.4e-8), (1.6, 2.8e-8), (3.0, 5.2e-8), (5.0, 1.5e-7), (8.0, 5.2e-7)) {
    marker(X(x), Y(y), shape: "x", r: 3.6, col: rgb("#1f4e9c"), fill: none, t: 1.5pt)
  }
  for (x, y) in ((0.6, 1.2e-6), (1.1, 4.8e-7), (1.8, 3.0e-7), (3.0, 2.7e-7), (4.6, 4.4e-7), (7.0, 1.1e-6), (9.5, 2.8e-6)) {
    marker(X(x), Y(y), shape: "o", r: 3.0, col: rgb("#b050a0"), fill: rgb("#b050a0"), t: 0.4pt)
  }
  for (x, y) in ((0.3, 1.1e-6), (0.8, 3.6e-7), (1.6, 2.1e-7), (2.8, 1.8e-7), (4.5, 3.0e-7), (6.8, 8.5e-7), (9.2, 2.4e-6), (12, 6.5e-6)) {
    marker(X(x), Y(y), shape: "o", r: 3.0, col: rgb("#111111"), fill: rgb("#111111"), t: 0.4pt)
  }
  // 标题与轴标签
  txt(330, 55, [Sanicro 25], size: 13pt, fill: ink, anchor: "center", weight: "bold")
  txt(455, 770, [应变，%], size: 12pt, fill: ink, anchor: "center")
  txt(30, 360, [应变速率，1/s], size: 12pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  let lx = 845
  let ly = 180
  let lh = 45
  draw.rect(P(835, 150), P(1050, 560), stroke: st(ink, 0.7pt), fill: white)
  let rows = (
    ("dashdot", rgb("#b050a0"), "180 MPa  φΩ"),
    ("dotfill", rgb("#d62728"), "180 MPa 实验"),
    ("dash", rgb("#111111"), "200 MPa  φΩ"),
    ("x", rgb("#1f4e9c"), "200 MPa 实验"),
    ("line", rgb("#1f4e9c"), "220 MPa  φΩ"),
    ("dotfill", rgb("#b050a0"), "220 MPa 实验"),
    ("dotted", rgb("#b050a0"), "240 MPa  φΩ"),
    ("dotfill", rgb("#111111"), "240 MPa 实验"),
  )
  for (i, (kind, col, lab)) in rows.enumerate() {
    let cy = ly + i * lh
    if kind == "dotfill" {
      marker(lx + 24, cy, shape: "o", r: 3.2, col: col, fill: col, t: 0.5pt)
    } else if kind == "x" {
      marker(lx + 24, cy, shape: "x", r: 3.8, col: col, fill: none, t: 1.5pt)
    } else {
      ln((lx + 2, cy), (lx + 46, cy), stroke: st(col, 1.9pt, dash: if kind == "dashdot" { "dash-dotted" } else if kind == "dotted" { "dotted" } else if kind == "dash" { "dashed" } else { none }))
    }
    txt(lx + 56, cy, lab, size: 8.8pt, anchor: "west")
  }
})
