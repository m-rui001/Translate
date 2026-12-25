// =====================================================================
// 图 6.4 —— 圆盘所受声扭矩 τ 随声能 p² 的双对数关系（相位差 φ=90°）
// 原图：figures/fig_6.4.png（731×806 px）
//   纵轴 ACOUSTIC TORQUE, τ (cgs) 对数（10⁻³–10⁻² 及以上）
//   横轴 ACOUSTIC ENERGY, p² (10⁶ cgs) 对数（约 0.5–110）
//   实线：模型 T = 2^{1/2}δS(A_xA_y/2ρ₀c₀²) sin ωt；虚线：严格理论（略高）
//   实心圆：实验/数值数据点
// 坐标沿用原图像素（左上原点，y 向下）；直线在双对数域采样。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 731
#let H = 806
#let u = 12 / W
#set page(width: 12cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let pline(pts, stroke: 1.6pt) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)

// 框：log10 x∈[-0.3,2.05] → px 100..690；log10 y∈[-3.6,-1.3] → px 715..28
#let X(lx) = 100 + (690 - 100) * (lx + 0.3) / 2.35
#let Y(ly) = 715 - (715 - 28) * (ly + 3.6) / 2.3

// 模型直线：τ ≈ 7e-4 * x^0.95 → log y = -3.155 + 0.95 log x
#let f(lx) = -3.155 + 0.95 * lx
#let fd(lx) = -3.155 + 0.95 * lx + 0.09

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 外框
  draw.rect(P(100, 28), P(690, 715), stroke: 1.4pt)
  // 横轴主刻度：1, 10, 100
  for (lab, lx) in (("1", 0), ("10", 1), ("100", 2)) {
    let xp = X(lx)
    draw.line(P(xp, 715), P(xp, 731), stroke: 1pt)
    draw.content(P(xp, 754), text(size: 11pt, weight: "bold")[#lab], anchor: "center")
  }
  // 横轴对数副刻度
  for d in range(0, 3) {
    for m in range(2, 10) {
      let lx = d + calc.log(m, base: 10)
      draw.line(P(X(lx), 715), P(X(lx), 724), stroke: 0.8pt)
    }
  }
  draw.content(P(395, 794), text(size: 11.5pt, weight: "bold")[ACOUSTIC ENERGY, p#super[2] (10#super[6] cgs)], anchor: "center")
  // 纵轴主刻度：1e-3, 1e-2
  for (lab, ly) in (([10#super[-3]], -2), ([10#super[-2]], -1)) {
    let yp = Y(ly)
    draw.line(P(100, yp), P(116, yp), stroke: 1pt)
    draw.content(P(88, yp), text(size: 11pt, weight: "bold")[#lab], anchor: "east")
  }
  // 纵轴对数副刻度（各 decade 内 2..9）
  for d in range(-3, -1) {
    for m in range(2, 10) {
      let ly = d + calc.log(m, base: 10)
      draw.line(P(100, Y(ly)), P(109, Y(ly)), stroke: 0.8pt)
    }
  }
  draw.content(P(30, 370), rotate(-90deg, reflow: true, text(size: 11.5pt, weight: "bold")[声力矩 τ（cgs）]), anchor: "center")

  // 虚线（严格理论，略高）
  draw.line(P(X(-0.3), Y(fd(-0.3))), P(X(2.02), Y(fd(2.02))), stroke: (paint: black, thickness: 1.6pt, dash: (10pt, 6pt)))
  // 实线（模型）
  draw.line(P(X(-0.3), Y(f(-0.3))), P(X(2.02), Y(f(2.02))), stroke: 1.8pt)

  // 数据点：沿实线（略偏低）取 18 个，x 在对数域递增
  for i in range(0, 18) {
    let lx = -0.28 + i * (2.15 / 17)
    let ly = f(lx) + 0.012 * calc.sin(i * 0.9)
    draw.circle(P(X(lx), Y(ly)), radius: 7.5 * u, fill: black, stroke: none)
  }

  // 图内文字
  draw.content(P(355, 120), text(size: 11pt, weight: "bold")[相位差 φ = 90°], anchor: "center")
})
