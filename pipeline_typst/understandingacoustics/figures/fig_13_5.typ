// 图 13.5：声脉冲衰减曲线（60 dB 衰减量、拟合直线与噪声起伏）
#set page(width: 14cm, height: 7.93cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 13pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 794
#let H = 450
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)
#let blue = rgb("#203090")
#let red = rgb("#c02020")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 网格细点线
  for k in range(0, 7) {
    let x = 228 + k * 94
    draw.line(P(x, 8), P(x, 420), stroke: (paint: luma(110), thickness: 0.5pt, dash: (1.4pt, 3pt)))
  }
  for k in range(0, 10) {
    let y = 10 + k * 45
    draw.line(P(225, y), P(790, y), stroke: (paint: luma(110), thickness: 0.5pt, dash: (1.4pt, 3pt)))
  }
  // 60 dB 上下水平线
  draw.line(P(185, 6), P(790, 6), stroke: 1pt + blue)
  draw.line(P(4, 301), P(740, 301), stroke: 1pt + blue)
  // 60 dB 双向箭头
  draw.line(P(92, 10), P(92, 297), stroke: 2pt + red)
  draw.line(P(92, 10), P(81, 32), stroke: 2pt + red)
  draw.line(P(92, 10), P(103, 32), stroke: 2pt + red)
  draw.line(P(92, 297), P(81, 275), stroke: 2pt + red)
  draw.line(P(92, 297), P(103, 275), stroke: 2pt + red)
  draw.content(P(48, 160), anchor: "center", text(size: 16pt, fill: ink)[60 dB])

  // 蓝色噪声衰减曲线
  let noise(x, i) = 5.5 * calc.sin(i * 1.7) * calc.sin(i * 0.9 + 1.3) + 3 * calc.sin(i * 2.9)
  let pts = ()
  // 基线（噪声级）
  for i in range(0, 84) {
    let x = 225 + i
    pts.push(P(x, 394 + 4 * calc.sin(i * 1.1) + 2 * calc.sin(i * 2.3)))
  }
  // 跃升沿
  for i in range(0, 31) {
    let t = i / 30
    pts.push(P(308, 394 - t * 360))
  }
  // 峰值后衰减段
  for i in range(0, 460) {
    let x = 308 + i
    let y = 34 + (x - 308) * 0.735 + noise(x, i)
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: 1.2pt + blue)
  // 红色拟合直线
  draw.line(P(314, 30), P(660, 356), stroke: 1.8pt + red)

  // 底轴与横轴刻度标签
  draw.line(P(225, 420), P(790, 420), stroke: 1.2pt + ink)
  let xl = (("100", 228), ("200", 322), ("300", 416), ("400", 510), ("500", 604), ("600", 698), ("700", 792))
  for (s, x) in xl {
    draw.line(P(x, 420), P(x, 428), stroke: 1pt + ink)
    draw.content(P(x, 442), anchor: "center", text(size: 10pt, fill: ink)[#s])
  }
})
