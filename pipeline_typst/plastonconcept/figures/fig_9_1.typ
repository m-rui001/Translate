// =====================================================================
// 图 9.1 —— 应力 s 与位错密度 ρ 随变形量 e 的演化（I–IV 阶段）
// 原图：figures/fig_9_1.png（889×630）
// 红线：应力（左轴）；蓝色空心三角：位错密度 ρ（右轴）。
// 字体：原图为衬线体（Times），粗体轴标题。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_p2r2.typ": p2-kit

#let W = 889
#let H = 630
#let wcm = 13.0
#let (u, P, ln, rect, circ, ell, txt, arrow, marker, err) = p2-kit(W, H, wcm: wcm, font: "Times New Roman")

#let cred = rgb("#d42a1e")
#let cblue = rgb("#3a45a8")

// 坐标映射：x 100–732（0–15 %），左 y 526（0）–14（230 MPa），右 y 526（0）–75（1.5e15）
#let px(v) = 100 + v / 15 * 632
#let py(v) = 526 - v / 230 * 512
#let pr(v) = 526 - v / 1.5 * 512

// 应力曲线（%, MPa）
#let stress = (
  (0, 0), (0.3, 25), (0.6, 52), (0.9, 78), (1.15, 100), (1.4, 126),
  (1.7, 148), (2.1, 166), (2.6, 181), (3.2, 190), (4.0, 194), (5.0, 195),
  (6.5, 190), (8.0, 186), (10.0, 182), (12.0, 178), (13.2, 173),
)

