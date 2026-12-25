// =====================================================================
// 图 9.4 —— 名义应力 σ 与位错密度 ρ 随名义应变 ε 的演化（阶段 I–IV）
// 原图：figures/fig_9_4.png（886×632）
// 黑线：σ（左轴 0–2200 MPa）；空心圆：ρ（右轴 0.6–1.4×10¹⁶ m⁻²）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_p2r2.typ": p2-kit

#let W = 886
#let H = 632
#let wcm = 13.0
#let (u, P, ln, rect, circ, ell, txt, arrow, marker, err) = p2-kit(W, H, wcm: wcm, font: "Times New Roman")

#let px(v) = 139 + v / 9 * 586
#let py(v) = 524 - v / 2200 * 491
#let pr(v) = 524 - (v - 0.6) / 0.8 * 491

// 位错密度散点（x, ρ / 1e16 m^-2）
#let rho-pts = {
  let out = ()
  // 阶段 I：从 0.79 缓降到 0.74
  for i in range(0, 18) {
    let x = 0.03 + i * 0.125
    let v = 0.79 - (x / 2.5) * 0.055 + 0.012 * calc.sin(i * 2.0)
    out.push((x, v))
  }
  // 阶段 II–III：持续上升
  for i in range(0, 52) {
    let x = 2.55 + i * 0.115
    let v = 0.755 + (x - 2.55) / 5.7 * 0.46 + 0.012 * calc.sin(i * 2.4)
    out.push((x, v))
  }
  out.push((8.68, 0.795))
  out.push((8.73, 0.725))
  out
}

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: "Times New Roman", size: 15pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标框与刻度 ----------------
  rect(139, 33, 725, 524, stroke: black + 1.15pt)
  for k in range(0, 19) {
    let v = k * 0.5
    let major = calc.rem(k, 5) == 0
    let len = if major { 14 } else { 8 }
    draw.line(P(px(v), 524), P(px(v), 524 - len), stroke: black + 0.95pt)
    if major {
      let lab = if v == 0 { "0.0" } else if v == 5 { "5" } else { str(v) }
      txt(px(v), 566, lab, size: 11pt, weight: "bold")
    }
  }
  for i in range(0, 23) {
    let v = i * 100
    let len = if calc.rem(i, 5) == 0 { 14 } else { 8 }
    draw.line(P(139, py(v)), P(139 + len, py(v)), stroke: black + 0.95pt)
    if calc.rem(i, 5) == 0 {
      txt(125, py(v), str(v), size: 11pt, weight: "bold", anchor: "east")
    }
  }
  let rl = ("0.6", "0.7", "0.8", "0.9", "1.0", "1.1", "1.2", "1.3", "1.4×10¹⁶")
  for i in range(0, 9) {
    let v = 0.6 + i * 0.1
    draw.line(P(725, pr(v)), P(725 - 14, pr(v)), stroke: black + 0.95pt)
    txt(740, pr(v), rl.at(i), size: 10.5pt, weight: "bold", anchor: "west")
  }

  // ---------------- 轴标题 ----------------
  txt(30, 275, [名义应力，$sigma$ / MPa], size: 11pt, weight: "bold", rot: -90deg)
  txt(860, 285, [位错密度，$rho$ / $"m"^(-2)$], size: 11pt, weight: "bold", rot: 90deg)
  txt(432, 606, [名义应变，$epsilon$ / %], size: 11pt, weight: "bold")

  // ---------------- 阶段分界虚线与 I–IV ----------------
  let vdash = (paint: black, thickness: 1.25pt, dash: (array: (7pt, 5pt)))
  draw.line(P(px(2.5), 33), P(px(2.5), 524), stroke: vdash)
  draw.line(P(px(7.5), 33), P(px(7.5), 524), stroke: vdash)
  txt(px(1.45), py(1830), [I], size: 13.5pt, weight: "bold")
  txt(px(3.85), py(1830), [II], size: 13.5pt, weight: "bold")
  txt(px(7.0), py(1830), [III], size: 13.5pt, weight: "bold")
  txt(px(8.35), py(1830), [IV], size: 13.5pt, weight: "bold")

  // ---------------- 弹性段外推点划线 ----------------
  draw.line(P(px(2.5), py(1100)), P(px(4.4), py(2000)), stroke: (paint: black, thickness: 1.15pt, dash: (array: (8pt, 4pt, 2pt, 4pt))))

  // ---------------- 位错密度数据 ----------------
  for p in rho-pts {
    circ(px(p.at(0)), pr(p.at(1)), 6.4, fill: white, stroke: black + 1.05pt)
  }

  // ---------------- 应力曲线 ----------------
  let stress = ((0, 0), (1.0, 440), (2.0, 880), (2.5, 1100), (3.0, 1260), (3.5, 1400), (4.5, 1630), (5.5, 1800), (6.5, 1930), (7.5, 2000), (8.2, 2030), (8.6, 2020), (8.65, 1800), (8.68, 0))
  ln(stress.map(p => (px(p.at(0)), py(p.at(1)))), stroke: black + 1.8pt)

  // ---------------- 图例 ----------------
  rect(498, 345, 600, 430, fill: white, stroke: black + 1.15pt)
  draw.line(P(513, 375), P(560, 375), stroke: black + 1.7pt)
  txt(574, 375, [$sigma$], size: 12pt, weight: "bold", anchor: "west")
  circ(536, 407, 7.0, fill: white, stroke: black + 1.05pt)
  txt(574, 407, [$rho$], size: 12pt, weight: "bold", anchor: "west")
})
