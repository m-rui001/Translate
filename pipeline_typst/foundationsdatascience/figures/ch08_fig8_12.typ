// 图 8.12：迭代 f(x) 的蛛网图（staircase）与不动点 q
#set page(width: 12cm, height: 11.3cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 15pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 855.0
#let PH = 805.0
#let u = 12cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(135, 15), P(135, 685), stroke: 1.2pt)
  draw.line(P(135, 685), P(835, 685), stroke: 1.2pt)

  // 对角线 y = x
  draw.line(P(135, 685), P(830, 15), stroke: 1.0pt)

  // 曲线 f(x)：从左下缓慢上升，右端陡升
  let curve = range(0, 61).map(i => {
    let t = i / 60
    let x = 140 + t * 670
    let y = 685 - (40 + 90 * t + 540 * calc.pow(t, 4.0))
    P(x, y)
  })
  draw.line(..curve, stroke: 1.2pt)

  // 水平虚线 f(x)
  draw.line(P(135, 320), P(540, 320), stroke: (paint: black, thickness: 1.0pt, dash: "dashed"))
  draw.content(P(95, 320), anchor: "center", text(size: 22pt)[$f(x)$])
  draw.content(P(95, 580), anchor: "center", text(size: 22pt)[$p_0$])

  // 竖直虚线：f(f(x)) 与 f(x)
  draw.line(P(325, 465), P(325, 685), stroke: (paint: black, thickness: 1.0pt, dash: "dotted"))
  draw.line(P(530, 320), P(530, 685), stroke: (paint: black, thickness: 1.0pt, dash: "dotted"))

  // 蛛网阶梯
  draw.line(
    P(300, 600), P(330, 565), P(370, 565),
    P(370, 540), P(405, 540), P(405, 505), P(450, 505),
    P(450, 475), P(530, 475), P(530, 320), P(725, 320),
    stroke: 0.9pt,
  )

  // 标签
  draw.content(P(370, 745), anchor: "center", text(size: 22pt)[$f(f(x))$])
  draw.content(P(590, 745), anchor: "center", text(size: 22pt)[$f(x)$])
  draw.content(P(710, 745), anchor: "center", text(size: 22pt)[$x$])
  draw.content(P(215, 510), anchor: "center", text(size: 22pt)[$q$])
  draw.line(P(235, 530), P(290, 595), stroke: 1.2pt, mark: (end: "stealth", fill: black, scale: 0.7))
})
