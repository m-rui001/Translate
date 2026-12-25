// =====================================================================
// 图 9.8 —— 双对数坐标下不均匀应变 η 随晶粒尺寸 d 的变化
// 原图：figures/fig_9_8.png（886×606）
// Ni-W 纳米晶（空心圆，4 点）与 Ni（空心三角，3 点）；虚线斜率 −1/2。
// 注意：原图横轴刻度与数字标在顶部。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_p2r2.typ": p2-kit

#let W = 886
#let H = 606
#let wcm = 13.0
#let (u, P, ln, rect, circ, ell, txt, arrow, marker, err) = p2-kit(W, H, wcm: wcm)

// 双对数坐标映射：x 193–833（d = 1–1000 nm），y 81–516（η = 0.1–0.001）
#let px(d) = 193 + calc.log(d, base: 10) / 3 * 640
#let py(eta) = 516 - (calc.log(eta, base: 10) + 3) / 2 * 435

#let niw = ((6.56, 0.01292), (7.51, 0.01211), (9.30, 0.01010), (10.40, 0.01025))
#let ni = ((47.6, 0.00687), (52.5, 0.00648), (269, 0.00281))

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 12pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标框 ----------------
  rect(193, 81, 833, 516, stroke: black + 1.6pt)

  // x 轴：顶部标注 1 / 10 / 100 / 1000；顶部内向刻度（主刻度 + 2–9 小刻度）
  for k in range(0, 3) {
    let x0 = 193 + k * 640 / 3
    let x1 = 193 + (k + 1) * 640 / 3
    draw.line(P(x0, 81), P(x0, 81 + 12), stroke: black + 1.3pt)
    for m in range(2, 10) {
      let xm = x0 + calc.log(m, base: 10) * 640 / 3
      draw.line(P(xm, 81), P(xm, 81 + 7), stroke: black + 1.2pt)
    }
    if k == 2 {
      draw.line(P(x1, 81), P(x1, 81 + 12), stroke: black + 1.3pt)
    }
  }
  txt(px(1), 40, "1", size: 13.5pt)
  txt(px(10), 40, "10", size: 13.5pt)
  txt(px(100), 40, "100", size: 13.5pt)
  txt(px(1000), 40, "1000", size: 13.5pt)

  // y 轴：左侧内向刻度（主刻度 0.1/0.01/0.001 + 2–9 小刻度）
  for k in range(0, 2) {
    let y0 = 516 - k * 435 / 2
    let y1 = 516 - (k + 1) * 435 / 2
    draw.line(P(193, y0), P(193 + 16, y0), stroke: black + 1.3pt)
    for m in range(2, 10) {
      let ym = y0 - calc.log(m, base: 10) * 435 / 2
      draw.line(P(193, ym), P(193 + 8, ym), stroke: black + 1.2pt)
    }
    if k == 1 {
      draw.line(P(193, y1), P(193 + 16, y1), stroke: black + 1.3pt)
    }
  }
  txt(180, 81, "0.1", size: 13.5pt, anchor: "east")
  txt(180, 298.5, "0.01", size: 13.5pt, anchor: "east")
  txt(180, 516, "0.001", size: 13.5pt, anchor: "east")

  // ---------------- 轴标题（原图粗体） ----------------
  txt(32, 300, [非均匀应变，$eta$], size: 14.5pt, weight: "bold", rot: -90deg)
  txt(513, 579, [晶粒尺寸，d/ nm], size: 14.5pt, weight: "bold")

  // ---------------- 斜率为 −1/2 的虚线 ----------------
  draw.line(P(255, 181), P(830, 483), stroke: (paint: black, thickness: 1.8pt, dash: "dashed"))

  // ---------------- 斜率三角形与 −1/2 标注 ----------------
  draw.line(P(553, 236), P(685, 236), P(685, 303), close: true, stroke: black + 1.5pt)
  txt(610, 209, [−1/2], size: 14pt)

  // ---------------- 数据点 ----------------
  for p in niw {
    circ(px(p.at(0)), py(p.at(1)), 10.0, stroke: black + 1.5pt)
  }
  for p in ni {
    marker("triangle", px(p.at(0)), py(p.at(1)), r: 10.0, fill: white, stroke: black + 1.5pt)
  }

  // ---------------- 图例框 ----------------
  rect(247, 394, 380, 501, fill: white, stroke: black + 1.4pt)
  circ(271, 423, 10.0, stroke: black + 1.5pt)
  txt(291, 423, [Ni-W], size: 14pt, weight: "bold", anchor: "west")
  marker("triangle", 271, 474, r: 10.0, fill: white, stroke: black + 1.5pt)
  txt(291, 474, [Ni], size: 14pt, weight: "bold", anchor: "west")
})
