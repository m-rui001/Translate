// =====================================================================
// 图 5.14 —— 偶极（Dipole）与四极（Quadrupole）位错构型的能量 W_E 随间距 d×c0 变化
// 原图：figures/fig_5_14.png（670×540 px）
// 横轴 d×c0（-3 … 3），纵轴 W_E (eV/2b)（2 … 4.5）；
// 黑色圆点实线 = Dipole，红色菱形实线 = Quadrupole，x=0 处为竖直虚线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 670
#let H = 540
#let wcm = 14.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "en")

#let ink = rgb("#1a1a1a")
#let red = rgb("#e02020")

// —— 坐标轴框：像素位置（左 74，右 650，上 21，下 469）——
#let x0 = 74
#let x1 = 650
#let y0 = 21
#let y1 = 469
// 数据坐标 → 像素
#let DX(d) = x0 + (d + 3) / 6 * (x1 - x0)
#let DY(v) = y1 - (v - 2) / 2.5 * (y1 - y0)

#let seg(a, b, stroke: ink + 1.2pt) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke)
}

#context canvas({
  // 白色满幅底板固定 bbox
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // —— 坐标框 ——
  draw.rect(P(x0, y0), P(x1, y1), stroke: ink + 1.3pt)

  // 主刻度（每 1 单位）与次刻度（每 0.5 单位），四边均向内
  for d in (-3, -2, -1, 0, 1, 2, 3) {
    let x = DX(d)
    draw.line(P(x, y1), P(x, y1 - 10), stroke: ink + 1.1pt)
    draw.line(P(x, y0), P(x, y0 + 10), stroke: ink + 1.1pt)
    if d != -3 and d != 3 {
      let lbl = if d < 0 { "−" + str(-d) } else { str(d) }
      draw.content(P(x, y1 + 20), text(size: 14pt)[#lbl], anchor: "center")
    } else if d == -3 {
      draw.content(P(x - 2, y1 + 20), text(size: 14pt)[−3], anchor: "center")
    } else {
      draw.content(P(x + 6, y1 + 20), text(size: 14pt)[3], anchor: "center")
    }
  }
  for d in (-2.5, -1.5, -0.5, 0.5, 1.5, 2.5) {
    let x = DX(d)
    draw.line(P(x, y1), P(x, y1 - 6), stroke: ink + 1.0pt)
    draw.line(P(x, y0), P(x, y0 + 6), stroke: ink + 1.0pt)
  }
  for v in (2, 2.5, 3, 3.5, 4, 4.5) {
    let y = DY(v)
    draw.line(P(x0, y), P(x0 + 10, y), stroke: ink + 1.1pt)
    draw.line(P(x1, y), P(x1 - 10, y), stroke: ink + 1.1pt)
    let lbl = if v == 2 { "2" } else if v == 4 { "4" } else { str(v) }
    draw.content(P(x0 - 14, y), text(size: 14pt)[#lbl], anchor: "center")
  }
  for v in (2.25, 2.75, 3.25, 3.75, 4.25) {
    let y = DY(v)
    draw.line(P(x0, y), P(x0 + 6, y), stroke: ink + 1.0pt)
    draw.line(P(x1, y), P(x1 - 6, y), stroke: ink + 1.0pt)
  }

  // —— x=0 处的竖直虚线 ——
  draw.line(P(DX(0), y0), P(DX(0), y1), stroke: (paint: ink, thickness: 1.6pt, dash: (6pt, 5pt)))

  // —— 数据点（按原图逐点量取）——
  // Dipole：d = -3 … 3
  let dip = (
    (-3.0, 3.245), (-2.5, 3.491), (-2.0, 3.690), (-1.5, 3.842), (-1.0, 3.951),
    (-0.5, 4.016), (0.0, 4.022), (0.5, 4.016), (1.0, 3.951), (1.5, 3.842),
    (2.0, 3.690), (2.5, 3.491), (3.0, 3.245),
  )
  // Quadrupole：d = -3 … 3
  let quad = (
    (-3.0, 2.720), (-2.5, 2.858), (-2.0, 2.935), (-1.5, 2.984), (-1.0, 3.014),
    (-0.5, 3.028), (0.0, 3.032), (0.5, 3.028), (1.0, 3.014), (1.5, 2.984),
    (2.0, 2.935), (2.5, 2.858), (3.0, 2.720),
  )

  // 曲线（折线：
  for pts in (dip, quad) {
    let col = if pts == dip { ink } else { red }
    for i in range(pts.len() - 1) {
      let a = pts.at(i)
      let b = pts.at(i + 1)
      seg((DX(a.at(0)), DY(a.at(1))), (DX(b.at(0)), DY(b.at(1))), stroke: col + 1.4pt)
    }
  }
  // 圆点标记（Dipole，白心黑边）
  for pt in dip {
    let c = (DX(pt.at(0)), DY(pt.at(1)))
    draw.circle(P(c.at(0), c.at(1)), radius: 5.2 * u, fill: white, stroke: ink + 1.6pt)
  }
  // 菱形标记（Quadrupole，白心红边）
  for pt in quad {
    let c = (DX(pt.at(0)), DY(pt.at(1)))
    let r = 5.6
    draw.line(
      P(c.at(0), c.at(1) - r), P(c.at(0) + r, c.at(1)), P(c.at(0), c.at(1) + r), P(c.at(0) - r, c.at(1)),
      close: true, fill: white, stroke: red + 1.6pt,
    )
  }

  // —— 直接标注 ——
  draw.content(P(185, 86), text(size: 14pt)[偶极], anchor: "center")
  draw.content(P(196, 176), text(size: 14pt, fill: red)[四极], anchor: "center")

  // —— 图例（右下角方框）——
  draw.rect(P(461, 392), P(647, 461), fill: white, stroke: ink + 1.2pt)
  draw.circle(P(481, 413), radius: 5.2 * u, fill: white, stroke: ink + 1.6pt)
  draw.content(P(500, 413), text(size: 11.5pt)[偶极], anchor: "west")
  let qc = (481, 445)
  draw.line(
    P(qc.at(0), qc.at(1) - 5.6), P(qc.at(0) + 5.6, qc.at(1)), P(qc.at(0), qc.at(1) + 5.6), P(qc.at(0) - 5.6, qc.at(1)),
    close: true, fill: white, stroke: red + 1.6pt,
  )
  draw.content(P(500, 445), text(size: 11.5pt)[四极], anchor: "west")

  // —— 轴标题 ——
  draw.content(P(362, 505), text(size: 15pt)[$d times c_0$], anchor: "center")
  draw.content(
    P(26, 250),
    box(rotate(-90deg, reflow: true, text(size: 15pt)[$W_E$（eV/2b）])),
    anchor: "center",
  )
})
