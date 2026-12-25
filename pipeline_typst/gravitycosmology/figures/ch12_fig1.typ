// 图 12.1：1+1 维 Schrödinger 隧穿计算示意图（裁剪顶部公式残片）
#set page(width: 14cm, height: (14 * 348 / 926) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 926
#let H = 348
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 裁剪顶部残留的公式碎片与本图 (4)：页面坐标 y 原点下移 100px
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 上方与下方两条水平边界
  draw.line(P(40, 40), P(880, 40), stroke: 1.1pt + ink)
  draw.line(P(40, 205), P(880, 205), stroke: 1.1pt + ink)
  // 左端势能曲线与竖直边界
  draw.line(P(60, 120), P(60, 40), stroke: 1.1pt + ink)
  draw.line(P(60, 90), P(60, 160), stroke: 1.1pt + ink)
  draw.catmull(P(60, 40), P(70, 70), P(78, 110), P(60, 200), stroke: 1.1pt + ink)
  // 右端势能曲线
  draw.catmull(P(820, 40), P(820, 90), P(820, 140), P(820, 200), stroke: 1.1pt + ink)
  draw.line(P(780, 40), P(780, 150), stroke: 1.1pt + ink)
  // 水平线上下的标注与箭头
  draw.line(P(200, 60), P(700, 60), stroke: 1.1pt + ink)
  draw.content(P(430, 100), text(size: 12pt)[$V(phi) = 0$])
  draw.content(P(250, 30), text(size: 12pt)[$V > 0$])
  draw.content(P(250, 225), text(size: 12pt)[$V < 0$])
  draw.content(P(130, 185), text(size: 12pt)[$phi_"exit"$])
  draw.content(P(790, 185), text(size: 12pt)[$phi_"exit"$])
  draw.content(P(450, 180), text(size: 12pt)[Schrödinger tunneling])
})
