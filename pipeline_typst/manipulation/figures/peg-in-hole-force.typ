// =====================================================================
// peg-in-hole-force —— 轴孔配合受力示意（侧向力 F 施加于柱塞底端）
// 原图：pipeline_typst/manipulation/figures/peg-in-hole-force.png（271×409 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 10
#let u = W / 271
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: 409 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 20pt, lang: "en")

#let dash-line(a, b) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: black, thickness: 1.4pt, dash: "dashed"))

#context canvas({
  draw.rect(P(0, 0), P(271, 409), fill: white, stroke: none)

  // 上部方块
  draw.rect(P(28, 8), P(254, 136), stroke: 2.4pt, fill: white)

  // 中段柱体（实线可见轮廓 + 虚线隐藏轮廓）
  draw.line(P(82, 136), P(82, 230), stroke: 2pt)
  draw.line(P(240, 136), P(240, 230), stroke: 2pt)
  dash-line((58, 136), (58, 228))
  dash-line((223, 136), (223, 230))
  draw.line(P(82, 230), P(60, 230), stroke: 2pt)

  // 法兰盘（上宽下窄的梯形）
  draw.line(P(60, 230), P(248, 230), stroke: 2pt)
  draw.line(P(60, 230), P(60, 267), P(72, 280), P(236, 280), P(248, 267), P(248, 230), stroke: 2pt)
  draw.line(P(72, 267), P(236, 267), stroke: 1.6pt)
  // 法兰虚线部分
  dash-line((58, 230), (58, 270))
  dash-line((223, 230), (223, 280))

  // 下段细柱（实线 + 虚线）
  draw.line(P(118, 280), P(118, 365), stroke: 2pt)
  draw.line(P(182, 280), P(182, 352), stroke: 2pt)
  draw.line(P(132, 280), P(132, 368), stroke: 2pt)
  draw.line(P(168, 280), P(168, 360), stroke: 2pt)
  dash-line((118, 280), (118, 360))
  dash-line((168, 280), (168, 352))
  // 底部圆角与圆
  draw.line(P(118, 365), P(130, 372), P(157, 378), P(180, 372), P(182, 360), stroke: 2pt)
  draw.circle(P(157, 370), radius: 10 * u * 1cm, stroke: 2.2pt)

  // 侧向力 F
  draw.line(P(18, 368), P(100, 368), stroke: 2.6pt)
  draw.line(P(112, 368), P(86, 356), stroke: 2.6pt)
  draw.line(P(112, 368), P(86, 380), stroke: 2.6pt)
  draw.content(P(8, 360), text(size: 22pt, weight: "bold")[F], anchor: "center")
})
