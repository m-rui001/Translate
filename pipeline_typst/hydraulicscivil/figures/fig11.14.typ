// =====================================================================
// 图 11.14 —— 不同扬程的管道特性与实验测定的泵特性曲线
// 原图：figures/fig11.14.png（922×920，上部表格与正文残留已裁去 y<280）
// 黑色实线为实测泵特性曲线，虚线族为不同几何扬程下的管道特性，
// 方块为各工作点。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 922
#let Y0 = 280
#let H = 640
#let k = kit(W, H, wcm: 12.5)
#let (P, rect, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)

#set page(width: 12.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

// 原图坐标 y ∈ [280,920]，换算为裁剪后坐标
#let Q(x, y) = P(x, y - Y0)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 绘图区边框：x∈[0,1.5e-4] 对应像素 117..842，y∈[0,0.8] 对应像素 843..308
  let X(v) = 117 + v * (842 - 117)
  let Y(v) = 843 - v * (843 - 308) / 0.8

  // 网格与边框
  for v in (0, 0.2, 0.4, 0.6, 0.8, 1.0, 1.2, 1.4) {
    draw.line(Q(X(v / 1e4), 308), Q(X(v / 1e4), 843), stroke: st(rgb("#c8c8c8"), 0.8pt))
    draw.line(Q(117, Y(v / 4)), Q(842, Y(v / 4)), stroke: st(rgb("#c8c8c8"), 0.8pt))
  }
  // 刻度与标签
  for (v, lab) in ((0, "0.0E+00"), (2, "2.0E-05"), (4, "4.0E-05"), (6, "6.0E-05"),
    (8, "8.0E-05"), (10, "1.0E-04"), (12, "1.2E-04"), (14, "1.4E-04")) {
    draw.line(Q(X(v / 10), 843), Q(X(v / 10), 836), stroke: st(ink, 1.0pt))
    txt(X(v / 10), 862, lab, size: 9.5pt)
  }
  for (k, lab) in ((0, "0.00"), (1, "0.10"), (2, "0.20"), (3, "0.30"), (4, "0.40"),
      (5, "0.50"), (6, "0.60"), (7, "0.70"), (8, "0.80")) {
    txt(86, Y(k / 10), lab, size: 10pt)
    draw.line(Q(117, Y(k / 10)), Q(124, Y(k / 10)), stroke: st(ink, 1.0pt))
  }
  txt(480, 900, [$Q$ [m³/s]], size: 12pt, weight: "bold")
  draw.content(P(52, Y(0.4) - Y0), anchor: "center",
    rotate(-90deg, reflow: true, text(size: 12pt, weight: "bold")[$h$ [m]]))

  // 七条不同几何扬程的管道特性曲线（虚线/点线族，向上弯曲）
  let h0s = (0.08, 0.185, 0.285, 0.385, 0.49, 0.58, 0.675)
  let dash-styles = (
    (1pt, 2pt), (2pt, 2pt), (4pt, 2pt), (6pt, 3pt),
    (2pt, 2pt), (6pt, 3pt), (10pt, 3pt),
  )
  for i in range(7) {
    let h0 = h0s.at(i)
    let qmax = 1.42e-4 - i * 0.06e-4
    let pts = ()
    for j in range(21) {
      let q = qmax * j / 20
      let hh = h0 + (0.78 - h0) * calc.pow(q / qmax, 2.2)
      pts.push(Q(X(q * 1e4), Y(hh)))
    }
    draw.line(..pts, stroke: st(ink, 1.4pt, dash: dash-styles.at(i)))
  }

  // 实测泵特性曲线（实线，自左上向右下再陡降）
  let pump = (
    (117, 355), (160, 360), (200, 372), (250, 400), (300, 435), (370, 470),
    (440, 500), (520, 525), (600, 555), (660, 590), (700, 630), (730, 680),
    (758, 740), (778, 790), (793, 843),
  )
  curve(pump.map(p => (p.at(0), p.at(1))).map(p => P(p.at(0), p.at(1) - Y0)), stroke: st(ink, 1.6pt))

  // 工作点（黑色方块）
  let ops = ((120, 360), (220, 385), (300, 412), (425, 452), (500, 493), (600, 532), (655, 548), (793, 843))
  for (xx, yy) in ops {
    draw.rect(Q(xx - 6, yy - 6), Q(xx + 6, yy + 6), fill: ink, stroke: none)
  }
})
