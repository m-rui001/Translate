// 图 12.6 脉动球源的归一化辐射电阻与电抗随 ka 的对数坐标曲线
#set page(width: 12.8cm, height: 10.05cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 796
#let H = 625
#let u = 12.8 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 坐标映射：x 0.1..10 对数（左 106，右 735）；y 0..1（底 525，顶 40）
#let gx(f) = 106 + 629 * calc.log(f / 0.1, base: 10) / 2
#let gy(v) = 525 - 485 * v

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴
  draw.line(P(106, 40), P(106, 525), stroke: 1.2pt + ink)
  draw.line(P(106, 525), P(735, 525), stroke: 1.2pt + ink)
  // x 对数刻度 0.1,1,10 及次刻度
  for (f, lab) in ((0.1, "0.1"), (1.0, "1.0"), (10.0, "10")) {
    draw.line(P(gx(f), 525), P(gx(f), 533), stroke: 1pt + ink)
    draw.content(P(gx(f), 552), anchor: "center", text(size: 9.5pt)[#lab])
  }
  for dec in range(3) {
    for m in (2, 3, 4, 5, 6, 7, 8, 9) {
      let f = 0.1 * calc.pow(10, dec) * m
      if f < 10 { draw.line(P(gx(f), 525), P(gx(f), 530), stroke: 0.8pt + ink) }
    }
  }
  // y 刻度 0..1 步长 0.2
  for k in range(6) {
    draw.line(P(98, gy(k * 0.2)), P(106, gy(k * 0.2)), stroke: 1pt + ink)
    draw.content(P(92, gy(k * 0.2)), anchor: "east", text(size: 9.5pt)[#(k * 0.2)])
  }
  draw.content(P(420, 592), anchor: "center", text(size: 10.5pt)[$k a$])
  draw.content(P(30, 285), anchor: "center", rotate(-90deg, reflow: true, text(size: 10.5pt)[辐射阻抗]))
  // 电阻曲线 x²/(1+x²)（实线）
  let rpts = range(200).map(i => {
    let x = 0.1 * calc.pow(10, 2 * i / 199)
    P(gx(x), gy(x * x / (1 + x * x)))
  })
  draw.line(..rpts, stroke: 1.5pt + ink)
  // 电抗曲线 x/(1+x²)（虚线）
  let xpts = range(200).map(i => {
    let x = 0.1 * calc.pow(10, 2 * i / 199)
    P(gx(x), gy(x / (1 + x * x)))
  })
  draw.line(..xpts, stroke: 1.4pt + ink, dash: "dashed")
  draw.content(P(gx(3.5), gy(0.88)), anchor: "center", text(size: 9.5pt)[$R_1 / (rho c)$])
  draw.content(P(gx(0.55), gy(0.62)), anchor: "center", text(size: 9.5pt)[$X_1 / (rho c)$])
})
