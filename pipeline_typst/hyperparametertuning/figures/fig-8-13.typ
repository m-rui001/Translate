// 图 8.13：左：τ 的密度分布（黑/红/蓝，红蓝斜线）；右：Severity 随 Δ 递减，p 值标注
// 坐标按原图（1414×810 px）实测面板位置重绘；不再包含原书页眉/页码。
#set page(width: 14cm, height: 14cm * 810 / 1414, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1414
#let H = 810
#let u = 14cm / W
#let gauss(x, mu, sd, h) = h * calc.exp(-((x - mu) * (x - mu)) / (2 * sd * sd))

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)

  // ---------- 左面板：x [150,676]，y [100,656] ----------
  // τ 轴刻度实测：-0.005@170, 0.000@332, 0.005@494, 0.010@655
  let LX(v) = 332 + v / 0.005 * 162
  // 密度轴刻度实测：0@635, 400@207
  let LY(d) = 635 - d * (428 / 400)

  // 红色密度（μ=0.0048，σ=0.00055，h=405）与蓝色密度（μ=0.0057，σ=0.0006，h=390）的斜线
  for (mu, sd, hh, col, v0, v1) in (
    (0.0048, 0.00055, 405, rgb("#D83426"), 0.0022, 0.0074),
    (0.0057, 0.0006, 390, rgb("#2E4FC4"), 0.0038, 0.0079),
  ) {
    let x = LX(v0)
    while x <= LX(v1) {
      let v = (x - 332) / 162 * 0.005
      let y = LY(gauss(v, mu, sd, hh))
      if gauss(v, mu, sd, hh) > 1.5 {
        seg(u, x, y + 2, x + 14, 635, color: col.lighten(25%), thick: 0.55pt)
      }
      x += 5.5
    }
  }

  // 黑色密度：μ=0, σ=0.0008, h=480
  let pb = ()
  for i in range(0, 121) {
    let v = -0.003 + i * 0.0001
    pb.push((LX(v), LY(gauss(v, 0.0, 0.0008, 480))))
  }
  poly(u, pb, color: ink, thick: 1.3pt)
  // 红色、蓝色密度外轮廓
  let pr = ()
  for i in range(0, 121) {
    let v = 0.0022 + i * (0.0052 / 120)
    pr.push((LX(v), LY(gauss(v, 0.0048, 0.00055, 405))))
  }
  poly(u, pr, color: rgb("#D83426"), thick: 1.3pt)
  let pu = ()
  for i in range(0, 121) {
    let v = 0.0038 + i * (0.0041 / 120)
    pu.push((LX(v), LY(gauss(v, 0.0057, 0.0006, 390))))
  }
  poly(u, pu, color: rgb("#2E4FC4"), thick: 1.3pt)

  // 分割阈值 τ_{1−α} = 0.0014
  seg(u, LX(0.0014), 120, LX(0.0014), 652, color: ink, thick: 1.1pt, dash: "dashed")
  lbl(u, LX(0.0014) - 12, 152, [$tau_(1 - alpha)$], size: 8.4pt, rot: -90deg)
  lbl(u, LX(0.0014) + 3, 118, [×], size: 9pt)

  rect(u, 150, 100, 676, 656, fill: none, color: ink, thick: 1.2pt)
  for (v, s) in ((-0.005, "−0.005"), (0.000, "0.000"), (0.005, "0.005"), (0.010, "0.010")) {
    seg(u, LX(v), 656, LX(v), 667, color: ink, thick: 1.1pt)
    lbl(u, LX(v), 692, s, size: 8.4pt)
  }
  for (d, s) in ((0, "0"), (100, "100"), (200, "200"), (300, "300"), (400, "400")) {
    seg(u, 150, LY(d), 139, LY(d), color: ink, thick: 1.1pt)
    lbl(u, 132, LY(d), s, size: 8.4pt, rot: -90deg)
  }
  lbl(u, 92, 378, [密度], size: 9.6pt, rot: -90deg)
  lbl(u, 413, 744, [$tau$], size: 10pt)

  // ---------- 右面板：x [860,1385]，y [100,656] ----------
  // Δ 轴刻度实测：0.000@879、0.004@1073、0.008@1267（每 0.002 为 97 px）
  let RX(v) = 879 + v / 0.002 * 97
  // Severity 轴刻度实测：0.0@635、1.0@121
  let RY(p) = 635 - p * 514
  let sc = ((0.0, 1.0), (0.003, 0.995), (0.004, 0.96), (0.0048, 0.86), (0.0055, 0.68), (0.0060, 0.50), (0.0065, 0.34), (0.0070, 0.20), (0.0075, 0.10), (0.0080, 0.05), (0.0085, 0.025), (0.0090, 0.015))
  spline(u, sc.map(p => (RX(p.at(0)), RY(p.at(1)))), color: ink, thick: 2.3pt)
  // 垂直虚线（所述差异 Δ = 0.005）与水平点划线（severity = 0.8）
  seg(u, RX(0.005), RY(0.03), RX(0.005), 652, color: ink, thick: 1.1pt, dash: "dashed")
  seg(u, 862, RY(0.8), 1383, RY(0.8), color: ink, thick: 1.0pt, dash: (6pt, 3pt, 1pt, 3pt))
  // p 值虚线（severity = 0）
  seg(u, 862, RY(0.0), 1330, RY(0.0), color: ink, thick: 0.9pt, dash: (1pt, 2.5pt))
  lbl(u, 952, 616, [p 值], size: 8.8pt)

  rect(u, 860, 100, 1385, 656, fill: none, color: ink, thick: 1.2pt)
  for v in (0.000, 0.002, 0.004, 0.006, 0.008, 0.010) {
    seg(u, RX(v), 656, RX(v), 667, color: ink, thick: 1.1pt)
  }
  for (v, s) in ((0.000, "0.000"), (0.004, "0.004"), (0.008, "0.008")) {
    lbl(u, RX(v), 692, s, size: 8.4pt)
  }
  for (p, s) in ((0.0, "0.0"), (0.2, "0.2"), (0.4, "0.4"), (0.6, "0.6"), (0.8, "0.8"), (1.0, "1.0")) {
    seg(u, 860, RY(p), 849, RY(p), color: ink, thick: 1.1pt)
    lbl(u, 842, RY(p), s, size: 8.4pt, rot: -90deg)
  }
  lbl(u, 802, 378, [严重性], size: 9.6pt, rot: -90deg)
  lbl(u, 1122, 744, [$Delta$], size: 10pt)
})
