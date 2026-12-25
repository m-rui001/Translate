// =====================================================================
// 图 9.5 —— 双对数坐标下位错密度 ρ_II 与平均晶粒尺寸 d 的关系
// 原图：figures/fig_9_5.png（889×682）
// 红色圆点：Al（带误差棒）；蓝色三角：Ni；三段黑色拟合线，斜率三角形标 −1。
// 原图字体为衬线体（Times）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_p2r2.typ": p2-kit

#let W = 889
#let H = 682
#let wcm = 13.0
#let (u, P, ln, rect, circ, ell, txt, arrow, marker, err) = p2-kit(W, H, wcm: wcm, font: "Times New Roman")

#let cred = rgb("#e0281c")
#let cblue = rgb("#2b3e9c")

// 双对数映射：x 130–868，log10(d) 从 −1.52 到 1.432；y 567–11，log10(ρ) 从 −0.07 到 2.26
#let px(d) = 130 + (calc.log(d, base: 10) + 1.52) / 2.952 * 738
#let py(v) = 551 - calc.log(v, base: 10) * 246

// ---- Al 数据（d / µm, ρ / 10^14 m^-2, 误差上, 误差下） ----
#let al = (
  (0.516, 9.7, 10.3, 9.1), (0.556, 8.5, 9.1, 7.9), (0.585, 9.15, 9.8, 8.5),
  (0.569, 7.7, 8.3, 7.1), (0.62, 8.05, 8.6, 7.5), (0.90, 6.2, 6.6, 5.8),
  (1.20, 4.0, 4.3, 3.7), (1.75, 5.3, 6.0, 4.7),
  (2.52, 1.77, 1.9, 1.65), (3.02, 1.66, 1.78, 1.55), (3.3, 1.60, 1.70, 1.50),
  (7.8, 1.66, 1.78, 1.55), (9.6, 1.75, 1.88, 1.63), (9.7, 1.45, 1.56, 1.35),
  (19.0, 1.14, 1.22, 1.06), (21.7, 1.03, 1.10, 0.97), (25.1, 1.34, 1.44, 1.25),
)
#let ni = ((0.0525, 114), (0.291, 19.8))

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: "Times New Roman", size: 14pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标框 ----------------
  rect(130, 11, 868, 567, stroke: black + 1.3pt)

  // x 轴：对数刻度 0.03–30，主刻度 0.1/1/10，小刻度 2–9（含 0.01 十倍程的 3–9）
  for k in range(-1, 3) {
    let base = calc.pow(10, k - 1)
    for m in range(1, 10) {
      let d = base * m
      if d >= 0.03 and d < 30 {
        let len = if m == 1 { 16 } else { 9 }
        draw.line(P(px(d), 567), P(px(d), 567 - len), stroke: black + 1.0pt)
      }
    }
  }
  for k in range(0, 3) {
    let d = calc.pow(10, k - 1)
    txt(px(d), 612, [$10^(#(k - 1))$], size: 14.5pt)
  }
  for k in range(-1, 3) {
    let base = calc.pow(10, k - 1)
    for m in range(2, 7) {
      let d = base * m
      if d >= 0.03 and d < 30 {
        txt(px(d), 595, str(m), size: 10.5pt)
      }
    }
  }
  // y 轴：对数刻度 0.8–160，主刻度 1/10/100，小刻度 2–9
  for k in range(-1, 3) {
    let base = calc.pow(10, k)
    for m in range(1, 10) {
      let v = base * m
      if v >= 0.8 and v <= 160 {
        let len = if m == 1 { 16 } else { 9 }
        draw.line(P(130, py(v)), P(130 + len, py(v)), stroke: black + 1.0pt)
      }
    }
  }
  txt(118, py(1), "1", size: 14.5pt, anchor: "east")
  txt(118, py(10), "10", size: 14.5pt, anchor: "east")
  txt(118, py(100), "100", size: 14.5pt, anchor: "east")
  for k in range(-1, 3) {
    let base = calc.pow(10, k)
    for m in (2, 4, 6, 8) {
      let v = base * m
      if v >= 0.8 and v < 160 {
        txt(121, py(v), str(m), size: 10.5pt, anchor: "east")
      }
    }
  }

  // ---------------- 轴标题 ----------------
  txt(38, 300, [位错密度，$rho_"II"$ / $10^(14)$ $"m"^(-2)$], size: 14.5pt, weight: "bold", rot: -90deg)
  txt(500, 655, [平均晶粒尺寸，d /µm], size: 14.5pt, weight: "bold")

  // ---------------- 分段拟合线 ----------------
  draw.line(P(px(0.058), py(114)), P(px(0.30), py(18.2)), stroke: black + 1.4pt)
  draw.line(P(px(0.40), py(11.2)), P(px(2.95), py(1.85)), stroke: black + 1.4pt)
  draw.line(P(px(2.95), py(1.85)), P(px(27), py(1.40)), stroke: black + 1.4pt)

  // ---------------- 斜率三角形与 −1 ----------------
  draw.line(P(395, 113), P(520, 113), P(520, 233), close: true, stroke: black + 1.0pt)
  txt(553, 160, [−1], size: 14.5pt, weight: "bold")

  // ---------------- Al 数据点（红圆 + 误差棒） ----------------
  for p in al {
    let (d, v, vt, vb) = p
    err(px(d), py(vt), py(vb), cap: 6, stroke: cred + 1.2pt)
    circ(px(d), py(v), 7.2, fill: cred, stroke: cred + 0.5pt)
  }
  // ---------------- Ni 数据点（蓝三角） ----------------
  for p in ni {
    marker("triangle", px(p.at(0)), py(p.at(1)), r: 10, fill: cblue, stroke: cblue + 0.5pt)
  }

  // ---------------- 图例框 ----------------
  rect(655, 71, 780, 162, fill: white, stroke: black + 1.3pt)
  circ(686, 95, 7.2, fill: cred, stroke: cred + 0.5pt)
  txt(708, 95, [Al], size: 14.5pt, weight: "bold", anchor: "west")
  marker("triangle", 686, 136, r: 10, fill: cblue, stroke: cblue + 0.5pt)
  txt(708, 136, [Ni], size: 14.5pt, weight: "bold", anchor: "west")
})
