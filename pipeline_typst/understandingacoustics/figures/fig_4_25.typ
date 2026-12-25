// =====================================================================
// 图 4.25 —— 动态刚度/储能比随无量纲频率的变化（双对数坐标，CeTZ 重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_4_25.png（1120×501 px）
//
// 横轴 ωτ_R（1.0E-04 ~ 1.0E+04），纵轴 K(ωτ_R) 与 ⟨Π⟩/ωE_s（0.001 ~ 1.000）。
// 实线：低频平台后上升并趋于高频平台；点线：V 形渐近线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1120
#let H = 501
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let thin = stroke(paint: ink, thickness: 1.0pt)
#let curve = stroke(paint: ink, thickness: 3.2pt)
#let dotline = (paint: ink, thickness: 3.0pt, dash: (2pt, 5pt))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 坐标轴 ----------
  draw.line(P(88, 97), P(1075, 97), stroke: stroke(paint: ink, thickness: 1.4pt), mark: (end: "stealth", scale: 0.8))
  draw.line(P(573, 6), P(573, 490), stroke: stroke(paint: ink, thickness: 1.4pt))
  // x 轴刻度
  for x in (92, 228, 364, 500, 642, 778, 914, 1050) {
    draw.line(P(x, 90), P(x, 104), stroke: thin)
  }
  // y 轴刻度
  for y in (100, 229, 359, 490) {
    draw.line(P(564, y), P(584, y), stroke: thin)
  }

  // ---------- 实线：低频平台 → 上升 → 高频平台 ----------
  let solid = (
    (100, 412), (140, 412), (170, 385), (200, 352), (240, 310),
    (280, 268), (310, 238), (335, 205), (355, 183), (380, 168),
    (410, 161), (450, 160), (480, 158), (500, 153), (520, 147),
    (540, 138), (555, 120), (570, 105), (590, 99), (610, 98), (800, 98), (1075, 98),
  )
  // 平滑连点：分段二次插值近似
  let pts = ()
  for i in range(0, solid.len() - 1) {
    let (x0, y0) = solid.at(i)
    let (x1, y1) = solid.at(i + 1)
    for k in range(0, 8) {
      let t = k / 8
      pts.push(P(x0 + (x1 - x0) * t, y0 + (y1 - y0) * t))
    }
  }
  pts.push(P(1075, 98))
  draw.line(..pts, stroke: curve)

  // ---------- 点线：V 形渐近线 ----------
  let left = ((270, 318), (360, 228), (450, 128), (520, 52), (548, 24))
  let right = ((548, 24), (600, 48), (700, 148), (800, 248), (900, 349), (1020, 475))
  draw.line(..left.map(p => P(p.at(0), p.at(1))), stroke: dotline)
  draw.line(..right.map(p => P(p.at(0), p.at(1))), stroke: dotline)

  // ---------- 标注 ----------
  draw.content(P(1095, 88), text(size: 13pt, fill: ink, $omega tau_R$), anchor: "center")
  // 纵轴标题（旋转 90°）
  draw.content(P(22, 310), rotate(-90deg, reflow: false, text(size: 13pt, fill: ink, "⟨Π⟩/ωE_s")), anchor: "center")

  let xl = (
    (88, "1.0E-04"), (214, "1.0E-03"), (345, "1.0E-02"), (473, "1.0E-01"),
    (602, "1.0E+00"), (730, "1.0E+01"), (858, "1.0E+02"), (986, "1.0E+03"), (1070, "1.0E+04"),
  )
  for (x, s) in xl {
    draw.content(P(x, 124), text(size: 11pt, fill: ink, font: "Arial", s), anchor: "center")
  }
  // y 轴数值标签
  let yl = (
    (528, 102, "1.000"),
    (505, 229, "0.100"),
    (505, 359, "0.010"),
    (505, 490, "0.001"),
  )
  for (x, y, s) in yl {
    draw.content(P(x, y), text(size: 11pt, fill: ink, font: "Arial", s), anchor: "center")
  }
})
