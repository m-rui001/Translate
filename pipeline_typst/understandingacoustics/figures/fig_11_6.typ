// 图 11.6 三种扩张比下透射损失 TL 随 kL 的变化（0 到 π）
#set page(width: 14cm, height: 10.33cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 874
#let H = 645
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 坐标映射：x kL 0..π（左 110，右 850）；y 0..-16 dB（顶 98，底 645）
#let gx(x) = 110 + 740 * x / calc.pi
#let gy(db) = 98 - 547 * db / 16

// TL = -10 log10(cos²x + c sin²x)
#let tl(x, c) = -10 * calc.log(calc.pow(calc.cos(x), 2) + c * calc.pow(calc.sin(x), 2), base: 10)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 网格（水平每 2 dB，竖直每 0.5）
  for k in range(1, 8) {
    draw.line(P(110, gy(-2 * k)), P(850, gy(-2 * k)), stroke: 0.5pt + luma(180))
  }
  for k in range(1, 6) {
    draw.line(P(gx(k * 0.5), 98), P(gx(k * 0.5), 645), stroke: 0.5pt + luma(180))
  }
  // 坐标轴
  draw.line(P(110, 98), P(110, 645), stroke: 1.3pt + ink)
  draw.line(P(110, 645), P(850, 645), stroke: 1.3pt + ink)
  // x 刻度 0..3 步长 0.5
  for k in range(7) {
    let x = gx(k * 0.5)
    draw.line(P(x, 645), P(x, 637), stroke: 1.1pt + ink)
    draw.content(P(x, 678), anchor: "center", text(size: 10pt)[#if k == 0 { "0" } else { str(k * 0.5) }])
  }
  // y 刻度 0..-16 步长 2
  for k in range(9) {
    let v = -2 * k
    draw.line(P(102, gy(v)), P(110, gy(v)), stroke: 1.1pt + ink)
    draw.content(P(94, gy(v)), anchor: "east", text(size: 10pt)[#(if k == 0 { "0" } else { "−" + str(2 * k) })])
  }
  draw.content(P(480, 628), anchor: "center", text(size: 11pt)[$k L$])
  draw.content(P(38, 360), anchor: "center", rotate(-90deg, reflow: true, text(size: 11pt)[传输损失 [dB]]))
  // 三条曲线
  let mk(c) = range(200).map(i => {
    let x = calc.pi * i / 199
    P(gx(x), gy(tl(x, c)))
  })
  draw.line(..mk(0.645), stroke: 1.5pt + ink)
  draw.line(..mk(0.148), stroke: 1.4pt + ink, dash: "dash-dotted")
  draw.line(..mk(0.0398), stroke: 1.4pt + ink, dash: "dashed")
})
