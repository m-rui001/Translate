// =====================================================================
// 图 4.2 —— 波–粒共振的相互作用示意（CeTZ 重绘）
// 原图：pipeline_typst/radiationbelts/figures/fig4_2.png（787×457 px）
// 纵轴 f(v) 位于 v=0 处；高斯速度分布；波相速 v_ph 处右侧相邻的
// 粉色窄带为较慢粒子（v < v_ph），蓝色窄带为较快粒子（v > v_ph）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 787
#let H = 457
#let u = 12 / W
#set page(width: 12cm, height: H * u * 1cm, margin: 0pt)

#let cred = rgb("#e0356a")
#let cblu = rgb("#3b3fb5")

#canvas({
  bg(W, H, u)

  // 坐标轴：横轴 v 在 y=338；纵轴 f(v) 在 x=360，交点标 0
  arrow((35, 338), (755, 338), u, color: ink, w: lw(1.6, u), scale: 0.9)
  arrow((360, 338), (360, 25), u, color: ink, w: lw(1.6, u), scale: 0.9)
  draw.content(P(360, 20, u), anchor: "center", text(font: sfont, size: 17pt, style: "italic")[$f(v)$])
  draw.content(P(360, 366, u), anchor: "center", text(font: sfont, size: 17pt)[0])
  draw.content(P(752, 360, u), anchor: "center", text(font: sfont, size: 17pt)[v])

  // 高斯型分布（中心在 v=0）
  let g = ()
  for k in range(-100, 101) {
    let x = 360 + k * 2.1
    let y = 330 - 235 * calc.exp(-(k / 58) * (k / 58))
    g.push((x, y))
  }
  curve(g, u, color: ink, w: lw(1.7, u))

  // v_ph 竖线（落在右侧下降沿上）
  let xph = 520
  draw.line(P(xph, 338, u), P(xph, 92, u), stroke: (paint: ink, thickness: lw(1.7, u)))
  // 下方箭头与 v_ph 标签
  arrow((xph, 402), (xph, 348), u, color: ink, w: lw(1.7, u), scale: 0.9)
  draw.content(P(xph, 428, u), anchor: "center", text(font: sfont, size: 18pt)[$v_("ph")$])

  // 粉色窄带（较慢粒子）与蓝色窄带（较快粒子）
  draw.rect(P(xph - 34, 225, u), P(xph, 336, u), fill: cred, stroke: none)
  draw.rect(P(xph, 225, u), P(xph + 30, 336, u), fill: cblu, stroke: none)

  // 向下小箭头（粉、蓝各一）
  arrow((xph - 17, 120), (xph - 17, 205), u, color: cred, w: lw(1.8, u), scale: 0.8)
  arrow((xph + 15, 140), (xph + 15, 218), u, color: cblu, w: lw(1.8, u), scale: 0.8)

  // 中文标签（红=较慢粒子，蓝=较快粒子）
  draw.content(P(575, 118, u), anchor: "center", text(font: cfont, size: 12pt, fill: cred)[较慢粒子])
  draw.content(P(668, 158, u), anchor: "center", text(font: cfont, size: 12pt, fill: cblu)[较快粒子])
  draw.content(P(505, 185, u), anchor: "center", text(font: pfont, size: 9pt)[1])
})
