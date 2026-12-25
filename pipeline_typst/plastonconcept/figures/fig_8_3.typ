// =====================================================================
// 图 8.3 —— 各种纯金属的剪切应力 τ 与剪切模量 G 的关系（双对数/线性经验线）
// 原图：figures/fig_8_3.png（619×608）
// 虚线：τ = G/2π 与 τ = G/10；各元素（Al、Ag、Cu、Nb、Ni、Fe、Mo、W）带双向误差棒。
// 说明：原 PNG 左缘把纵轴标题裁掉了一半，这里补全为 “Shear stress, τ / GPa”。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_p2r2.typ": p2-kit

#let W = 619
#let H = 608
#let wcm = 11.5
#let (u, P, ln, rect, circ, ell, txt, arrow, marker, err) = p2-kit(W, H, wcm: wcm)

// 坐标映射：x 58–581（0–140 GPa），y 515（0）–22（20 GPa）
#let px(v) = 58 + v / 140 * 523
#let py(v) = 515 - v / 20 * 493

// 各元素：(G, τ, G 误差半宽, τ 误差上, τ 误差下, 标注位置)
#let pts = (
  ("W",  105.2, 13.69, 11.1, 16.11, 11.28, (118.5, 15.5), (111.8, 14.9)),
  ("Mo",  86.2,  9.19, 14.0, 11.28,  7.14, (91.5, 10.8), (88.2, 10.2)),
  ("Fe",  69.6,  6.81, 12.0,  7.95,  5.64, (71.0, 8.15), (70.2, 7.5)),
  ("Ni",  68.3,  6.40, 12.5,  7.55,  5.27, (68.0, 4.55), (67.6, 5.3)),
  ("Cu",  47.0,  5.00,  6.4,  6.61,  3.45, (41.5, 6.95), (45.3, 6.1)),
  ("Nb",  45.7,  4.41,  4.7,  5.15,  3.69, (55.5, 2.65), (47.0, 3.55)),
  ("Al",  27.2,  3.16,  4.2,  3.61,  2.76, (18.0, 4.65), (24.8, 3.75)),
  ("Ag",  32.4,  3.17,  3.4,  3.62,  2.75, (24.5, 5.55), (30.8, 3.75)),
)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 13pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标框与刻度 ----------------
  rect(58, 22, 581, 515, stroke: black + 1.2pt)
  for i in range(0, 8) {
    let v = i * 20
    draw.line(P(px(v), 515), P(px(v), 515 - 12), stroke: black + 1.1pt)
    txt(px(v), 548, str(v), size: 13.5pt)
  }
  for i in range(0, 5) {
    let v = i * 5
    draw.line(P(58, py(v)), P(58 + 12, py(v)), stroke: black + 1.1pt)
    txt(52, py(v), str(v), size: 13.5pt, anchor: "east")
  }

  // ---------------- 轴标题 ----------------
  txt(15, 268, [剪切应力，$tau$ / GPa], size: 14pt, rot: -90deg)
  txt(320, 592, [剪切模量，$G$ / GPa], size: 15pt)

  // ---------------- 两条经验关系虚线 ----------------
  let dash = (paint: black, thickness: 1.4pt, dash: (array: (7pt, 5pt)))
  draw.line(P(px(0), py(0)), P(px(125.66), py(20)), stroke: dash)
  draw.line(P(px(0), py(0)), P(px(140), py(14)), stroke: dash)

  // ---------------- 元素数据点：误差棒 + 实心圆 ----------------
  for p in pts {
    let (name, g, t, dg, tu, td, lpos, apos) = p
    err(px(g), py(tu), py(td), cap: 6, stroke: black + 1.0pt)
    draw.line(P(px(g - dg), py(t)), P(px(g + dg), py(t)), stroke: black + 1.0pt)
    draw.line(P(px(g - dg), py(t) - 6 * u), P(px(g - dg), py(t) + 6 * u), stroke: black + 1.0pt)
    draw.line(P(px(g + dg), py(t) - 6 * u), P(px(g + dg), py(t) + 6 * u), stroke: black + 1.0pt)
    marker("circle", px(g), py(t), r: 4.8, fill: black, stroke: black + 0.5pt)
  }

  // ---------------- 元素符号与灰色引线 ----------------
  for p in pts {
    let (name, g, t, dg, tu, td, lpos, apos) = p
    draw.line(P(px(apos.at(0)), py(apos.at(1))), P(px(g), py(t)), stroke: rgb("#a0a0a0") + 0.8pt)
    txt(px(lpos.at(0)), py(lpos.at(1)), name, size: 14.5pt)
  }

  // ---------------- 关系式文字与灰色引线 ----------------
  draw.line(P(px(83), py(17.9)), P(px(92), py(15.5)), stroke: rgb("#a0a0a0") + 1.0pt)
  txt(px(75), py(18.7), [$tau = G \/ 2pi$], size: 14pt)
  draw.line(P(px(104), py(10.2)), P(px(110), py(9.7)), stroke: rgb("#a0a0a0") + 0.8pt)
  txt(px(114), py(9.35), [$tau = G \/ 10$], size: 14pt)
})
