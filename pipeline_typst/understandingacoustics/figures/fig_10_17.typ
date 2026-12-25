// 图 10.17 亥姆霍兹带阻滤波器透射系数 vs 调谐比（点线窄带、实线中带、虚线宽带）
#set page(width: 14cm, height: 9.39cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 953
#let H = 639
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 坐标映射：x 0.1..10 对数，左 102，右 915；y 0..1，底 552，顶 78
#let gx(f) = 102 + (915 - 102) * calc.log(f / 0.1, base: 10) / 1
#let gy(t) = 552 - (552 - 78) * t

// 透射系数公式 (x²-1)² / ((x²-1)² + c x²)
#let trans(x, c) = {
  let a = (x * x - 1) * (x * x - 1)
  calc.sqrt(a / (a + c * x * x))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 水平网格（0.1 间隔）
  for k in range(1, 10) {
    draw.line(P(102, gy(k * 0.1)), P(915, gy(k * 0.1)), stroke: 0.5pt + luma(175))
  }
  // 坐标轴
  draw.line(P(102, 78), P(102, 552), stroke: 1.2pt + ink)
  draw.line(P(102, 552), P(930, 552), stroke: 1.2pt + ink)
  // y 刻度 0..1
  for k in range(11) {
    let y = gy(k * 0.1)
    draw.line(P(102, y), P(94, y), stroke: 1.1pt + ink)
    draw.content(P(88, y), anchor: "east", text(size: 9.5pt)[#(if k == 0 { "0.0" } else { "0." + str(k) })])
  }
  // x 刻度 0.1、1.0、10
  for (f, lab) in ((0.1, "0.1"), (1.0, "1.0"), (10.0, "10.0")) {
    draw.line(P(gx(f), 552), P(gx(f), 560), stroke: 1.1pt + ink)
    draw.content(P(gx(f), 582), anchor: "center", text(size: 10pt)[#lab])
  }
  // 标题与轴标题
  draw.content(P(480, 34), anchor: "center", text(size: 12pt)[亥姆霍兹带阻滤波器])
  draw.content(P(505, 610), anchor: "center", text(size: 11pt)[调谐比（$f \/ f_o$）])
  draw.content(P(38, 320), anchor: "center", rotate(-90deg, reflow: true, text(size: 11pt)[传输系数（$T_("II,1")$）]))
  // 三条曲线：点线 c=0.32、实线 c=2.2、虚线 c=9.4
  let mk(c) = range(260).map(i => {
    let f = 0.1 * calc.pow(10, 2.0 * i / 259)
    P(gx(f), gy(trans(f, c)))
  })
  draw.line(..mk(0.32), stroke: 1.3pt + ink, dash: "dotted")
  draw.line(..mk(2.2), stroke: 1.5pt + ink)
  draw.line(..mk(9.4), stroke: 1.5pt + ink, dash: "dashed")
})
