// 图 11.5 三种消声器的归一化透射损失 TL 随归一化频率 f* 变化（双对数/半对数）
#set page(width: 14cm, height: 12.01cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 956
#let H = 820
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 坐标映射：x 0.01..10 对数（左 94，右 940）；y 0..-40 dB（顶 90，底 780）
#let gx(f) = 94 + 846 * calc.log(f / 0.01, base: 10) / 3
#let gy(db) = 90 - 690 * db / 40

// 透射损失公式：TL = -10 log10(1 + (a f*)^2)
#let tl(f, a) = -10 * calc.log(1 + (a * f) * (a * f), base: 10)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 水平网格每 5 dB
  for k in range(1, 8) {
    draw.line(P(94, gy(-5 * k)), P(940, gy(-5 * k)), stroke: 0.5pt + luma(160))
  }
  // 坐标轴
  draw.line(P(94, 90), P(94, 780), stroke: 1.3pt + ink)
  draw.line(P(94, 90), P(940, 90), stroke: 1.3pt + ink)
  // y 刻度 0..-40 步长 5
  for k in range(9) {
    let v = -5 * k
    draw.line(P(86, gy(v)), P(94, gy(v)), stroke: 1.1pt + ink)
    draw.content(P(78, gy(v)), anchor: "east", text(size: 10pt)[#(if k == 0 { "0" } else { "−" + str(5 * k) })])
  }
  // x 刻度 0.01、0.1、1、10（刻度在上方轴）
  for (f, lab) in ((0.01, "0.01"), (0.1, "0.1"), (1.0, "1"), (10.0, "10")) {
    draw.line(P(gx(f), 90), P(gx(f), 98), stroke: 1.1pt + ink)
    draw.content(P(gx(f), 126), anchor: "center", text(size: 10pt)[#lab])
  }
  draw.content(P(510, 30), anchor: "center", text(size: 11pt)[归一化频率（$f^* = pi f L \/ c$）])
  draw.content(P(36, 430), anchor: "center", rotate(-90deg, reflow: true, text(size: 11pt)[传输损失 [dB]]))
  // 三条曲线：实线 a=1.36、点线 a=4.4、虚线 a=8.5
  let mk(a) = range(240).map(i => {
    let f = 0.01 * calc.pow(10, 3 * i / 239)
    let v = calc.max(-40, tl(f, a))
    P(gx(f), gy(v))
  })
  draw.line(..mk(1.36), stroke: 1.4pt + ink)
  draw.line(..mk(4.4), stroke: 1.3pt + ink, dash: "dotted")
  draw.line(..mk(8.5), stroke: 1.4pt + ink, dash: "dashed")
})
