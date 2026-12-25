// k 近邻交叉验证预测误差随 k 的变化（base R graphics 风格）。原图 960×960。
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
  let x0 = 162
  let x1 = 878
  let y0 = 154
  let y1 = 760
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1.4pt + black)
  // 数据坐标：k 1..12，误差 0.026..0.070
  let px(k) = x0 + (x1 - x0) * (k - 1) / 11
  let py(e) = y1 - (y1 - y0) * (e - 0.026) / 0.044
  // 红色平滑曲线（GAM/loess 近似）
  let smooth = range(101).map(j => {
    let k = 1 + j / 100 * 11
    // 先降后升的 U 形，最低约 k=3.6
    let e = 0.0325 + 0.0036 * calc.pow((k - 3.6) / 5.5, 2) + 0.0008 * (k - 1) / 11 - 0.002 * calc.exp(-calc.pow((k - 3.6) / 1.6, 2))
    e = e + 0.0007 * calc.sin(k * 3.1)
    P(px(k), py(e))
  })
  draw.line(..smooth, stroke: 1.4pt + rgb("#e01010"))
  // 黑色数据点
  let pts = ((1, 0.0438), (2, 0.0372), (3, 0.0360), (4, 0.0285), (5, 0.0371), (6, 0.0589),
    (7, 0.0440), (8, 0.0506), (9, 0.0586), (10, 0.0584), (11, 0.0671), (12, 0.0666))
  for (k, e) in pts {
    draw.circle(P(px(k), py(e)), radius: 8 * u, fill: black, stroke: none)
  }
  for k in (2, 4, 6, 8, 10, 12) {
    draw.line(P(px(k), y1), P(px(k), y1 + 16), stroke: 1.4pt + black)
    draw.content(P(px(k), y1 + 48), text(size: 6.4pt)[#k], anchor: "center")
  }
  for e in (0.03, 0.04, 0.05, 0.06) {
    draw.line(P(x0 - 16, py(e)), P(x0, py(e)), stroke: 1.4pt + black)
    draw.content(P(x0 - 44, py(e)), text(size: 6.4pt, rot(90deg, reflow: true)[#e]), anchor: "center")
  }
  draw.content(P(50, 456), text(size: 6.7pt, rot(-90deg, reflow: true)[预测误差]), anchor: "center")
  draw.content(P(520, 900), text(size: 6.7pt)[k], anchor: "center")
})
