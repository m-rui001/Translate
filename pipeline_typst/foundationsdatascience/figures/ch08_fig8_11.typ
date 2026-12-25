// 图 8.11：函数 f(x) 的形状随参数 m、p_1 的变化
#set page(width: 13cm, height: 9.89cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 15pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 778.0
#let PH = 592.0
#let u = 13cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(125, 15), P(125, 510), stroke: 1.2pt)
  draw.line(P(125, 510), P(700, 510), stroke: 1.2pt)

  // 三条曲线（左端高度不同，右端汇聚到右上角）
  // m < 1：上曲线
  let c1 = range(0, 51).map(i => {
    let t = i / 50
    P(140 + t * 540, 505 - 315 - 165 * calc.pow(t, 2.2))
  })
  draw.line(..c1, stroke: 1.0pt)
  // m = 1：中曲线
  let c2 = range(0, 51).map(i => {
    let t = i / 50
    P(140 + t * 540, 505 - 250 - 230 * calc.pow(t, 3.0))
  })
  draw.line(..c2, stroke: 1.0pt)
  // m > 1：下曲线
  let c3 = range(0, 51).map(i => {
    let t = i / 50
    P(140 + t * 540, 505 - 100 - 380 * calc.pow(t, 5.0))
  })
  draw.line(..c3, stroke: 1.0pt)

  // 对角直线 y = x
  draw.line(P(125, 510), P(680, 25), stroke: 1.0pt)

  // 竖直虚线 q（对角线与下曲线的交点）
  draw.line(P(245, 405), P(245, 510), stroke: (paint: black, thickness: 1.0pt, dash: "dotted"))
  draw.content(P(245, 545), anchor: "center", text(size: 22pt)[$q$])
  draw.content(P(370, 545), anchor: "center", text(size: 22pt)[$x$])
  draw.content(P(75, 410), anchor: "center", text(size: 22pt)[$p_0$])
  draw.content(P(40, 195), anchor: "center", text(size: 22pt)[$f(x)$])

  // 文字标注与箭头
  draw.content(P(350, 40), anchor: "center", text(size: 22pt)[$m < 1$])
  draw.line(P(350, 75), P(350, 125), stroke: 1.2pt, mark: (end: "stealth", fill: black, scale: 0.7))
  draw.content(P(635, 265), anchor: "center", text(size: 22pt)[$m > 1$])
  draw.line(P(585, 265), P(520, 265), stroke: 1.2pt, mark: (end: "stealth", fill: black, scale: 0.7))
  draw.content(P(585, 415), anchor: "center", text(size: 22pt)[$m = 1 " 且 " p_1 < 1$])
  draw.line(P(430, 420), P(330, 400), stroke: 1.4pt, mark: (end: "stealth", fill: black, scale: 0.8))
})
