// 图 12.5 脉动球源的归一化辐射阻抗：辐射电阻（实线）与电抗（虚线）随 ka 变化
#set page(width: 12.2cm, height: 9.7cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 544
#let H = 432
#let u = 12.2 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 坐标映射：x ka 0..3（左 78，右 505）；y 0..1（底 370，顶 35）
#let gx(v) = 78 + 427 * v / 3
#let gy(v) = 370 - 335 * v

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 网格
  for k in range(1, 7) {
    draw.line(P(78, gy(k * 0.2)), P(505, gy(k * 0.2)), stroke: 0.4pt + luma(175))
  }
  for k in range(1, 6) {
    draw.line(P(gx(k * 0.5), 35), P(gx(k * 0.5), 370), stroke: 0.4pt + luma(175))
  }
  // 坐标轴
  draw.line(P(78, 35), P(78, 370), stroke: 1.2pt + ink)
  draw.line(P(78, 370), P(505, 370), stroke: 1.2pt + ink)
  // x 刻度 0..3 步长 0.5
  for k in range(7) {
    let v = k * 0.5
    draw.line(P(gx(v), 370), P(gx(v), 376), stroke: 1pt + ink)
    draw.content(P(gx(v), 390), anchor: "center", text(size: 9.5pt)[#v])
  }
  // y 刻度 0..1 步长 0.2
  for k in range(6) {
    draw.line(P(72, gy(k * 0.2)), P(78, gy(k * 0.2)), stroke: 1pt + ink)
    draw.content(P(66, gy(k * 0.2)), anchor: "east", text(size: 9.5pt)[#(k * 0.2)])
  }
  draw.content(P(290, 415), anchor: "center", text(size: 10.5pt)[$k a$])
  draw.content(P(25, 200), anchor: "center", rotate(-90deg, reflow: true, text(size: 10.5pt)[辐射阻抗]))
  // 辐射电阻：x²/(1+x²)
  let rpts = range(150).map(i => {
    let x = 3 * i / 149
    P(gx(x), gy(x * x / (1 + x * x)))
  })
  draw.line(..rpts, stroke: 1.5pt + ink)
  // 辐射电抗：x/(1+x²)
  let xpts = range(150).map(i => {
    let x = 3 * i / 149
    P(gx(x), gy(x / (1 + x * x)))
  })
  draw.line(..xpts, stroke: 1.4pt + ink, dash: "dashed")
  // 曲线标签
  draw.content(P(gx(2.55), gy(0.88)), anchor: "center", text(size: 9.5pt)[$R_1 / (rho c)$])
  draw.content(P(gx(0.55), gy(0.62)), anchor: "center", text(size: 9.5pt)[$X_1 / (rho c)$])
})
