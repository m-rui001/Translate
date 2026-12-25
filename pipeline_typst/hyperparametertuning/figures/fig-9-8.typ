// 图 9.8：左：τ 的密度分布（黑/红，红斜线）与临界线；右：Severity 随 Δ 递减
#set page(width: 14cm, height: 14cm * 832 / 1433, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1433
#let H = 832
#let u = 14cm / W
#let gauss(x, mu, sd, h) = h * calc.exp(-((x - mu) * (x - mu)) / (2 * sd * sd))

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)
  // 顶部残留表头
  seg(u, 20, 40, 1300, 40, color: luma(110), thick: 0.8pt)
  for x in (40, 358, 675, 993, 1305) { seg(u, x, 15, x, 40, color: luma(110), thick: 0.8pt) }
  lbl(u, 1200, 16, [胜出·支持], size: 11pt)

  // ---------- 左面板：τ ∈ [-0.010, 0.025] → x [105, 625]；密度 0..270 → y 650..110 ----------
  let LX(v) = 105 + (v + 0.010) / 0.035 * 520
  let LY(d) = 650 - d / 270 * 540
  // 黑色密度 μ=0, σ=0.0009, h=270
  let pb = ()
  for i in range(0, 121) {
    let v = -0.003 + i * 0.0001
    pb.push((LX(v), LY(gauss(v, 0.0, 0.0009, 270))))
  }
  poly(u, pb, color: ink, thick: 1.4pt)
  // 红色斜线区（0.005..0.015）与红色密度
  for x in range(int(LX(0.005)), int(LX(0.015))) {
    let v = (x - 105) / 520 * 0.035 - 0.010
    seg(u, x, LY(gauss(v, 0.010, 0.0011, 270)), x, 650, color: rgb("#D83426"), thick: 0.9pt)
  }
  let pr = ()
  for x in range(int(LX(0.005)), int(LX(0.016))) { let v = (x - 105) / 520 * 0.035 - 0.010; pr.push((x, LY(gauss(v, 0.010, 0.0011, 270)))) }
  poly(u, pr, color: rgb("#D83426"), thick: 1.4pt)
  // 灰色小区域（0.0015..0.0035）
  for x in range(int(LX(0.0015)), int(LX(0.0035))) {
    let v = (x - 105) / 520 * 0.035 - 0.010
    seg(u, x, LY(gauss(v, 0.0, 0.0009, 270)), x, 650, color: luma(180), thick: 1.0pt)
  }
  seg(u, LX(0.0035), 100, LX(0.0035), 655, color: ink, thick: 1.2pt, dash: "dashed")
  seg(u, LX(0.020), 100, LX(0.020), 655, color: ink, thick: 1.1pt, dash: (1pt, 2.5pt))
  lbl(u, LX(0.0035) - 6, 118, [$tau_(1 - alpha)$], size: 9pt, rot: 90deg)
  lbl(u, LX(0.0035) + 8, 102, [×], size: 9pt)
  lbl(u, LX(0.020) + 4, 102, [×], size: 9pt)
  rect(u, 100, 100, 645, 655, fill: none, color: ink, thick: 1.2pt)
  for (v, s) in ((-0.010, "−0.010"), (0.000, "0.000"), (0.010, "0.010"), (0.020, "0.020")) { seg(u, LX(v), 655, LX(v), 667, color: ink, thick: 1.1pt); lbl(u, LX(v), 690, s, size: 9.5pt) }
  for (d, s) in ((0, "0"), (50, "50"), (100, "100"), (150, "150"), (200, "200"), (250, "250")) { seg(u, 88, LY(d), 100, LY(d), color: ink, thick: 1.1pt); lbl(u, 80, LY(d), s, size: 9.5pt, rot: -90deg) }
  lbl(u, 50, 380, [密度], size: 10.5pt, rot: -90deg)
  lbl(u, 350, 735, [$tau$], size: 11pt)

  // ---------- 右面板：Δ ∈ [0, 0.025] → x [870, 1290]；Severity → y 650..110 ----------
  let RX(v) = 870 + v / 0.025 * 420
  let RY(p) = 650 - p * 540
  let sc = ((0.0, 1.0), (0.008, 0.99), (0.012, 0.97), (0.015, 0.92), (0.017, 0.82), (0.0185, 0.68), (0.0195, 0.52), (0.0205, 0.36), (0.0215, 0.22), (0.0225, 0.12), (0.024, 0.05), (0.025, 0.03))
  spline(u, sc.map(p => (RX(p.at(0)), RY(p.at(1)))), color: ink, thick: 2.2pt)
  seg(u, RX(0.0195), 95, RX(0.0195), 655, color: ink, thick: 1.2pt, dash: "dashed")
  seg(u, 870, RY(0.8), 1290, RY(0.8), color: ink, thick: 1.2pt, dash: (6pt, 3pt, 1pt, 3pt))
  seg(u, 870, RY(0.0), 1290, RY(0.0), color: ink, thick: 1.0pt, dash: (1pt, 2.5pt))
  lbl(u, 950, RY(0.0) - 22, [p 值], size: 10pt)
  rect(u, 865, 100, 1295, 655, fill: none, color: ink, thick: 1.2pt)
  for (v, s) in ((0.000, "0.000"), (0.010, "0.010"), (0.020, "0.020")) { seg(u, RX(v), 655, RX(v), 667, color: ink, thick: 1.1pt); lbl(u, RX(v), 690, s, size: 9.5pt) }
  for (p, s) in ((0.0, "0.0"), (0.2, "0.2"), (0.4, "0.4"), (0.6, "0.6"), (0.8, "0.8"), (1.0, "1.0")) { seg(u, 853, RY(p), 865, RY(p), color: ink, thick: 1.1pt); lbl(u, 845, RY(p), s, size: 9.5pt, rot: -90deg) }
  lbl(u, 800, 380, [严重性], size: 10.5pt, rot: -90deg)
  lbl(u, 1080, 735, [$Delta$], size: 11pt)
})
