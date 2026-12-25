// =====================================================================
// 图 8.7 —— 最大剪切应力 τ_c 随固溶碳浓度变化（三点，带统计误差棒）
// 原图：figures/fig_8_7.png（673×572）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_p2r2.typ": p2-kit

#let W = 673
#let H = 572
#let wcm = 11.5
#let (u, P, ln, rect, circ, ell, txt, arrow, marker, err) = p2-kit(W, H, wcm: wcm)

// 坐标映射：x 96–641（0–150 at.ppm），y 475（0）–20（35 GPa）
#let px(v) = 96 + v / 150 * 545
#let py(v) = 475 - v / 35 * 455

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 11pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标框与刻度 ----------------
  rect(96, 20, 641, 475, stroke: black + 1.2pt)
  // x：0–150，步长 50
  for i in range(0, 4) {
    let v = i * 50
    draw.line(P(px(v), 475), P(px(v), 468), stroke: black + 1.2pt)
    txt(px(v), 506, str(v), size: 12pt)
  }
  // y：0–35，步长 5
  for i in range(0, 8) {
    let v = i * 5
    draw.line(P(96, py(v)), P(103, py(v)), stroke: black + 1.2pt)
    txt(86, py(v), str(v), size: 12pt, anchor: "east")
  }

  // ---------------- 轴标题（原图为粗体） ----------------
  txt(27, 248, [最大剪切应力，$tau_c$ / GPa], size: 12pt, weight: "bold", rot: -90deg)
  txt(368, 547, [溶质碳浓度/ at.ppm], size: 12pt, weight: "bold")

  // ---------------- 数据点与误差棒 ----------------
  // 灰色点（带误差棒）
  err(px(3.1), py(19.8), py(1.7), cap: 7, stroke: black + 1.6pt)
  marker("circle", px(3.1), py(9.2), r: 9.5, fill: rgb("#8c8c8c"), stroke: black + 1.6pt)
  // 黑色点（靠近左端，与灰点重叠）
  marker("circle", px(5.7), py(8.7), r: 9.5, fill: rgb("#3a3a3a"), stroke: black + 0.8pt)
  // 中高浓度点（带误差棒）
  err(px(32.7), py(25.2), py(3.3), cap: 7, stroke: black + 2.0pt)
  marker("circle", px(32.7), py(11.3), r: 9.5, fill: rgb("#3a3a3a"), stroke: black + 0.8pt)
  err(px(121.8), py(30.0), py(5.6), cap: 7, stroke: black + 2.0pt)
  marker("circle", px(121.8), py(13.85), r: 9.5, fill: rgb("#3a3a3a"), stroke: black + 0.8pt)
})
