// 图 5.1：原假设 α 分布、备择分布 β 与检验功效（power）的示意图
#set page(width: 14cm, height: 14cm * 653 / 1234, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1234
#let H = 653
#let u = 14cm / W

// 坐标换算：x ∈ [-5, 5] → [212, 1152]；密度 d ∈ [0, 0.42] → y
#let X(v) = 212 + (v + 5) * 94
#let Y(d) = 392 - d * 800
#let gauss(x, mu, sd, h) = h * calc.exp(-((x - mu) * (x - mu)) / (2 * sd * sd))

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)

  // 坐标网格
  for x in (X(-4), X(-2), X(0), X(2), X(4)) { seg(u, x, 55, x, 392, color: rgb("#EBEBEB"), thick: 0.6pt) }
  for d in (0.1, 0.2, 0.3, 0.4) { seg(u, 190, Y(d), 1212, Y(d), color: rgb("#EBEBEB"), thick: 0.6pt) }

  // 临界值处虚线（τ = 1.6）
  let tau = 1.6
  // 灰色阴影：α 的右尾
  for x in range(int(X(tau)), int(X(3.4))) {
    let yy = Y(gauss((x - 212) / 94 - 5, 0, 1, 0.4))
    if yy < 394 { seg(u, x, yy, x, 394, color: luma(190), thick: 0.8pt) }
  }
  // 绿色 β 分布及其右侧填充
  let pb = ()
  for x in range(int(X(-1)), int(X(4.4))) {
    let v = (x - 212) / 94 - 5
    pb.push((x, Y(gauss(v, 1.55, 0.62, 0.29))))
  }
  poly(u, pb, color: rgb("#3BA63B"), thick: 1.3pt)
  for x in range(int(X(tau)), int(X(4.2))) {
    let v = (x - 212) / 94 - 5
    let yy = Y(gauss(v, 1.55, 0.62, 0.29))
    if yy < 394 { seg(u, x, yy, x, 394, color: rgb("#7FCF7F"), thick: 1.0pt) }
  }
  // 蓝色 power 分布及其填充（斜线）
  let pp = ()
  for x in range(int(X(-0.5)), int(X(4.8))) {
    let v = (x - 212) / 94 - 5
    pp.push((x, Y(gauss(v, 2.6, 0.85, 0.40))))
  }
  poly(u, pp, color: rgb("#2E4FC4"), thick: 1.3pt)
  for x in range(int(X(tau)), int(X(4.7))) {
    let v = (x - 212) / 94 - 5
    let yy = Y(gauss(v, 2.6, 0.85, 0.40))
    if yy < 394 { seg(u, x, yy, x, 394, color: rgb("#3B55D0"), thick: 0.9pt) }
  }
  // 黑色 α 密度
  let pa = ()
  for x in range(int(X(-4.2)), int(X(4.0))) {
    let v = (x - 212) / 94 - 5
    pa.push((x, Y(gauss(v, 0, 1, 0.4))))
  }
  poly(u, pa, color: ink, thick: 1.4pt)
  // 临界值虚线
  seg(u, X(tau), 60, X(tau), 392, color: ink, thick: 1.2pt, dash: "dashed")
  lbl(u, X(tau) - 14, 82, [$tau_(1 - alpha)$], size: 9pt, rot: -90deg)

  rect(u, 190, 55, 1212, 392, fill: none, color: ink, thick: 1.2pt)

  // 坐标轴刻度
  for (v, s) in ((-4, "−4"), (-2, "−2"), (0, "0"), (2, "2"), (4, "4")) {
    seg(u, X(v), 392, X(v), 404, color: ink, thick: 1.1pt)
    lbl(u, X(v), 426, s, size: 10.5pt)
  }
  for (d, s) in ((0.0, "0.0"), (0.1, "0.1"), (0.2, "0.2"), (0.3, "0.3"), (0.4, "0.4")) {
    seg(u, 178, Y(d), 190, Y(d), color: ink, thick: 1.1pt)
    lbl(u, 170, Y(d) + 1, s, size: 10.5pt, anchor: "east")
  }
  lbl(u, 70, 222, [密度], size: 11.5pt, rot: -90deg)
  lbl(u, 712, 475, [$tau$], size: 12pt)

  // 图例
  rect(u, 215, 68, 398, 215, fill: white, color: ink, thick: 1.2pt)
  // α
  rect(u, 235, 82, 262, 96, fill: white, color: ink, thick: 1.0pt)
  seg(u, 235, 89, 262, 89, color: ink, thick: 1.2pt)
  lbl(u, 275, 90, [$alpha$], size: 11pt, anchor: "west")
  // power
  rect(u, 235, 115, 262, 129, fill: rgb("#2E4FC4"), color: ink, thick: 1.0pt)
  seg(u, 235, 122, 262, 122, color: white, thick: 1.0pt)
  lbl(u, 275, 123, [功效], size: 11pt, anchor: "west")
  // β
  rect(u, 235, 148, 262, 162, fill: rgb("#3BA63B"), color: ink, thick: 1.0pt)
  seg(u, 235, 155, 262, 155, color: white, thick: 1.0pt)
  lbl(u, 275, 156, [$beta$], size: 11pt, anchor: "west")
})
