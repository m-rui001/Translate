// 图 5.4：τ 的三种密度（黑色、红色、蓝色）与拒绝域边界（τ_{1-α} 等虚线）
#set page(width: 14cm, height: 14cm * 616 / 1234, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1234
#let H = 616
#let u = 14cm / W
#let X(v) = 195 + v * 3.42
#let Y(d) = 470 - d * 41000
#let gauss(x, mu, sd, h) = h * calc.exp(-((x - mu) * (x - mu)) / (2 * sd * sd))

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)

  // 蓝色密度（在 85..250 区间以斜线密排填充）
  for x in range(int(X(85)), int(X(250))) {
    let v = (x - 195) / 3.42
    let yy = Y(gauss(v, 200, 42, 0.0087))
    if yy < 485 { seg(u, x, yy, x, 485, color: rgb("#2E4FC4"), thick: 0.9pt) }
  }
  let pb = ()
  for x in range(int(X(40)), int(X(250))) {
    let v = (x - 195) / 3.42
    pb.push((x, Y(gauss(v, 200, 42, 0.0087))))
  }
  poly(u, pb, color: rgb("#2E4FC4"), thick: 1.4pt)
  // 灰色填充（85..110 区间）
  for x in range(int(X(85)), int(X(110))) {
    let v = (x - 195) / 3.42
    let yy = Y(gauss(v, 200, 42, 0.0087))
    if yy < 485 { seg(u, x, yy, x, 485, color: luma(170), thick: 1.0pt) }
  }
  // 红色小密度（0..85）
  for x in range(int(X(0)), int(X(85))) {
    let v = (x - 195) / 3.42
    let yy = Y(gauss(v, 45, 35, 0.00045))
    seg(u, x, yy, x, 485, color: rgb("#D83426"), thick: 1.0pt)
  }
  let pr = ()
  for x in range(int(X(-8)), int(X(85))) {
    let v = (x - 195) / 3.42
    pr.push((x, Y(gauss(v, 45, 35, 0.00045))))
  }
  poly(u, pr, color: rgb("#D83426"), thick: 1.3pt)
  // 黑色密度（单调下降）
  let blk = ((14, 0.0089), (30, 0.0081), (50, 0.0068), (70, 0.0053), (90, 0.0040), (110, 0.0031), (150, 0.0020), (200, 0.0009), (250, 0.0004))
  spline(u, blk.map(p => (X(p.at(0)), Y(p.at(1)))), color: ink, thick: 1.5pt)
  // 竖虚线
  seg(u, X(85), 70, X(85), 485, color: ink, thick: 1.2pt, dash: "dashed")
  seg(u, X(110), 70, X(110), 485, color: ink, thick: 1.2pt, dash: (6pt, 3pt, 1pt, 3pt))
  lbl(u, X(85) - 14, 100, [$tau_(1 - alpha)$], size: 10pt, rot: -90deg)
  lbl(u, X(110) - 4, 90, [$alpha$], size: 10pt, rot: -90deg)

  rect(u, 185, 70, 1050, 485, fill: none, color: ink, thick: 1.2pt)
  for (v, s) in ((0, "0"), (50, "50"), (100, "100"), (150, "150"), (200, "200"), (250, "250")) { seg(u, X(v), 485, X(v), 497, color: ink, thick: 1.1pt); lbl(u, X(v), 522, s, size: 10.5pt) }
  for (d, s) in ((0.000, "0.000"), (0.002, "0.002"), (0.004, "0.004"), (0.006, "0.006"), (0.008, "0.008")) { seg(u, 173, Y(d), 185, Y(d), color: ink, thick: 1.1pt); lbl(u, 165, Y(d), s, size: 10.5pt, rot: -90deg) }
  lbl(u, 62, 280, [密度], size: 11.5pt, rot: -90deg)
  lbl(u, 620, 560, [$tau$], size: 12pt)
})
