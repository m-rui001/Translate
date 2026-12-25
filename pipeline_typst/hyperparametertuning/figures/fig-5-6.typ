// 图 5.6：左：τ 的三条密度（原假设/备择/观测）与 1-α 临界线；右：Severity 与 p 值
#set page(width: 14cm, height: 14cm * 774 / 1414, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1414
#let H = 774
#let u = 14cm / W
#let gauss(x, mu, sd, h) = h * calc.exp(-((x - mu) * (x - mu)) / (2 * sd * sd))

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)
  // 页面残留页眉
  lbl(u, 60, 12, [1. Bartz-Beielstein et al.], size: 10pt, style: "italic")
  lbl(u, 245, 168, [170], size: 8pt)

  // ============ 左面板：τ ∈ [-5,20] → x [110,590]；密度 0..0.13 → y = 420 - d*2700 ============
  let LX(v) = 110 + (v + 5) * 19.2
  let LY(d) = 530 - d * 3200
  // 红色密度填充（-5..8.5）
  for x in range(int(LX(-5)), int(LX(9))) {
    let v = (x - 110) / 19.2 - 5
    seg(u, x, LY(gauss(v, 5.5, 2.3, 0.090)), x, 540, color: rgb("#D83426"), thick: 1.0pt)
  }
  // 蓝色密度填充（8.5..20）
  for x in range(int(LX(8.5)), int(LX(19.5))) {
    let v = (x - 110) / 19.2 - 5
    seg(u, x, LY(gauss(v, 11, 2.4, 0.130)), x, 540, color: rgb("#2E4FC4"), thick: 1.0pt)
  }
  // 黑色密度
  let pb = ()
  for x in range(int(LX(-5)), int(LX(8))) { let v = (x - 110) / 19.2 - 5; pb.push((x, LY(gauss(v, 0, 2.2, 0.128)))) }
  poly(u, pb, color: ink, thick: 1.5pt)
  // 蓝色曲线
  let pu = ()
  for x in range(int(LX(3)), int(LX(20))) { let v = (x - 110) / 19.2 - 5; pu.push((x, LY(gauss(v, 11, 2.4, 0.130)))) }
  poly(u, pu, color: rgb("#2E4FC4"), thick: 1.4pt)
  // 红色曲线
  let pr = ()
  for x in range(int(LX(-5)), int(LX(9))) { let v = (x - 110) / 19.2 - 5; pr.push((x, LY(gauss(v, 5.5, 2.3, 0.090)))) }
  poly(u, pr, color: rgb("#D83426"), thick: 1.4pt)
  // 临界虚线
  seg(u, LX(8.5), 105, LX(8.5), 540, color: ink, thick: 1.2pt, dash: "dashed")
  lbl(u, LX(8.5) - 8, 120, [$tau_(1 - alpha)$], size: 10pt, rot: 90deg)
  lbl(u, LX(8.5) + 8, 105, [×], size: 10pt)
  rect(u, 105, 105, 610, 540, fill: none, color: ink, thick: 1.2pt)
  for (v, s) in ((-5, "−5"), (0, "0"), (5, "5"), (10, "10"), (15, "15"), (20, "20")) { seg(u, LX(v), 540, LX(v), 552, color: ink, thick: 1.1pt); lbl(u, LX(v), 578, s, size: 10pt) }
  for (d, s) in ((0.00, "0.00"), (0.04, "0.04"), (0.08, "0.08"), (0.12, "0.12")) { seg(u, 93, LY(d), 105, LY(d), color: ink, thick: 1.1pt); lbl(u, 85, LY(d), s, size: 10pt, rot: -90deg) }
  lbl(u, 35, 320, [密度], size: 11pt, rot: -90deg)
  lbl(u, 355, 625, [$tau$], size: 12pt)

  // ============ 右面板：τ ∈ [0,10] → x [790,1210]；Severity 0..1 → y [500,130] ============
  let RX(v) = 790 + v * 42
  let RY(p) = 500 - p * 370
  let sc = ((0, 0.985), (2, 0.96), (4, 0.90), (6, 0.78), (8, 0.58), (9, 0.46), (10, 0.37))
  spline(u, sc.map(p => (RX(p.at(0)), RY(p.at(1)))), color: ink, thick: 2.2pt)
  seg(u, 790, RY(0.8), 1210, RY(0.8), color: ink, thick: 1.2pt, dash: "dashed")
  seg(u, RX(9), 120, RX(9), 520, color: ink, thick: 1.2pt, dash: "dashed")
  seg(u, 790, RY(1.0), 1210, RY(1.0), color: ink, thick: 1.0pt, dash: (1pt, 2.5pt))
  seg(u, 790, RY(0.0), 1210, RY(0.0), color: ink, thick: 1.0pt, dash: (1pt, 2.5pt))
  lbl(u, RX(9) - 76, 120, [1 −（p 值）], size: 10pt)
  lbl(u, RX(9), 514, [$alpha$], size: 10pt)
  rect(u, 790, 120, 1210, 500, fill: none, color: ink, thick: 1.2pt)
  for (v, s) in ((0, "0"), (2, "2"), (4, "4"), (6, "6"), (8, "8"), (10, "10")) { seg(u, RX(v), 500, RX(v), 512, color: ink, thick: 1.1pt); lbl(u, RX(v), 536, s, size: 10pt) }
  for (p, s) in ((0.0, "0.0"), (0.2, "0.2"), (0.4, "0.4"), (0.6, "0.6"), (0.8, "0.8"), (1.0, "1.0")) { seg(u, 778, RY(p), 790, RY(p), color: ink, thick: 1.1pt); lbl(u, 770, RY(p), s, size: 10pt, rot: -90deg) }
  lbl(u, 720, 320, [严重性], size: 11pt, rot: -90deg)
  lbl(u, 1000, 570, [$tau$], size: 12pt)
})
