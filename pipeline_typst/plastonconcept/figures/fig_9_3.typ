// =====================================================================
// 图 9.3 —— 名义应力 σ 与位错密度 ρ 随名义应变 ε 的演化（阶段 I–IV）
// 原图：figures/fig_9_3.png（886×624）
// 黑线：σ（左轴 0–1000 MPa）；空心圆：ρ（右轴 0.8–2.2×10¹⁵ m⁻²）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_p2r2.typ": p2-kit

#let W = 886
#let H = 624
#let wcm = 13.0
#let (u, P, ln, rect, circ, ell, txt, arrow, marker, err) = p2-kit(W, H, wcm: wcm, font: "Times New Roman")

#let px(v) = 147 + v / 7 * 574
#let py(v) = 507 - v / 1000 * 474
#let pr(v) = 507 - (v - 0.78) / 1.42 * 474

// 位错密度散点（按原图趋势 + 确定性起伏）
#let rho-pts = {
  let out = ()
  // 阶段 I：缓慢下降
  for i in range(0, 20) {
    let x = 0.02 + i * 0.125
    let v = 1.20 - (x / 2.5) * 0.13 + 0.022 * calc.sin(i * 2.1)
    out.push((x, v))
  }
  // 阶段 II–III：上升
  for i in range(0, 38) {
    let x = 2.6 + i * 0.11
    let v = 1.08 + (x - 2.6) / 4.1 * 0.97 + 0.018 * calc.sin(i * 2.3)
    out.push((x, v))
  }
  // 末端断裂后突降
  out.push((6.72, 1.36))
  out.push((6.76, 1.26))
  out
}

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: "Times New Roman", size: 15pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标框与刻度 ----------------
  rect(147, 33, 721, 507, stroke: black + 1.3pt)
  for i in range(0, 8) {
    draw.line(P(px(i), 507), P(px(i), 507 - 12), stroke: black + 1.1pt)
    txt(px(i), 547, str(i) + ".0", size: 14.5pt, weight: "bold")
  }
  for i in range(0, 11) {
    let v = i * 100
    let len = if calc.rem(i, 5) == 0 { 12 } else { 7 }
    draw.line(P(147, py(v)), P(147 + len, py(v)), stroke: black + 1.1pt)
    if calc.rem(i, 5) == 0 {
      txt(134, py(v), str(v), size: 14.5pt, weight: "bold", anchor: "east")
    }
  }
  let rl = ("0.8", "1.0", "1.2", "1.4", "1.6", "1.8", "2.0", "2.2×10¹⁵")
  for i in range(0, 8) {
    let v = 0.8 + i * 0.2
    draw.line(P(721, pr(v)), P(721 - 12, pr(v)), stroke: black + 1.1pt)
    txt(734, pr(v), rl.at(i), size: 13.5pt, weight: "bold", anchor: "west")
  }

  // ---------------- 轴标题 ----------------
  txt(42, 270, [名义应力，$sigma$ / MPa], size: 14.5pt, weight: "bold", rot: -90deg)
  txt(862, 280, [位错密度，$rho$ / $"m"^(-2)$], size: 14.5pt, weight: "bold", rot: 90deg)
  txt(430, 596, [名义应变，$epsilon$ /%], size: 14.5pt, weight: "bold")

  // ---------------- 阶段分界虚线与 I–IV ----------------
  let vdash = (paint: black, thickness: 1.3pt, dash: (array: (7pt, 5pt)))
  draw.line(P(px(2.33), 33), P(px(2.33), 507), stroke: vdash)
  draw.line(P(px(3.87), 33), P(px(3.87), 507), stroke: vdash)
  txt(px(1.15), py(900), [I], size: 17pt, weight: "bold")
  txt(px(3.12), py(900), [II], size: 17pt, weight: "bold")
  txt(px(4.82), py(900), [III], size: 17pt, weight: "bold")
  txt(px(6.38), py(880), [IV], size: 17pt, weight: "bold")

  // ---------------- 弹性段外推点划线 ----------------
  draw.line(P(px(2.33), py(590)), P(px(3.85), py(830)), stroke: (paint: black, thickness: 1.3pt, dash: (array: (8pt, 4pt, 2pt, 4pt))))

  // ---------------- 位错密度数据（空心圆） ----------------
  // 粗虚线引导线
  draw.line(P(px(2.85), pr(1.12)), P(px(4.9), pr(1.86)), stroke: (paint: black, thickness: 2.2pt, dash: (array: (9pt, 5pt))))
  for p in rho-pts {
    circ(px(p.at(0)), pr(p.at(1)), 5.6, fill: white, stroke: black + 1.2pt)
  }

  // ---------------- 应力曲线 ----------------
  let stress = ((0, 0), (1.0, 238), (2.0, 476), (2.5, 590), (3.0, 680), (3.5, 730), (4.2, 750), (5.0, 753), (5.8, 742), (6.3, 715), (6.55, 685), (6.6, 520), (6.62, 0))
  ln(stress.map(p => (px(p.at(0)), py(p.at(1)))), stroke: black + 2.2pt)

  // ---------------- 标注 ----------------
  txt(px(1.28), py(652), [$sigma_"I"$], size: 17.5pt, weight: "bold")
  arrow((px(1.55), py(622)), (px(2.30), py(580)), stroke: black + 1.2pt, head: 10, wing: 4.5)
  txt(px(4.08), py(890), [$sigma_"II"$], size: 17.5pt, weight: "bold")
  arrow((px(4.12), py(852)), (px(3.93), py(765)), stroke: black + 1.2pt, head: 10, wing: 4.5)
  txt(px(5.15), py(475), [$rho_"II"$], size: 17.5pt, weight: "bold")
  arrow((px(4.95), py(505)), (px(4.3), pr(1.67)), stroke: black + 1.2pt, head: 10, wing: 4.5)

  // ---------------- 图例 ----------------
  rect(483, 305, 596, 384, fill: white, stroke: black + 1.3pt)
  draw.line(P(497, 333), P(541, 333), stroke: black + 2.0pt)
  txt(555, 333, [$sigma$], size: 16pt, weight: "bold", anchor: "west")
  circ(519, 364, 6.2, fill: white, stroke: black + 1.3pt)
  txt(555, 364, [$rho$], size: 16pt, weight: "bold", anchor: "west")
})
