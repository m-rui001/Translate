// 图 1.1：势能曲线 U(x) 中的中性、不稳定与稳定平衡点（z 轴为势能）
#set page(width: 14cm, height: 9cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 15pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 700
#let H = 450
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴
  draw.line(P(38, 428), P(38, 12), stroke: 2.2pt + ink)
  draw.line(P(38, 12), P(31, 26), stroke: 2.2pt + ink)
  draw.line(P(38, 12), P(45, 26), stroke: 2.2pt + ink)
  draw.line(P(38, 426), P(702, 426), stroke: 2.2pt + ink)
  draw.line(P(702, 426), P(688, 420), stroke: 2.2pt + ink)
  draw.line(P(702, 426), P(688, 432), stroke: 2.2pt + ink)
  draw.content(P(22, 14), anchor: "center", text(size: 18pt, fill: ink)[z])
  draw.content(P(16, 440), anchor: "center", text(size: 14pt, fill: ink)[z₀])
  draw.content(P(698, 404), anchor: "center", text(size: 18pt, fill: ink)[x])

  // 势能曲线：水平段 → 第一峰（不稳定）→ 谷（稳定）→ 较低峰 → 下降
  draw.line(P(55, 305), P(238, 305), stroke: 2.4pt + ink)
  let p1 = range(0, 61).map(i => {
    let t = i / 60
    let x = 238 + t * 97
    P(x, 305 - 117 * (0.5 - 0.5 * calc.cos(calc.pi * t)))
  })
  draw.line(..p1, stroke: 2.4pt + ink)
  let p2 = range(0, 81).map(i => {
    let t = i / 80
    let x = 335 + t * 167
    P(x, 188 + 124 * (0.5 - 0.5 * calc.cos(calc.pi * t)))
  })
  draw.line(..p2, stroke: 2.4pt + ink)
  let p3 = range(0, 61).map(i => {
    let t = i / 60
    let x = 502 + t * 148
    P(x, 312 - 80 * (0.5 - 0.5 * calc.cos(calc.pi * t)))
  })
  draw.line(..p3, stroke: 2.4pt + ink)
  let p4 = range(0, 31).map(i => {
    let t = i / 30
    let x = 650 + t * 50
    P(x, 232 + 58 * (0.5 - 0.5 * calc.cos(calc.pi * t)))
  })
  draw.line(..p4, stroke: 2.4pt + ink)
  // 虚线切线
  draw.line(P(385, 208), P(432, 282), stroke: (paint: ink, thickness: 1.6pt, dash: (7pt, 5pt)))
  draw.line(P(632, 110), P(526, 314), stroke: (paint: ink, thickness: 1.6pt, dash: (7pt, 5pt)))
  // 平衡点圆点
  for (x, y) in ((150, 305), (326, 186), (492, 315)) {
    draw.circle(P(x, y), radius: 6.5 * u, fill: ink, stroke: none)
  }
  // 文字标注
  draw.content(P(300, 122), anchor: "center", text(size: 16pt, fill: ink)[不稳定])
  draw.content(P(495, 292), anchor: "center", text(size: 16pt, fill: ink)[稳定])
  draw.content(P(130, 340), anchor: "center", text(size: 16pt, fill: ink)[中性])
})
