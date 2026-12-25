// 图 13.31：旋转活塞驱动的圆柱声腔截面（角速度 ω、管径 W 与传播轴 z）
#set page(width: 14cm, height: 2.78cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 18pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 953
#let H = 189
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左端半圆（圆柱截面）
  let arc = range(0, 37).map(i => {
    let a = 90deg + i * 5deg
    P(105 + 88 * calc.cos(a), 95 - 88 * calc.sin(a))
  })
  draw.line(..arc, stroke: 2.4pt + ink)
  // 管壁上下线
  draw.line(P(105, 7), P(905, 7), stroke: 2.4pt + ink)
  draw.line(P(105, 183), P(905, 183), stroke: 2.4pt + ink)
  // 活塞斜线
  draw.line(P(146, 8), P(133, 182), stroke: 2.2pt + ink)
  // 转轴中心
  draw.circle(P(105, 95), radius: 16 * u, stroke: 2pt + ink)
  draw.circle(P(105, 95), radius: 5 * u, fill: ink, stroke: none)
  // 转动角速度圆弧箭头
  let arot = range(0, 21).map(i => {
    let a = -120deg + i / 20 * 120deg
    P(105 + 60 * calc.cos(a), 95 - 60 * calc.sin(a))
  })
  draw.line(..arot, stroke: 1.8pt + ink)
  draw.line(arot.first(), P(70, 48), stroke: 1.8pt + ink)
  draw.line(arot.last(), P(60, 148), stroke: 1.8pt + ink)
  draw.content(P(42, 88), anchor: "center", text(size: 20pt, fill: ink)[$omega$])
  // 管径 W 的尺寸箭头
  draw.line(P(390, 14), P(390, 76), stroke: 1.8pt + ink)
  draw.line(P(390, 14), P(383, 28), stroke: 1.8pt + ink)
  draw.line(P(390, 14), P(397, 28), stroke: 1.8pt + ink)
  draw.line(P(390, 180), P(390, 112), stroke: 1.8pt + ink)
  draw.line(P(390, 180), P(383, 166), stroke: 1.8pt + ink)
  draw.line(P(390, 180), P(397, 166), stroke: 1.8pt + ink)
  draw.content(P(390, 92), anchor: "center", text(size: 24pt, style: "italic", fill: ink)[W])
  // 传播方向 z
  draw.line(P(705, 90), P(918, 90), stroke: 2.2pt + ink)
  draw.line(P(918, 90), P(898, 82), stroke: 2.2pt + ink)
  draw.line(P(918, 90), P(898, 98), stroke: 2.2pt + ink)
  draw.content(P(936, 90), anchor: "center", text(size: 22pt, style: "italic", fill: ink)[z])
})
