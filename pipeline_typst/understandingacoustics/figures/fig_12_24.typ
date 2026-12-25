// 图 12.24 气泡散射截面 σ/(4πa²) 随频率变化：低频瑞利散射 f⁴ 上升、共振峰与高频平台
#set page(width: 12.6cm, height: 7.20cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 874
#let H = 517
#let u = 12.6 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 坐标映射：x 频率 1e3..1e6（左 155，右 815）；y 1e-6..1e4（底 480，顶 20）
#let gx(f) = 155 + (815 - 155) * calc.log(f / 1000, base: 10) / 3
#let gy(v) = 480 - (480 - 20) * calc.log(v / 1e-6, base: 10) / 10

// 散射截面模型：x=f/f0，y = x⁴/((1-x²)² + ε²x⁴)，f0=20 kHz
#let model(f) = {
  let x = f / 20000
  let x4 = x * x * x * x
  x4 / (calc.pow(1 - x * x, 2) + 0.0005 * x4)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 纵轴与 y=1 水平轴
  draw.line(P(155, 20), P(155, 480), stroke: 1.3pt + ink)
  draw.line(P(155, gy(1)), P(815, gy(1)), stroke: 1.3pt + ink)
  // y 刻度 1e-6..1e4
  for k in range(-6, 5) {
    let v = calc.pow(10, k)
    draw.line(P(147, gy(v)), P(155, gy(v)), stroke: 1pt + ink)
    draw.content(P(140, gy(v)), anchor: "east", text(size: 9pt)[#("1.E" + if k < 0 { "−" + str(-k) } else { "+" + if k < 10 { "0" + str(k) } else { str(k) } })])
  }
  // x 刻度 1,000 / 10,000 / 100,000 / 1,000,000
  for (f, lab) in ((1000, "1,000"), (10000, "10,000"), (100000, "100,000"), (1000000, "1,000,000")) {
    draw.line(P(gx(f), gy(1)), P(gx(f), gy(1) + 10), stroke: 1pt + ink)
    draw.content(P(gx(f), gy(1) + 22), anchor: "center", text(size: 9pt)[#lab])
  }
  draw.content(P(500, gy(1) + 78), anchor: "center", text(size: 12pt)[Frequency [Hz]])
  draw.content(P(52, 240), anchor: "center", rotate(-90deg, reflow: true, text(size: 12pt)[$sigma \/ (4 pi a^2)$]))
  // 曲线
  let pts = range(360).map(i => {
    let f = 1000 * calc.pow(10, 3 * i / 359)
    let v = calc.min(1e4, calc.max(1e-6, model(f)))
    P(gx(f), gy(v))
  })
  draw.line(..pts, stroke: 1.6pt + ink)
})
