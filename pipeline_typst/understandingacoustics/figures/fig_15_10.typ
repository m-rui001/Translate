// 图 15.10：基波与谐波振幅系数随无量纲传播距离 d/D_s 的变化
#set page(width: 14cm, height: 10.72cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 13pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 796
#let H = 610
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// x：0.0 @ 78 → 1.0 @ 730
#let fx(v) = 78 + v * 652
// 左轴：0.0 @ 562 → 1.0 @ 25
#let fyl(v) = 562 - v * 537
// 右轴：0.0 @ 562 → 0.4 @ 25
#let fyr(v) = 562 - v / 0.4 * 537

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴
  draw.line(P(78, 562), P(730, 562), stroke: 1.8pt + ink)
  draw.line(P(78, 562), P(78, 20), stroke: 1.8pt + ink)
  draw.line(P(730, 562), P(730, 20), stroke: 1.8pt + ink)
  // x 轴刻度
  for k in range(0, 6) {
    let v = k * 0.2
    let x = fx(v)
    draw.line(P(x, 562), P(x, 573), stroke: 1.4pt + ink)
    draw.content(P(x, 594), anchor: "center", text(size: 13pt, fill: ink)[#(if k == 0 { "0.0" } else { str(calc.round(v, digits: 1)) })])
  }
  // 左轴刻度
  for k in range(0, 6) {
    let v = k * 0.2
    let y = fyl(v)
    draw.line(P(68, y), P(78, y), stroke: 1.4pt + ink)
    draw.content(P(60, y), anchor: "east", text(size: 13pt, fill: ink)[#(if k == 0 { "0.0" } else { str(calc.round(v, digits: 1)) })])
  }
  // 右轴刻度
  for k in range(0, 5) {
    let v = k * 0.1
    let y = fyr(v)
    draw.line(P(730, y), P(740, y), stroke: 1.4pt + ink)
    draw.content(P(748, y), anchor: "west", text(size: 13pt, fill: ink)[#(if k == 0 { "0.0" } else { str(calc.round(v, digits: 1)) })])
  }
  // 基波实线：C1 = 1 - 0.11 x²
  let c1 = range(0, 101).map(i => {
    let x = i / 100
    P(fx(x), fyl(1 - 0.11 * x * x))
  })
  draw.line(..c1, stroke: 2.6pt + ink)
  // 长虚线（右轴谐波最大分量）：0 → 0.36
  let h1 = range(0, 101).map(i => {
    let x = i / 100
    let v = 0.36 * calc.pow(x, 1.15) * (0.75 + 0.25 * x)
    P(fx(x), fyr(v))
  })
  draw.line(..h1, stroke: (paint: ink, thickness: 2.4pt, dash: (10pt, 6pt)))
  // 点虚线（较小谐波）：0 → 0.145（右轴）
  let h2 = range(0, 101).map(i => {
    let x = i / 100
    let v = 0.145 * calc.pow(x, 2.0)
    P(fx(x), fyr(v))
  })
  draw.line(..h2, stroke: (paint: ink, thickness: 2pt, dash: (4pt, 4pt)))
  // 轴标题
  draw.content(P(24, 292), anchor: "center", text(size: 15pt, fill: ink, rotate(-90deg, reflow: true)[Fundamental Amplitude Coefficient  [$C_1$]]))
  draw.content(P(778, 292), anchor: "center", text(size: 15pt, fill: ink, rotate(90deg, reflow: true)[Harmonic Amplitude Coefficients  [$C_n$]]))
  draw.content(P(404, 606), anchor: "center", text(size: 15pt, fill: ink)[Scaled Propagation Distance  [$d \/ D_s$]])
})
