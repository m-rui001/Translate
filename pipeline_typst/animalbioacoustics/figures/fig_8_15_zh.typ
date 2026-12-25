// 图 8.15 二维声学特征（MYCI vs MYCA）散点图与两类判别边界
#set page(width: 12cm, height: 8.00cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 953
#let H = 635
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let gl = luma(225)
#let orange = rgb("#d89a2a")
#let blue = rgb("#3a5fa8")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 80
  let x1 = 900
  let y0 = 30
  let y1 = 540
  // 坐标：x 0..0.16 (MYCI)，y 0..0.16 (MYCA)
  let fx(v) = x0 + v / 0.16 * (x1 - x0)
  let fy(v) = y1 - v / 0.16 * (y1 - y0)
  // 网格与刻度
  for i in range(0, 9) {
    let x = x0 + i / 8 * (x1 - x0)
    draw.line(P(x, y0), P(x, y1), stroke: 0.35pt + gl)
    draw.content(P(x, y1 + 18), anchor: "center", text(size: 11pt, fill: ink)[#(i * 0.02)])
  }
  for i in range(0, 9) {
    let y = y1 - i / 8 * (y1 - y0)
    draw.line(P(x0, y), P(x1, y), stroke: 0.35pt + gl)
    draw.content(P(x0 - 10, y), anchor: "east", text(size: 11pt, fill: ink)[#(i * 0.02)])
  }
  draw.content(P((x0 + x1) / 2, y1 + 48), anchor: "center", text(size: 13pt, fill: ink)[MYCI])
  draw.content(P(30, (y0 + y1) / 2), anchor: "center", text(size: 13pt, fill: ink, rotate(-90deg, reflow: true)[MYCA]))

  // 蓝色点群（左上）+ 橙色点群（右上/下）
  // 用确定性伪随机散点
  for i in range(0, 130) {
    let a = calc.abs(calc.sin(i * 12.9898) * 437)
    let b = calc.abs(calc.sin(i * 78.233) * 437)
    let xv = 0.025 + a * 0.11
    let yv = 0.036 + 0.035 * calc.sin(xv * 22) + (b - 0.5) * 0.012
    draw.circle(P(fx(calc.max(0, calc.min(0.16, xv))), fy(calc.max(0, calc.min(0.16, yv)))), radius: 3.6 * u, fill: blue, stroke: none)
  }
  for i in range(0, 110) {
    let a = calc.abs(calc.sin(i * 12.9898 + 2) * 437)
    let b = calc.abs(calc.sin(i * 78.233 + 1) * 437)
    let xv = 0.015 + a * 0.12
    let yv = 0.105 + 0.035 * calc.sin(xv * 20 + 1) + (b - 0.5) * 0.014
    draw.circle(P(fx(calc.max(0, calc.min(0.16, xv))), fy(calc.max(0, calc.min(0.16, yv)))), radius: 3.6 * u, fill: orange, stroke: none)
  }
  // 两条虚线判别线（近似）
  draw.line(P(fx(0.0), fy(0.090)), P(fx(0.145), fy(0.050)), stroke: (paint: luma(150), thickness: 1.4pt, dash: (8pt, 6pt)))
  draw.line(P(fx(0.0), fy(0.052)), P(fx(0.145), fy(0.092)), stroke: (paint: luma(110), thickness: 1.4pt, dash: (8pt, 6pt)))
  // 图例
  draw.rect(P(84, 64), P(300, 150), fill: white, stroke: 0.8pt + ink)
  draw.circle(P(108, 92), radius: 6 * u, fill: blue, stroke: none)
  draw.content(P(124, 92), anchor: "west", text(size: 11pt, fill: ink)[组 1])
  draw.circle(P(108, 124), radius: 6 * u, fill: orange, stroke: none)
  draw.content(P(124, 124), anchor: "west", text(size: 11pt, fill: ink)[组 2])
})
