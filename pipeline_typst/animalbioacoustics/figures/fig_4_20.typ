// 图 4.20 四种窗函数（左列）及其傅里叶变换幅度谱（右列）
#set page(width: 14.444cm, height: 10.051cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.6pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1134
#let H = 778
#let u = 14 / W
#let P(x, y) = ((x + 18) * u, -(y + 18) * u)
#let ink = luma(20)
#let gl = luma(205)

// 通用左图：台风窗函数 h(t), t -0.15..1.15 映射到 x0..x1
#let winframe(x0, y0, x1, y1, label) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.8pt + ink)
  // 网格
  for v in (0, 0.5, 1) {
    let y = y1 - v * (y1 - y0)
    draw.line(P(x0, y), P(x1, y), stroke: 0.35pt + gl)
    draw.content(P(x0 - 8, y), anchor: "east", text(size: 7pt, fill: ink)[#v])
  }
  for v in (0, 0.2, 0.4, 0.6, 0.8, 1) {
    let x = x0 + (v + 0.15) / 1.3 * (x1 - x0)
    draw.line(P(x, y0), P(x, y1), stroke: 0.35pt + gl)
    draw.content(P(x, y1 + 18), anchor: "center", text(size: 7pt, fill: ink)[#v])
  }
  draw.content(P(x0 - 34, (y0 + y1) / 2), anchor: "center", text(size: 8pt, fill: ink, rotate(-90deg, reflow: true)[h(t)]))
  draw.content(P(x0 - 46, y0 - 12), anchor: "west", text(size: 9pt, fill: ink)[#label])
}

// 通用右图：傅里叶幅度谱 |H(f)| dB，f 0..20
#let ftframe(x0, y0, x1, y1, label) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.8pt + ink)
  for v in (0, -50, -100) {
    let y = y1 - (v + 110) / 110 * (y1 - y0)
    draw.line(P(x0, y), P(x1, y), stroke: 0.35pt + gl)
    draw.content(P(x0 - 10, y), anchor: "east", text(size: 7pt, fill: ink)[#v])
  }
  for f in (0, 5, 10, 15, 20) {
    let x = x0 + f / 20 * (x1 - x0)
    draw.line(P(x, y0), P(x, y1), stroke: 0.35pt + gl)
    draw.content(P(x, y1 + 18), anchor: "center", text(size: 7pt, fill: ink)[#f])
  }
  draw.content(P(x0 - 42, (y0 + y1) / 2), anchor: "center", text(size: 8pt, fill: ink, rotate(-90deg, reflow: true)[|H(f)| (dB)]))
  draw.content(P(x0 - 46, y0 - 12), anchor: "west", text(size: 9pt, fill: ink)[#label])
}

// 绘制 dB 频谱：给定函数 h(f)（线性幅度 0..1），下限 -105 dB
#let drawft(x0, y0, x1, y1, h) = {
  let prev = none
  for i in range(0, 1401) {
    let f = i / 1400 * 20
    let v = h(f)
    let db = 20 * calc.log(calc.max(v, 1e-5), base: 10)
    let yy = y1 - (calc.max(db, -105) + 110) / 110 * (y1 - y0)
    let p = P(x0 + f / 20 * (x1 - x0), yy)
    if prev != none { draw.line(prev, p, stroke: 0.8pt + ink) }
    prev = p
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 列标题
  draw.content(P(300, 26), anchor: "center", text(size: 13pt, weight: "bold", fill: ink)[窗])
  draw.content(P(870, 26), anchor: "center", text(size: 13pt, weight: "bold", fill: ink)[Fourier 变换])
  // 底部轴
  draw.content(P(300, 766), anchor: "center", text(size: 12pt, weight: "bold", fill: ink)[时间（s）])
  draw.content(P(870, 766), anchor: "center", text(size: 12pt, weight: "bold", fill: ink)[频率（Hz）])

  let xl0 = 120
  let xl1 = 500
  let xr0 = 690
  let xr1 = 1070
  // 各行 y 范围
  let ys = ((60, 205), (232, 377), (404, 549), (576, 721))
  let labels = ("(a)", "(b)", "(c)", "(d)")

  // ---------- (a) 矩形窗 ----------
  let (y0, y1) = ys.at(0)
  winframe(xl0, y0, xl1, y1, labels.at(0))
  let tx(t) = xl0 + (t + 0.15) / 1.3 * (xl1 - xl0)
  // 窗函数：t<0 => 0, 0..1 => 1, >1 => 0
  draw.line(P(tx(-0.15), y1), P(tx(0), y1), stroke: 1.2pt + ink)
  draw.line(P(tx(0), y1), P(tx(0), y0 + 6), stroke: 1.2pt + ink)
  draw.line(P(tx(0), y0 + 6), P(tx(1), y0 + 6), stroke: 1.2pt + ink)
  draw.line(P(tx(1), y0 + 6), P(tx(1), y1), stroke: 1.2pt + ink)
  draw.line(P(tx(1), y1), P(tx(1.15), y1), stroke: 1.2pt + ink)
  ftframe(xr0, y0, xr1, y1, labels.at(0))
  drawft(xr0, y0, xr1, y1, f => if f < 1e-6 { 1 } else { calc.abs(calc.sin(calc.pi * f) / (calc.pi * f)) })

  // ---------- (b) Hann 窗 ----------
  let (y0, y1) = ys.at(1)
  winframe(xl0, y0, xl1, y1, labels.at(1))
  let pts = ()
  for i in range(0, 301) {
    let t = -0.15 + i / 300 * 1.3
    let v = if t < 0 or t > 1 { 0 } else { 0.5 * (1 - calc.cos(t * 2 * calc.pi)) }
    pts.push(P(tx(t), y1 - v * (y1 - y0)))
  }
  draw.line(..pts, stroke: 1.2pt + ink)
  ftframe(xr0, y0, xr1, y1, labels.at(1))
  drawft(xr0, y0, xr1, y1, f => {
    if f < 1e-4 { 1 } else if calc.abs(f - 1) < 1e-3 { 0.5 } else { calc.abs(calc.sin(calc.pi * f) / (calc.pi * f * (1 - f * f))) }
  })

  // ---------- (c) Tukey 窗（平顶 + 余弦边） ----------
  let (y0, y1) = ys.at(2)
  winframe(xl0, y0, xl1, y1, labels.at(2))
  let pts = ()
  for i in range(0, 601) {
    let t = -0.15 + i / 600 * 1.3
    let v = if t < 0 or t > 1 { 0 } else if t < 0.25 { 0.5 * (1 - calc.cos(t / 0.25 * calc.pi)) } else if t > 0.75 { 0.5 * (1 - calc.cos((1 - t) / 0.25 * calc.pi)) } else { 1 }
    pts.push(P(tx(t), y1 - v * (y1 - y0)))
  }
  draw.line(..pts, stroke: 1.2pt + ink)
  ftframe(xr0, y0, xr1, y1, labels.at(2))
  drawft(xr0, y0, xr1, y1, f => {
    if f < 1e-4 { 1 } else if calc.abs(f - 1) < 1e-3 { 0.5 } else {
      let a = 0.25
      // |sinc(f) * sin(pi a f)/(pi a f) / (1 - (a f)^2)| 近似
      calc.abs(calc.sin(calc.pi * f) / (calc.pi * f)) / calc.max(0.05, calc.abs(1 - calc.pow(a * f, 2)))
    }
  })

  // ---------- (d) 高斯窗 ----------
  let (y0, y1) = ys.at(3)
  winframe(xl0, y0, xl1, y1, labels.at(3))
  let pts = ()
  for i in range(0, 301) {
    let t = -0.15 + i / 300 * 1.3
    let v = if t < 0 or t > 1 { 0 } else { calc.exp(-calc.pow((t - 0.5) / 0.17, 2)) }
    pts.push(P(tx(t), y1 - v * (y1 - y0)))
  }
  draw.line(..pts, stroke: 1.2pt + ink)
  ftframe(xr0, y0, xr1, y1, labels.at(3))
  drawft(xr0, y0, xr1, y1, f => calc.exp(-calc.pow(f / 3.4, 2) * 6))
})
