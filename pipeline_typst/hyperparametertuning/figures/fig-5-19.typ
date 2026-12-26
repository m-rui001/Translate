// 图 5.19：左：τ 的密度与拒绝域（红斜线）；右：Severity 随 Δ 的 S 曲线
#set page(width: 14cm, height: 14cm * 734 / 1439, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1439
#let H = 734
#let u = 14cm / W

// 左面板坐标：τ ∈ [-1, 2] → x [190, 642]；密度 0..1.7 → y 637..170
#let LX(v) = 190 + (v + 1) * 151
#let LY(d) = 637 - d * 275
#let gauss(x, mu, sd, h) = h * calc.exp(-((x - mu) * (x - mu)) / (2 * sd * sd))

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)

  // 顶部残留表头
  seg(u, 30, 40, 1409, 40, color: luma(120), thick: 0.8pt)
  lbl(u, 108, 10, [拒绝], size: 11pt)
  lbl(u, 1370, 10, [胜出·支持], size: 11pt)

  // ================= 左面板 =================
  // 红色拒绝域（τ > 0.15 的红色密度右尾）
  for x in range(int(LX(0.15)), int(LX(1.9))) {
    let v = (x - 190) / 151 - 1
    let yy = LY(gauss(v, 0.48, 0.24, 1.65))
    if yy < 638 { seg(u, x, yy, x, 637, color: rgb("#D83426"), thick: 1.1pt) }
  }
  // 黑色原假设密度
  let pb = ()
  for x in range(int(LX(-0.9)), int(LX(1.2))) {
    let v = (x - 190) / 151 - 1
    pb.push((x, LY(gauss(v, 0.0, 0.17, 1.65))))
  }
  poly(u, pb, color: ink, thick: 1.5pt)
  // 红色备择密度
  let pr = ()
  for x in range(int(LX(0.0)), int(LX(1.8))) {
    let v = (x - 190) / 151 - 1
    pr.push((x, LY(gauss(v, 0.48, 0.24, 1.65))))
  }
  poly(u, pr, color: rgb("#D83426"), thick: 1.5pt)
  seg(u, LX(0.15), 160, LX(0.15), 637, color: ink, thick: 1.3pt, dash: "dashed")
  lbl(u, LX(0.15) + 16, 190, [$tau_(1 - alpha)$], size: 10pt, rot: -90deg)
  rect(u, 185, 160, 650, 650, fill: none, color: ink, thick: 1.2pt)
  for v in (-1.0, -0.5, 0.0, 0.5, 1.0, 1.5, 2.0) { seg(u, LX(v), 650, LX(v), 662, color: ink, thick: 1.1pt); lbl(u, LX(v), 690, v, size: 10.5pt, rot: 35deg) }
  for d in (0.0, 0.5, 1.0, 1.5) { seg(u, 173, LY(d), 185, LY(d), color: ink, thick: 1.1pt); lbl(u, 164, LY(d), d, size: 10.5pt, rot: -90deg) }
  lbl(u, 95, 400, [密度], size: 11pt, rot: -90deg)

  // ================= 右面板 =================
  // 坐标：Δ ∈ [0,1] → x [920, 1320]；Severity → y [637, 170]
  let RX(v) = 920 + v * 400
  let RY(v) = 637 - v * 467
  let sc = ((0.0, 0.15), (0.1, 0.25), (0.2, 0.37), (0.3, 0.50), (0.4, 0.63), (0.5, 0.75), (0.6, 0.85), (0.7, 0.92), (0.8, 0.96), (0.9, 0.985), (1.0, 1.0))
  spline(u, sc.map(p => (RX(p.at(0)), RY(p.at(1)))), color: ink, thick: 2.0pt)
  seg(u, RX(0.28), 160, RX(0.28), 637, color: ink, thick: 1.3pt, dash: "dashed")
  seg(u, RX(0.5), 160, RX(0.5), 637, color: ink, thick: 1.3pt, dash: (6pt, 3pt, 1pt, 3pt))
  lbl(u, RX(0.28), 668, [$overline(y)$], size: 10pt)
  lbl(u, RX(0.5) + 12, 668, [$mu_1$], size: 10pt)
  rect(u, 915, 160, 1325, 650, fill: none, color: ink, thick: 1.2pt)
  for v in (0.0, 0.2, 0.4, 0.6, 0.8, 1.0) { seg(u, RX(v), 650, RX(v), 662, color: ink, thick: 1.1pt); lbl(u, RX(v), 690, v, size: 10.5pt, rot: 35deg) }
  for v in (0.0, 0.2, 0.4, 0.6, 0.8, 1.0) { seg(u, 903, RY(v), 915, RY(v), color: ink, thick: 1.1pt); lbl(u, 894, RY(v), v, size: 10.5pt, rot: -90deg) }
  lbl(u, 790, 400, [严重性], size: 11pt, rot: -90deg)
})
