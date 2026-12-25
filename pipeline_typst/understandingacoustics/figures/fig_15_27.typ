// 图 15.27：基频（左轴实线）与二次谐波频率（右轴虚线）随收缩位置的变化
#set page(width: 14cm, height: 10.46cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 14pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 874
#let H = 653
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// x：0.0 @ 148 → 1.0 @ 718；左轴 172.2 @ 555 → 174.2 @ 8；右轴 344.5 @ 555 → 348.5 @ 8
#let fx(x) = 148 + x * 570
#let fyl(v) = 555 - (v - 172.2) / 2.0 * 547
#let fyr(v) = 555 - (v - 344.5) / 4.0 * 547

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左轴、右轴、底轴
  draw.line(P(148, 8), P(148, 555), stroke: 2.2pt + ink)
  draw.line(P(718, 8), P(718, 555), stroke: 2.2pt + ink)
  draw.line(P(148, 555), P(718, 555), stroke: 2.2pt + ink)
  // 底部刻度
  for k in range(0, 6) {
    let x = fx(k * 0.2)
    draw.line(P(x, 555), P(x, 566), stroke: 1.8pt + ink)
    draw.content(P(x, 588), anchor: "center", text(size: 17pt, fill: ink)[#(if k == 0 { "0.0" } else { str(calc.round(k * 0.2, digits: 1)) })])
  }
  // 左轴刻度
  for k in range(0, 11) {
    let v = 172.2 + k * 0.2
    let y = fyl(v)
    draw.line(P(138, y), P(148, y), stroke: 1.8pt + ink)
    draw.content(P(130, y), anchor: "east", text(size: 15pt, fill: ink)[#str(calc.round(v, digits: 1))])
  }
  // 右轴刻度
  for k in range(0, 9) {
    let v = 344.5 + k * 0.5
    let y = fyr(v)
    draw.line(P(718, y), P(728, y), stroke: 1.8pt + ink)
    draw.content(P(736, y), anchor: "west", text(size: 15pt, fill: ink)[#str(calc.round(v, digits: 1))])
  }
  // 基频实线：172.4 + 1.54 cos²(π x)
  let solid = range(0, 101).map(i => {
    let x = i / 100
    let v = 172.4 + 1.54 * calc.pow(calc.cos(calc.pi * x), 2)
    P(fx(x), fyl(v))
  })
  draw.line(..solid, stroke: 2.6pt + ink)
  // 二次谐波虚线：346.65 + 1.43 cos(2πx)
  let dashed = range(0, 101).map(i => {
    let x = i / 100
    let v = 346.68 + 1.38 * calc.cos(2 * calc.pi * x) + 0.25 * (0.5 - x)
    P(fx(x), fyr(v))
  })
  draw.line(..dashed, stroke: (paint: ink, thickness: 2.4pt, dash: (10pt, 7pt)))
  // 轴标题
  draw.content(P(34, 280), anchor: "center", text(size: 18pt, fill: ink, rotate(-90deg, reflow: true)[Fundamental Frequency [Hz]]))
  draw.content(P(848, 280), anchor: "center", text(size: 18pt, fill: ink, rotate(-90deg, reflow: true)[Second Harmonic (2f) Frequency [Hz]]))
  draw.content(P(440, 632), anchor: "center", text(size: 19pt, fill: ink)[Constriction Location [m]])
})
