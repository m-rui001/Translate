// 图 5.8：左：τ 的 rejected 分布（红斜线）；右：Severity 与 p 值（递增）
#set page(width: 14cm, height: 14cm * 773 / 1414, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1414
#let H = 773
#let u = 14cm / W
#let gauss(x, mu, sd, h) = h * calc.exp(-((x - mu) * (x - mu)) / (2 * sd * sd))

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)
  lbl(u, 30, 16, [170], size: 8pt)
  lbl(u, 780, 12, [1. Bartz-Beielstein et al.], size: 10pt, style: "italic")
  lbl(u, 240, 168, [170], size: 8pt)

  // 左面板：τ ∈ [-5,5] → x [120,610]；密度 0..0.4 → y [540,100]
  let LX(v) = 120 + (v + 5) * 49
  let LY(d) = 540 - d * 1100
  for x in range(int(LX(1.4)), int(LX(4.9))) {
    let v = (x - 120) / 49 - 5
    seg(u, x, LY(gauss(v, 2.6, 0.9, 0.39)), x, 540, color: rgb("#D83426"), thick: 1.0pt)
  }
  let pr = ()
  for x in range(int(LX(-1)), int(LX(5))) { let v = (x - 120) / 49 - 5; pr.push((x, LY(gauss(v, 2.6, 0.9, 0.39)))) }
  poly(u, pr, color: rgb("#D83426"), thick: 1.4pt)
  let pb = ()
  for x in range(int(LX(-5)), int(LX(2.5))) { let v = (x - 120) / 49 - 5; pb.push((x, LY(gauss(v, 0, 1.15, 0.40)))) }
  poly(u, pb, color: ink, thick: 1.5pt)
  seg(u, LX(1.4), 96, LX(1.4), 545, color: ink, thick: 1.2pt, dash: "dashed")
  lbl(u, LX(1.4) - 8, 110, [$tau_(1 - alpha)$], size: 10pt, rot: 90deg)
  lbl(u, LX(1.4) + 8, 96, [×], size: 10pt)
  rect(u, 115, 96, 640, 545, fill: none, color: ink, thick: 1.2pt)
  for (v, s) in ((-4, "−4"), (-2, "−2"), (0, "0"), (2, "2"), (4, "4")) { seg(u, LX(v), 545, LX(v), 557, color: ink, thick: 1.1pt); lbl(u, LX(v), 583, s, size: 10pt) }
  for (d, s) in ((0.0, "0.0"), (0.1, "0.1"), (0.2, "0.2"), (0.3, "0.3"), (0.4, "0.4")) { seg(u, 103, LY(d), 115, LY(d), color: ink, thick: 1.1pt); lbl(u, 95, LY(d), s, size: 10pt, rot: -90deg) }
  lbl(u, 45, 320, [密度], size: 11pt, rot: -90deg)
  lbl(u, 365, 630, [$tau$], size: 12pt)

  // 右面板：τ ∈ [0,4] → x [820,1230]；Severity 0..1 → y [540,100]；递增
  let RX(v) = 820 + v * 102.5
  let RY(p) = 540 - p * 440
  let sc = ((0, 0.12), (0.5, 0.20), (1.0, 0.40), (1.5, 0.62), (2.0, 0.80), (2.5, 0.90), (3.0, 0.96), (3.5, 0.99), (4.0, 1.0))
  spline(u, sc.map(p => (RX(p.at(0)), RY(p.at(1)))), color: ink, thick: 2.2pt)
  seg(u, RX(1.05), 96, RX(1.05), 545, color: ink, thick: 1.2pt, dash: "dashed")
  seg(u, 820, RY(0.8), 1230, RY(0.8), color: ink, thick: 1.2pt, dash: (6pt, 3pt, 1pt, 3pt))
  seg(u, 820, RY(0.1), 1230, RY(0.1), color: ink, thick: 1.1pt, dash: (1pt, 2.5pt))
  lbl(u, RX(1.05), 530, [$overline(y)$], size: 11pt)
  lbl(u, RX(3.4), RY(0.1) - 16, [p 值], size: 10.5pt)
  rect(u, 820, 96, 1230, 545, fill: none, color: ink, thick: 1.2pt)
  for (v, s) in ((0, "0"), (1, "1"), (2, "2"), (3, "3"), (4, "4")) { seg(u, RX(v), 545, RX(v), 557, color: ink, thick: 1.1pt); lbl(u, RX(v), 583, s, size: 10pt) }
  for (p, s) in ((0.0, "0.0"), (0.2, "0.2"), (0.4, "0.4"), (0.6, "0.6"), (0.8, "0.8"), (1.0, "1.0")) { seg(u, 808, RY(p), 820, RY(p), color: ink, thick: 1.1pt); lbl(u, 800, RY(p), s, size: 10pt, rot: -90deg) }
  lbl(u, 750, 320, [严重性], size: 11pt, rot: -90deg)
  lbl(u, 1020, 630, [$tau$], size: 12pt)
})
