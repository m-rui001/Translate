// =====================================================================
// 图 9.7 —— 流变应力 σ_II 与位错密度平方根 ρ_II^{1/2} 的线性关系
// 原图：figures/fig_9_7.png（889×725）
// 17 个空心圆数据点 + 过原点附近线性拟合线 + 关系式标注。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_p2r2.typ": p2-kit

#let W = 889
#let H = 725
#let wcm = 13.4
#let (u, P, ln, rect, circ, ell, txt, arrow, marker, err) = p2-kit(W, H, wcm: wcm)

// 坐标映射：x 122–851（0–5），y 591（0）–17（450）
#let px(v) = 122 + v / 5 * 729
#let py(v) = 591 - v / 450 * 574

// 原图逐点量取的数据（ρ_II^{1/2} / 10^7 m^-1, σ_II / MPa）
#let pts = (
  (1.04, 4.3), (1.04, 15.5), (1.12, 24.6), (1.155, 27.2), (1.19, 38.3),
  (1.21, 48.2), (1.22, 29.7), (1.32, 81.0), (1.41, 63.3),
  (1.74, 156.9), (1.93, 72.1), (2.16, 150.8), (2.405, 185.9),
  (2.70, 206.2), (2.90, 189.3), (2.925, 197.7), (3.02, 190.6),
)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 13pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标框与刻度 ----------------
  rect(122, 17, 851, 591, stroke: black + 1.4pt)
  // x：小刻度 0.5，标注 0.0–5.0（步长 1）
  for i in range(0, 11) {
    let v = i * 0.5
    let len = if calc.rem(i, 2) == 0 { 12 } else { 7 }
    draw.line(P(px(v), 591), P(px(v), 591 - len), stroke: black + 1.3pt)
  }
  for i in range(0, 6) {
    txt(px(i), 624, str(i) + ".0", size: 13pt)
  }
  // y：小刻度 20，标注 0–400（步长 100）
  for i in range(0, 23) {
    let v = i * 20
    if v <= 440 {
      let len = if calc.rem(i, 5) == 0 { 22 } else { 12 }
      draw.line(P(122, py(v)), P(122 + len, py(v)), stroke: black + 1.3pt)
    }
  }
  for i in range(0, 5) {
    txt(108, py(i * 100), str(i * 100), size: 13pt, anchor: "east")
  }

  // ---------------- 轴标题 ----------------
  txt(34, 304, [$sigma_"II"$ / MPa], size: 14.5pt, rot: -90deg)
  txt(486, 684, [$rho_"II"^(1\/2)$ / 10⁷ m⁻¹], size: 14pt)

  // ---------------- 拟合直线 ----------------
  draw.line(P(px(0.97), py(5)), P(px(4.93), py(392)), stroke: black + 2.0pt)

  // ---------------- 关系式标注 ----------------
  txt(430, 122, [$sigma_"II" prop rho_"II"^(1\/2)$], size: 15pt)

  // ---------------- 数据点 ----------------
  for p in pts {
    circ(px(p.at(0)), py(p.at(1)), 6.4, stroke: black + 1.5pt)
  }
})