// 位错密度散点（右轴 1e15 m^-2）：按原图分布用确定性公式生成
#let tri-pts = {
  let out = ()
  // 低应变平台（0–1.25 %，ρ ≈ 0.32）
  for i in range(0, 18) {
    let x = 0.03 + i * 0.072
    let y = 0.33 + 0.055 * calc.sin(i * 2.1) + 0.02 * calc.sin(i * 4.7)
    out.push((x, y))
  }
  // 阶段 II 上升段（1.25–4.7 %）
  for i in range(0, 32) {
    let x = 1.25 + i * 0.108
    let y = 0.32 + (x - 1.25) / 3.45 * 0.62 + 0.045 * calc.sin(i * 1.9)
    out.push((x, y))
  }
  // 阶段 III 平台（4.7–13.3 %）
  for i in range(0, 58) {
    let x = 4.75 + i * 0.15
    let y = 0.95 - (x - 4.75) / 8.6 * 0.17 + 0.075 * calc.sin(i * 2.3) + 0.04 * calc.sin(i * 5.1)
    out.push((x, y))
  }
  out
}

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: "Times New Roman", size: 14pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标框与刻度 ----------------
  rect(100, 14, 732, 526, stroke: black + 1.3pt)
  for i in range(0, 4) {
    let v = i * 5
    draw.line(P(px(v), 526), P(px(v), 526 - 12), stroke: black + 1.1pt)
    txt(px(v), 560, str(v), size: 14pt, weight: "bold")
  }
  for i in range(0, 5) {
    let v = i * 50
    draw.line(P(100, py(v)), P(100 + 12, py(v)), stroke: black + 1.1pt)
    txt(88, py(v), str(v), size: 14pt, weight: "bold", anchor: "east")
  }
  for i in range(0, 5) {
    let v = i * 10
    draw.line(P(100, py(v)), P(105, py(v)), stroke: black + 0.9pt)
  }
  let rlab = ("0.0", "0.2", "0.4", "0.6", "0.8", "1.0", "1.2", "1.4×10¹⁵")
  for i in range(0, 8) {
    let y = 526 - i * 0.2 / 1.5 * 512
    draw.line(P(732, y), P(732 - 12, y), stroke: black + 1.1pt)
    if i > 0 and i < 7 { txt(744, y, rlab.at(i), size: 13pt, anchor: "west") }
  }
  txt(744, 75, [1.4×10¹⁵], size: 13pt, anchor: "west")
  txt(744, 526, [0.0], size: 13pt, anchor: "west")

  // ---------------- 轴标题 ----------------
  txt(16, 270, [应力，s /MPa], size: 14.5pt, weight: "bold", rot: -90deg)
  txt(862, 290, [位错密度，$rho$/$"m"^(-2)$], size: 14.5pt, weight: "bold", rot: 90deg)
  txt(416, 600, [应变变化，e /%], size: 14.5pt, weight: "bold")

  // ---------------- 阶段分界点线与 I–IV ----------------
  let dot = (paint: black, thickness: 1.3pt, dash: (array: (2pt, 3pt)))
  draw.line(P(px(1.35), 14), P(px(1.35), 526), stroke: dot)
  draw.line(P(px(4.65), 14), P(px(4.65), 526), stroke: dot)
  txt(px(0.7), 68, [I], size: 16.5pt, weight: "bold")
  txt(px(2.3), 68, [II], size: 16.5pt, weight: "bold")
  txt(px(8.2), 68, [III], size: 16.5pt, weight: "bold")
  txt(px(13.6), 68, [IV], size: 16.5pt, weight: "bold")

  // ---------------- 弹性段切线（黑色虚线） ----------------
  draw.line(P(px(1.02), py(108)), P(px(2.42), py(212)), stroke: (paint: black, thickness: 1.4pt, dash: (array: (6pt, 4pt))))

  // ---------------- 位错密度散点与趋势线 ----------------
  draw.line(P(px(1.15), pr(0.30)), P(px(4.7), pr(0.96)), stroke: black + 1.3pt)
  draw.line(P(px(4.7), pr(0.96)), P(px(13.5), pr(0.77)), stroke: black + 1.3pt)
  for p in tri-pts {
    marker("triangle", px(p.at(0)), pr(p.at(1)), r: 5.8, fill: white, stroke: cblue + 1.3pt)
  }
  // 末端突降箭头与最后一个点
  draw.line(P(px(13.5), pr(0.77)), P(px(13.55), pr(0.31)), stroke: black + 1.5pt)
  draw.line(P(px(13.55), pr(0.31)), P(px(13.42), pr(0.34)), P(px(13.72), pr(0.36)), close: true, fill: black, stroke: none)
  marker("triangle", px(13.55), pr(0.23), r: 6.2, fill: white, stroke: cblue + 1.3pt)

  // ---------------- 应力曲线 ----------------
  ln(stress.map(p => (px(p.at(0)), py(p.at(1)))), stroke: cred + 2.2pt)

  // ---------------- 标注 σ_I / σ_II / ρ_II ----------------
  txt(px(0.95), py(131), [$sigma_"I"$], size: 16.5pt, weight: "bold")
  arrow((px(0.92), py(124)), (px(1.02), py(105)), stroke: black + 1.1pt, head: 9, wing: 4)
  txt(px(5.45), py(182), [$sigma_"II"$], size: 16.5pt, weight: "bold")
  arrow((px(5.15), py(185)), (px(4.55), py(194)), stroke: black + 1.1pt, head: 9, wing: 4)
  txt(px(2.65), py(160), [$rho_"II"$], size: 16.5pt, weight: "bold")
  arrow((px(2.95), py(157)), (px(3.45), py(139)), stroke: black + 1.1pt, head: 9, wing: 4)

  // ---------------- 图例 ----------------
  rect(380, 386, 520, 448, fill: white, stroke: black + 1.3pt)
  draw.line(P(392, 404), P(452, 404), stroke: cred + 2.2pt)
  txt(462, 404, [应力], size: 13.5pt, weight: "bold", anchor: "west")
  marker("triangle", 422, 434, r: 6.2, fill: white, stroke: cblue + 1.4pt)
  txt(462, 434, [$rho$], size: 14pt, weight: "bold", anchor: "west")
})
