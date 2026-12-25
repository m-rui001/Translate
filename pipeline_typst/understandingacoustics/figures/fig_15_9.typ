// 图 15.9：归一化波形振幅随归一化位置/时间的三种曲线（实线、点线、虚线）及 λ/2π 标注
#set page(width: 14cm, height: 9.68cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 13pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 874
#let H = 604
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// x 轴：0.0 @ 100，每 0.5 间隔 117 px
#let fx(v) = 100 + v * 234
// y 轴：0.0 @ 532，1.0 @ 140
#let fy(v) = 532 - v * 392

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴
  draw.line(P(100, 532), P(860, 532), stroke: 2pt + ink)
  draw.line(P(100, 532), P(100, 60), stroke: 2pt + ink)
  // 刻度与数字
  for k in range(0, 7) {
    let v = k * 0.5
    let x = fx(v)
    draw.line(P(x, 532), P(x, 542), stroke: 1.6pt + ink)
    draw.content(P(x, 566), anchor: "center", text(size: 14pt, fill: ink)[#(if k == 0 { "0.0" } else { str(v) })])
  }
  for k in range(0, 6) {
    let v = k * 0.2
    let y = fy(v)
    draw.line(P(90, y), P(100, y), stroke: 1.6pt + ink)
    draw.content(P(78, y), anchor: "east", text(size: 14pt, fill: ink)[#(if k == 0 { "0.0" } else { str(calc.round(v, digits: 1)) })])
  }
  // 实线：sin(π x/π)，在 x=0 与 x=π 处为零，峰值 1 位于 x=π/2
  let solid = range(0, 201).map(i => {
    let x = i * calc.pi / 200
    P(fx(x), fy(calc.sin(x)))
  })
  draw.line(..solid, stroke: 2.6pt + ink)
  // 点线：峰值位于 x≈2.45，零点位于 x=0 与 x=π
  let dotted = range(0, 201).map(i => {
    let x = i * calc.pi / 200
    let yv = if x <= 2.45 {
      0.5 * (1 - calc.cos(calc.pi * x / 2.45))
    } else {
      calc.cos(calc.pi / 2 * (x - 2.45) / (calc.pi - 2.45))
    }
    P(fx(x), fy(yv))
  })
  draw.line(..dotted, stroke: (paint: ink, thickness: 2pt, dash: (2.5pt, 2.5pt)))
  // 虚线：峰值位于 x≈2.62，零点位于 x=0 与 x=π
  let dashed = range(0, 201).map(i => {
    let x = i * calc.pi / 200
    let yv = if x <= 2.62 {
      0.5 * (1 - calc.cos(calc.pi * x / 2.62))
    } else {
      calc.cos(calc.pi / 2 * (x - 2.62) / (calc.pi - 2.62))
    }
    P(fx(x), fy(yv))
  })
  draw.line(..dashed, stroke: (paint: ink, thickness: 2.2pt, dash: (9pt, 6pt)))
  // 顶部 λ/2π 标注与双箭头
  draw.content(P(538, 34), anchor: "center", text(size: 18pt, fill: ink)[$lambda \/ 2 pi$])
  draw.line(P(466, 8), P(466, 78), stroke: 1.8pt + ink)
  draw.line(P(682, 8), P(682, 78), stroke: 1.8pt + ink)
  draw.line(P(472, 44), P(510, 44), stroke: 1.8pt + ink)
  draw.line(P(472, 44), P(486, 38), stroke: 1.8pt + ink)
  draw.line(P(472, 44), P(486, 50), stroke: 1.8pt + ink)
  draw.line(P(676, 44), P(638, 44), stroke: 1.8pt + ink)
  draw.line(P(676, 44), P(662, 38), stroke: 1.8pt + ink)
  draw.line(P(676, 44), P(662, 50), stroke: 1.8pt + ink)
  // 轴标题
  draw.content(P(28, 300), anchor: "center", text(size: 15pt, fill: ink, rotate(-90deg, reflow: true)[归一化波幅]))
  draw.content(P(450, 590), anchor: "center", text(size: 15pt, fill: ink)[归一化位置或时间 [2πx/λ 或 ωt]])
})
