// =====================================================================
// peg-in-hole-moment —— 轴孔配合受力矩示意（M 作用于柱塞底端）
// 原图：pipeline_typst/manipulation/figures/peg-in-hole-moment.png（245×417 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 10
#let u = W / 245
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: 417 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 18pt, lang: "en")

#let dash-line(a, b) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: black, thickness: 1.4pt, dash: "dashed"))

#context canvas({
  draw.rect(P(0, 0), P(245, 417), fill: white, stroke: none)

  // 上部方块
  draw.rect(P(8, 7), P(235, 136), stroke: 2.4pt, fill: white)

  // 中段柱体（实线 + 虚线）
  draw.line(P(48, 136), P(45, 222), stroke: 2pt)
  draw.line(P(213, 136), P(210, 220), stroke: 2pt)
  draw.line(P(38, 136), P(35, 222), stroke: 2pt)
  dash-line((35, 136), (35, 228))
  dash-line((213, 136), (213, 220))

  // 倾斜的法兰盘
  draw.line(P(45, 225), P(212, 215), stroke: 2pt)
  draw.line(P(45, 225), P(42, 262), P(52, 277), P(205, 266), P(218, 252), P(212, 215), stroke: 2pt)
  draw.line(P(52, 268), P(206, 257), stroke: 1.6pt)
  dash-line((40, 230), (40, 270))
  dash-line((214, 215), (214, 260))

  // 倾斜的下段细柱
  draw.line(P(100, 283), P(95, 365), stroke: 2pt)
  draw.line(P(150, 280), P(145, 362), stroke: 2pt)
  draw.line(P(100, 283), P(150, 280), stroke: 2pt)
  draw.line(P(95, 365), P(105, 372), P(122, 375), P(140, 372), P(145, 362), stroke: 2pt)
  draw.circle(P(122, 362), radius: 9 * u * 1cm, stroke: 2.2pt)

  // 力矩 M：沿圆弧的逆时针箭头（绕底端圆）
  let arcpts = range(40).map(i => {
    let a = (300 + 200 * i / 39) * 1deg
    P(122 + 52 * calc.cos(a), 360 + 52 * calc.sin(a))
  })
  draw.line(..arcpts, stroke: 2.6pt)
  // 箭头翼（在圆弧起点附近）
  draw.line(P(98, 322), P(84, 328), stroke: 2.4pt)
  draw.line(P(98, 322), P(90, 338), stroke: 2.4pt)
  draw.content(P(58, 326), text(size: 18pt, weight: "bold")[M], anchor: "center")
})
