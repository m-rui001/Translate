// 图 2.10：正弦信号的时域波形与各阶采样的符号标注（X₁、X₋₁、X₂、X₋₂、Xₘ）
#set page(width: 14cm, height: 8.4cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 700
#let H = 420
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 基线（零线）
  draw.line(P(30, 215), P(695, 215), stroke: 1.2pt + luma(140))
  // 正弦波形
  let wave = range(0, 541).map(i => {
    let x = 120 + i
    P(x, 215 - 145 * calc.sin(2 * calc.pi * (x - 120) / 340))
  })
  draw.line(..wave, stroke: 2pt + ink)
  // 振幅标注 A
  draw.line(P(95, 70), P(95, 215), stroke: 1.4pt + ink)
  draw.line(P(95, 70), P(89, 84), stroke: 1.4pt + ink)
  draw.line(P(95, 70), P(101, 84), stroke: 1.4pt + ink)
  draw.line(P(95, 215), P(89, 201), stroke: 1.4pt + ink)
  draw.line(P(95, 215), P(101, 201), stroke: 1.4pt + ink)
  draw.content(P(72, 142), anchor: "center", text(size: 17pt, style: "italic", fill: ink)[A])
  // 周期标注 T（水平双箭头）
  draw.line(P(120, 385), P(460, 385), stroke: 1.4pt + ink)
  draw.line(P(120, 385), P(134, 379), stroke: 1.4pt + ink)
  draw.line(P(120, 385), P(134, 391), stroke: 1.4pt + ink)
  draw.line(P(460, 385), P(446, 379), stroke: 1.4pt + ink)
  draw.line(P(460, 385), P(446, 391), stroke: 1.4pt + ink)
  draw.content(P(290, 368), anchor: "center", text(size: 17pt, style: "italic", fill: ink)[T])
  // 采样标注
  draw.content(P(150, 258), anchor: "center", text(size: 17pt, fill: ink)[$X_1$])
  draw.content(P(165, 180), anchor: "center", text(size: 17pt, fill: ink)[$X_(-1)$])
  draw.content(P(290, 258), anchor: "center", text(size: 17pt, fill: ink)[$X_2$])
  draw.content(P(330, 98), anchor: "center", text(size: 17pt, fill: ink)[$X_(-2)$])
  draw.content(P(470, 258), anchor: "center", text(size: 17pt, fill: ink)[$X_m$])
  draw.content(P(505, 345), anchor: "center", text(size: 17pt, fill: ink)[$X_(-m)$])
})
