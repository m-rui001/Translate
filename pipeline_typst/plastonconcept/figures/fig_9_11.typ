// =====================================================================
// 图 9.11 —— Ni-17.0 at.%W 合金的压缩应力-应变曲线与 FWHM 演化（双纵轴）
// 原图：figures/fig_9_11.png（863×712）
// 左轴：名义应力 σ（0–3000 MPa）；右轴：FWHM β（0.98–1.06 deg.）；
// 横轴：名义应变 ε（0–10 %）。红色空心六边形为 FWHM 数据。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_p2r2.typ": p2-kit

#let W = 863
#let H = 712
#let wcm = 13.0
#let (u, P, ln, rect, circ, ell, txt, arrow, marker, err) = p2-kit(W, H, wcm: wcm)

// 坐标映射：x 146–720（0–10 %），y 602（左轴 0）–28（左轴 3000 MPa）
#let px(v) = 146 + v / 10 * 574
#let py(v) = 602 - v / 3000 * 574
// 右轴映射（0.98–1.06）
#let pyR(v) = 602 - (v - 0.98) / 0.08 * 574

#let cred = rgb("#d83836")
#let cgrey = rgb("#8a8a8a")

// ---- 应力-应变曲线采样点（% / MPa，按原图逐点量取） ----
#let stress = (
  (0, 0), (0.42, 172), (0.77, 300), (1.11, 445), (1.46, 590), (1.81, 730),
  (2.16, 857), (2.51, 985), (2.86, 1122), (3.21, 1250), (3.55, 1370),
  (3.9, 1484), (4.25, 1615), (4.6, 1709), (4.95, 1820), (5.3, 1923),
  (5.64, 2025), (5.99, 2111), (6.34, 2200), (6.69, 2279), (7.04, 2365),
  (7.39, 2417), (7.74, 2465), (8.08, 2501), (8.2, 2510), (8.34, 2512),
  (8.45, 2508), (8.6, 2495), (8.68, 2470),
)

// ---- FWHM 数据点（位置按左轴像素换算，数值见右轴） ----
// (应变 %, 右轴 β deg.)
#let fwhm = (
  (0.18, 1.0458), (0.37, 1.0426), (0.62, 1.0388), (0.68, 1.0387), (0.94, 1.0400),
  (1.13, 1.0332), (1.30, 1.0373), (1.41, 1.0358), (1.69, 1.0229), (1.88, 1.0331),
  (2.08, 1.0355), (2.08, 1.0336), (2.29, 1.0324), (2.43, 1.0317), (2.73, 1.0263),
  (2.82, 1.0277), (3.11, 1.0289), (3.41, 1.0314), (3.59, 1.0263), (3.81, 1.0225),
  (4.03, 1.0207), (4.35, 1.0287), (4.53, 1.0247), (4.72, 1.0282), (4.91, 1.0307),
  (5.20, 1.0211), (5.48, 1.0149), (5.64, 1.0137), (5.70, 1.0124), (5.92, 1.0137),
  (6.27, 1.0206), (6.40, 1.0216), (6.62, 1.0178), (6.80, 1.0126), (7.00, 1.0043),
  (7.19, 1.0186), (7.38, 1.0143), (7.95, 1.0078), (8.13, 1.0037), (8.33, 1.0068),
)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 13pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标框与刻度 ----------------
  rect(146, 28, 720, 602, stroke: black + 1.6pt)
  // x：0–10，标注步长 2，小刻度 1
  for i in range(0, 11) {
    let len = if calc.rem(i, 2) == 0 { 12 } else { 7 }
    draw.line(P(px(i), 602), P(px(i), 602 - len), stroke: black + 1.3pt)
  }
  for i in range(0, 6) {
    txt(px(i * 2), 642, str(i * 2), size: 13.5pt, weight: "bold")
  }
  // 左 y：0–3000，步长 500
  for i in range(0, 7) {
    let v = i * 500
    draw.line(P(146, py(v)), P(146 + 12, py(v)), stroke: black + 1.3pt)
    txt(134, py(v), str(v), size: 13.5pt, weight: "bold", anchor: "east")
  }
  // 右 y：0.98–1.06，主刻度 0.02，小刻度 0.01
  for i in range(0, 9) {
    let v = 0.98 + i * 0.01
    let len = if calc.rem(i, 2) == 0 { 12 } else { 7 }
    draw.line(P(720, pyR(v)), P(720 - len, pyR(v)), stroke: black + 1.3pt)
  }
  let rlab = ("0.98", "1", "1.02", "1.04", "1.06")
  for i in range(0, 5) {
    txt(732, pyR(0.98 + i * 0.02), rlab.at(i), size: 13.5pt, weight: "bold", anchor: "west")
  }

  // ---------------- 轴标题 ----------------
  txt(28, 337, [名义应力，$sigma$ / MPa], size: 15pt, weight: "bold", rot: -90deg)
  txt(840, 315, [半高全宽，$beta$ / °], size: 15pt, weight: "bold", rot: 90deg)
  txt(432, 678, [名义应变，$epsilon$ / %], size: 15pt, weight: "bold")

  // ---------------- 左上角材料标识 ----------------
  txt(291, 96, [Ni-17.0at. %W], size: 15pt, weight: "bold")

  // ---------------- 两条灰色参考线 ----------------
  // 弹性段切线延长线
  draw.line(P(px(0), py(0)), P(px(5.85), py(2340)), stroke: (paint: cgrey, thickness: 1.1pt, dash: (array: (4pt, 3pt))))
  // FWHM 总体下降趋势点线
  draw.line(P(px(0.05), py(2470)), P(px(8.4), py(850)), stroke: (paint: cgrey, thickness: 1.1pt, dash: (array: (2pt, 3pt))))

  // ---------------- 应力-应变曲线 ----------------
  ln(stress.map(p => (px(p.at(0)), py(p.at(1)))), stroke: black + 2.6pt)

  // ---------------- FWHM 数据点（红色空心六边形） ----------------
  for p in fwhm {
    marker("hex", px(p.at(0)), pyR(p.at(1)), r: 7.6, fill: white, stroke: cred + 1.6pt)
  }

  // ---------------- 0.2% 屈服强度点 ----------------
  marker("circle", px(4.4), py(1620), r: 6.8, fill: black, stroke: black + 0.6pt)

  // ---------------- 图例（右下角） ----------------
  rect(449, 481, 691, 584, fill: white, stroke: black + 1.3pt)
  draw.line(P(460, 500), P(500, 500), stroke: black + 1.8pt)
  txt(510, 500, [应力], size: 11pt, weight: "bold", anchor: "west")
  marker("hex", 477, 530, r: 7.0, fill: white, stroke: cred + 1.6pt)
  txt(510, 530, [半高全宽], size: 11pt, weight: "bold", anchor: "west")
  marker("circle", 477, 560, r: 6.5, fill: black, stroke: black + 0.6pt)
  txt(510, 560, [0.2% 屈服应力], size: 10.5pt, weight: "bold", anchor: "west")
})
