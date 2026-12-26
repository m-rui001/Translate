// 图 5.9：左：τ 的 rejected 分布与 power 分布（红/蓝斜线）；右：Severity 随 τ 递减
#set page(width: 14cm, height: 14cm * 786 / 1414, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1414
#let H = 786
#let u = 14cm / W
#let gauss(x, mu, sd, h) = h * calc.exp(-((x - mu) * (x - mu)) / (2 * sd * sd))

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)
  lbl(u, 35, 16, [130], size: 8pt)
  lbl(u, 780, 12, [1. Bartz-Beielstein et al.], size: 10pt, style: "italic")
  lbl(u, 250, 168, [130], size: 8pt)

  // 左面板：τ ∈ [-5,5] → x [125,615]；密度 0..0.4 → y [560,105]
  let LX(v) = 125 + (v + 5) * 49
  let LY(d) = 560 - d * 1140
  // 红色斜线区（0.3..2.5）
  for x in range(int(LX(0.3)), int(LX(2.5))) {
    let v = (x - 125) / 49 - 5
    seg(u, x, LY(gauss(v, 2.8, 0.85, 0.40)), x, 560, color: rgb("#D83426"), thick: 1.0pt)
  }
  // 蓝色斜线区（2.5..5）
  for x in range(int(LX(2.5)), int(LX(5))) {
    let v = (x - 125) / 49 - 5
    seg(u, x, LY(gauss(v, 3.6, 0.95, 0.40)), x, 560, color: rgb("#2E4FC4"), thick: 1.0pt)
  }
  let pr = ()
  for x in range(int(LX(0)), int(LX(5))) { let v = (x - 125) / 49 - 5; pr.push((x, LY(gauss(v, 2.8, 0.85, 0.40)))) }
  poly(u, pr, color: rgb("#D83426"), thick: 1.4pt)
  let pu = ()
  for x in range(int(LX(0.5)), int(LX(5))) { let v = (x - 125) / 49 - 5; pu.push((x, LY(gauss(v, 3.6, 0.95, 0.40)))) }
  poly(u, pu, color: rgb("#2E4FC4"), thick: 1.4pt)
  let pb = ()
  for x in range(int(LX(-5)), int(LX(2.5))) { let v = (x - 125) / 49 - 5; pb.push((x, LY(gauss(v, 0, 1.15, 0.40)))) }
  poly(u, pb, color: ink, thick: 1.5pt)
  seg(u, LX(2.5), 100, LX(2.5), 565, color: ink, thick: 1.2pt, dash: "dashed")
  lbl(u, LX(2.5) - 8, 112, [$tau_(1 - alpha)$], size: 10pt, rot: 90deg)
  lbl(u, LX(2.5) + 8, 98, [×], size: 10pt)
  rect(u, 120, 100, 645, 565, fill: none, color: ink, thick: 1.2pt)
  for (v, s) in ((-4, "−4"), (-2, "−2"), (0, "0"), (2, "2"), (4, "4")) { seg(u, LX(v), 565, LX(v), 577, color: ink, thick: 1.1pt); lbl(u, LX(v), 603, s, size: 10pt) }
  for (d, s) in ((0.0, "0.0"), (0.1, "0.1"), (0.2, "0.2"), (0.3, "0.3"), (0.4, "0.4")) { seg(u, 108, LY(d), 120, LY(d), color: ink, thick: 1.1pt); lbl(u, 100, LY(d), s, size: 10pt, rot: -90deg) }
  lbl(u, 48, 330, [密度], size: 11pt, rot: -90deg)
  lbl(u, 370, 650, [$tau$], size: 12pt)

  // 右面板：τ ∈ [0,6] → x [830,1235]；Severity → y [560,110]
  let RX(v) = 830 + v * 67.5
  let RY(p) = 560 - p * 450
  let sc = ((0, 0.99), (0.5, 0.96), (1.0, 0.90), (1.5, 0.80), (2.0, 0.66), (2.5, 0.48), (3.0, 0.33), (3.5, 0.20), (4.0, 0.11), (4.5, 0.06), (5.0, 0.03), (6.0, 0.01))
  spline(u, sc.map(p => (RX(p.at(0)), RY(p.at(1)))), color: ink, thick: 2.2pt)
  seg(u, RX(2.5), 98, RX(2.5), 565, color: ink, thick: 1.2pt, dash: "dashed")
  seg(u, 830, RY(0.8), 1235, RY(0.8), color: ink, thick: 1.2pt, dash: (6pt, 3pt, 1pt, 3pt))
  seg(u, 830, RY(1.0), 1235, RY(1.0), color: ink, thick: 1.0pt, dash: (1pt, 2.5pt))
  seg(u, 830, RY(0.0), 1235, RY(0.0), color: ink, thick: 1.0pt, dash: (1pt, 2.5pt))
  lbl(u, RX(2.5) - 70, 100, [1 −（p 值）], size: 10pt)
  lbl(u, RX(2.5), 550, [$overline(y)$], size: 11pt)
  rect(u, 830, 98, 1235, 565, fill: none, color: ink, thick: 1.2pt)
  for (v, s) in ((0, "0"), (1, "1"), (2, "2"), (3, "3"), (4, "4"), (5, "5"), (6, "6")) { seg(u, RX(v), 565, RX(v), 577, color: ink, thick: 1.1pt); lbl(u, RX(v), 603, s, size: 10pt) }
  for (p, s) in ((0.0, "0.0"), (0.2, "0.2"), (0.4, "0.4"), (0.6, "0.6"), (0.8, "0.8"), (1.0, "1.0")) { seg(u, 818, RY(p), 830, RY(p), color: ink, thick: 1.1pt); lbl(u, 810, RY(p), s, size: 10pt, rot: -90deg) }
  lbl(u, 760, 330, [严重性], size: 11pt, rot: -90deg)
  lbl(u, 1030, 650, [$tau$], size: 12pt)
})
