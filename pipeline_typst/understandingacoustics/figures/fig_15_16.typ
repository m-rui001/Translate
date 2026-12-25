// 图 15.16：差频声压级随壁面位置的变化（0–5.5 m，含测量圆点与三频率表）
#set page(width: 14cm, height: 8.75cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 797
#let H = 498
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// x：0 @ 50 → 5.5 @ 760；y：60 @ 416 → 95 @ 10（5 dB 对应每 58 px）
#let fx(x) = 50 + x / 5.5 * 710
#let fy(v) = 416 - (v - 60) / 35 * 406

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 图框
  draw.rect(P(50, 10), P(760, 416), stroke: 1.8pt + ink)
  // x 轴刻度
  for k in range(0, 6) {
    let x = fx(k)
    draw.line(P(x, 416), P(x, 424), stroke: 1.4pt + ink)
    draw.content(P(x, 444), anchor: "center", text(size: 13pt, fill: ink)[#k])
  }
  draw.content(P(405, 480), anchor: "center", text(size: 14pt, weight: "bold", fill: ink)[壁面位置 − m])
  // y 轴刻度
  for v in (60, 70, 80, 90) {
    let y = fy(v)
    draw.line(P(42, y), P(50, y), stroke: 1.4pt + ink)
    draw.content(P(34, y), anchor: "east", text(size: 13pt, fill: ink)[#v])
  }
  for v in (65, 75, 85, 95) {
    let y = fy(v)
    draw.line(P(44, y), P(50, y), stroke: 1pt + ink)
  }
  draw.content(P(26, 213), anchor: "center", text(size: 12pt, weight: "bold", fill: ink, rotate(-90deg, reflow: true)[声压级（dB，基准 20 μPa）]))

  // 曲线：基线 67.5 + 三个余弦平方峰
  let yval(x) = {
    let base = 67.5
    let h1 = 17.5 * calc.pow(calc.cos(calc.pi / 2 * calc.clamp((x - 0.95) / 1.25, -1, 1)), 2)
    let h2 = 14.5 * calc.pow(calc.cos(calc.pi / 2 * calc.clamp((x - 3.0) / 1.2, -1, 1)), 2)
    let h3 = 12.0 * calc.pow(calc.cos(calc.pi / 2 * calc.clamp((x - 4.9) / 1.1, -1, 1)), 2)
    base + h1 + h2 + h3
  }
  let pts = range(0, 551).map(i => {
    let x = i / 100
    P(fx(x), fy(yval(x)))
  })
  draw.line(..pts, stroke: 2.2pt + ink)

  // 测量圆点
  let pts-data = ((0.05, 70), (0.18, 73), (0.32, 75), (0.50, 78.5), (0.72, 83), (0.95, 84.5),
    (1.12, 83.5), (1.32, 83), (1.55, 81), (1.80, 76), (2.10, 70), (2.32, 72.5), (2.52, 76),
    (2.72, 79), (3.02, 81), (3.28, 80), (3.55, 79.5), (3.72, 75.5), (3.98, 67), (4.42, 76),
    (4.65, 77), (4.88, 78.5), (5.12, 78), (5.38, 75.5), (5.58, 74.5))
  for (x, v) in pts-data {
    draw.circle(P(fx(x), fy(v)), radius: 7.5 * u, fill: white, stroke: 1.6pt + ink)
  }

  // 右上标题
  draw.content(P(690, 44), anchor: "east", text(size: 15pt, weight: "bold", fill: ink)[(b) 差频])
  // 左下频率表
  draw.content(P(100, 348), anchor: "west", text(size: 12pt, weight: "bold", fill: ink)[$f_1$ = 2900 Hz  (1,0)])
  draw.content(P(100, 372), anchor: "west", text(size: 12pt, weight: "bold", fill: ink)[$f_2$ = 165 Hz   (0,0)])
  draw.content(P(100, 396), anchor: "west", text(size: 12pt, weight: "bold", fill: ink)[$f_3$ = 2735 Hz  (1,0)])
})
