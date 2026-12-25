// 图 1.15：电压对数 ln[V] 随时间 t 的线性衰减拟合（Ln[V] = −0.04509 t + 1.28623，R² = 0.99973）
#set page(width: 12cm, height: 11.11cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 15pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1080
#let H = 1000
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let blue = rgb("#2f5f8f")

// 坐标映射：t: 0 @ 222，0.02 对应 196 px；lnV: 0 @ 305，0.5 对应 116 px
#let fx(t) = 222 + t / 0.02 * 196
#let fy(v) = 305 - v * 232

// 数据菱形
#let diamond(x, y) = {
  let s = 10 * u
  let (px, py) = P(x, y)
  draw.line((px, py - s), (px + s, py), (px, py + s), (px - s, py), close: true, fill: blue, stroke: 1.4pt + luma(40))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴
  draw.line(P(222, 20), P(222, 900), stroke: 2pt + luma(90))
  draw.line(P(222, 305), P(1005, 305), stroke: 2pt + luma(90))
  // y 轴刻度
  for k in range(-5, 3) {
    let v = k * 0.5
    let y = fy(v)
    draw.line(P(208, y), P(236, y), stroke: 2pt + luma(90))
    let lab = if k < 0 { "−" + str(calc.abs(v)) } else { if k == 0 { "0.0" } else { str(v) } }
    draw.content(P(178, y), anchor: "east", text(size: 26pt, fill: ink)[#lab])
  }
  // x 轴刻度
  for k in range(0, 5) {
    let t = k * 0.02
    let x = fx(t)
    draw.line(P(x, 290), P(x, 318), stroke: 2pt + luma(90))
    let lab = if k == 0 { "0" } else { "0.0" + str(k) }
    draw.content(P(x, 355), anchor: "center", text(size: 26pt, fill: ink)[#lab])
  }
  // 拟合直线
  draw.line(P(fx(0.0126), fy(1.28623 - 0.04509 * 0.0126)), P(fx(0.0745), fy(1.28623 - 0.04509 * 0.0745)), stroke: 3pt + ink)
  // 数据点
  for t in (0.0133, 0.0240, 0.0350, 0.0445, 0.0575, 0.0685, 0.0740) {
    diamond(fx(t), fy(1.28623 - 0.04509 * t))
  }
  // 轴标题
  draw.content(P(62, 440), anchor: "center", text(size: 28pt, fill: ink, rotate(-90deg, reflow: true)[Ln [V]]))
  draw.content(P(530, 240), anchor: "center", text(size: 28pt, fill: ink)[时间 [秒]])
  // 拟合公式
  draw.content(P(520, 800), anchor: "center", text(size: 27pt, fill: ink)[Ln [V] = -0.04509 t + 1.28623])
  draw.content(P(500, 862), anchor: "center", text(size: 27pt, fill: ink)[R² = 0.99973])
})
