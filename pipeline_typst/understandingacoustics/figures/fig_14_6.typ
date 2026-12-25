// 图 14.6：结构弛豫时间随水温的变化曲线（0–80 °C）
#set page(width: 14cm, height: 11.07cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 13pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 717
#let H = 567
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴
  draw.line(P(75, 480), P(700, 480), stroke: 2pt + ink)
  draw.line(P(75, 480), P(75, 12), stroke: 2pt + ink)
  // x 轴刻度与标注
  for t in (0, 20, 40, 60, 80) {
    let x = 75 + t / 80 * 625
    draw.line(P(x, 480), P(x, 468), stroke: 2pt + ink)
    draw.content(P(x, 500), anchor: "center", text(size: 15pt, fill: ink)[#t])
  }
  // y 轴刻度与标注
  for k in range(0, 5) {
    let y = 480 - k / 4 * 460
    draw.line(P(75, y), P(87, y), stroke: 2pt + ink)
    draw.content(P(62, y), anchor: "east", text(size: 15pt, fill: ink)[#k])
  }
  // 曲线：T = 0.65 + 3.35 exp(-t/25)
  let pts = range(0, 161).map(i => {
    let t = i * 0.5
    let T = 0.65 + 3.35 * calc.exp(-t / 25)
    P(75 + t / 80 * 625, 480 - T / 4 * 460)
  })
  draw.line(..pts, stroke: 2.6pt + ink)
  // 轴标题
  draw.content(P(30, 245), anchor: "center", text(size: 15pt, fill: ink, rotate(-90deg, reflow: true)[Structural Relaxation Time [ps]]))
  draw.content(P(390, 548), anchor: "center", text(size: 15pt, fill: ink)[Water Temperature [°C]])
})
