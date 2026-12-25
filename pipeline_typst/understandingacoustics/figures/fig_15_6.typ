// 图 15.6：行波剖面 u(x - ct) 随相位变量 x - ct 的变化（不对称周期波）
#set page(width: 14cm, height: 6.93cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 13pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 796
#let H = 394
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标框
  draw.rect(P(90, 10), P(765, 320), stroke: 2.2pt + ink)
  // y 轴刻度：-1.2..1.2
  for k in range(0, 13) {
    let val = -1.2 + k * 0.2
    let y = 165 - val * 129
    draw.line(P(78, y), P(90, y), stroke: 1.4pt + ink)
    let lab = if calc.abs(val) < 1e-6 { "0" } else if val > 0 { str(calc.round(val, digits: 1)) } else { "−" + str(calc.abs(calc.round(val, digits: 1))) }
    if k in (0, 2, 4, 5, 6, 7, 8, 10, 12) {
      draw.content(P(68, y), anchor: "east", text(size: 14pt, fill: ink)[#lab])
    }
  }
  // x 轴刻度：0..12
  for k in range(0, 13) {
    let x = 90 + k / 12 * 675
    draw.line(P(x, 320), P(x, 332), stroke: 1.4pt + ink)
    if k in (0, 2, 4, 6, 8, 10, 12) {
      draw.content(P(x, 354), anchor: "center", text(size: 14pt, fill: ink)[#k])
    }
  }
  draw.content(P(430, 382), anchor: "center", text(size: 15pt, fill: ink)[x - ct])
  // 曲线：周期 6.4，峰值位于 x = 0.85 + 6.4n
  let pts = range(0, 1201).map(i => {
    let x = i / 100
    let p = calc.rem(x - 0.85 + 64, 6.4) / 6.4
    let yv = if p < 0.70 {
      calc.cos(calc.pi * p / 0.70)
    } else {
      -calc.cos(calc.pi * (p - 0.70) / 0.30)
    }
    P(90 + x / 12 * 675, 165 - yv * 129)
  })
  draw.line(..pts, stroke: 2.2pt + ink)
})
