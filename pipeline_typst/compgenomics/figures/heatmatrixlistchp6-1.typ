// 元区域周围两组信号的平均得分曲线（base R graphics 风格）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let frac(x) = x - calc.floor(x)
#let rnd(i, k) = frac(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  let x0 = 160
  let x1 = 650
  let y0 = 160
  let y1 = 760
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1.4pt + black)
  // 数据坐标：x 0..1000，y 2..21
  let px(v) = x0 + (x1 - x0) * v / 1000
  let py(v) = y1 - (y1 - y0) * (v - 2) / 19
  // 红色曲线
  let redpts = range(101).map(k => {
    let x = k * 10
    let y = if x < 260 { 9.6 + 1.4 * calc.sin(x / 260 * 3.14) }
      else if x < 620 { 7.6 + 12.4 * calc.exp(-calc.pow((x - 660) / 110, 2)) }
      else if x < 800 { 19.0 - 0.9 * calc.max(0, (x - 700) / 100) }
      else { 18.1 - 0.0075 * (x - 800) }
    P(px(x), py(y + 0.25 * (rnd(k, 1) - 0.5)))
  })
  draw.line(..redpts, stroke: 1.6pt + rgb("#e01010"))
  // 青色曲线
  let cyan = range(101).map(k => {
    let x = k * 10
    let y = if x < 420 { 3.2 + 8.4 * calc.exp(-calc.pow((x - 480) / 190, 2)) }
      else { 3.3 + 8.3 * calc.exp(-calc.pow((x - 475) / 175, 2)) }
    P(px(x), py(y + 0.2 * (rnd(k, 2) - 0.5)))
  })
  draw.line(..cyan, stroke: 1.6pt + rgb("#10d0d0"))
  // 刻度
  for v in (0, 200, 400, 600, 800, 1000) {
    draw.line(P(px(v), y1), P(px(v), y1 + 14), stroke: 1.2pt + black)
    draw.content(P(px(v), y1 + 44), text(size: 6.4pt)[#v], anchor: "center")
  }
  for v in (5, 10, 15, 20) {
    draw.line(P(x0 - 14, py(v)), P(x0, py(v)), stroke: 1.2pt + black)
    draw.content(P(x0 - 44, py(v)), text(size: 6.4pt, rot(90deg, reflow: true)[#v]), anchor: "center")
  }
  draw.content(P(50, 460), text(size: 6.7pt, rot(-90deg, reflow: true)[平均得分]), anchor: "center")
  draw.content(P(405, 900), text(size: 6.7pt)[碱基], anchor: "center")
})
