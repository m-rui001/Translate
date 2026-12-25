// 图 8.8：搜索过程中 frontier 大小随搜索步数的变化（三条抛物线形曲线）
#set page(width: 15cm, height: 5.42cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 13pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1198.0
#let PH = 503.0
#let u = 15cm / PW
#let P(x, y) = (x * u, -y * u)

// 二次曲线：过 (x0, oy)，顶点在 xm，另一端在 (x1, oy)，可选继续延伸
#let parabola(x0, x1, oy, height, n: 60) = {
  let xm = (x0 + x1) / 2
  range(0, n + 1).map(i => {
    let t = i / n
    let x = x0 + t * (x1 - x0)
    let s = (x - xm) / (xm - x0)
    P(x, oy - height * (1 - s * s))
  })
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  let ox = 215
  let oy = 365
  // 坐标轴
  draw.line(P(ox, 15), P(ox, oy), stroke: 1.2pt)
  draw.line(P(ox, oy), P(925, oy), stroke: 1.2pt)

  // 下虚线：从 ln n 到 nθ
  draw.line(..parabola(280, 660, oy, 175), stroke: (paint: black, thickness: 1.1pt, dash: "dashed"))
  // 上虚线：从 0 到 n
  draw.line(..parabola(215, 750, oy, 285), stroke: (paint: black, thickness: 1.1pt, dash: "dashed"))
  // 中间实线：从 0 出发，穿过 x 轴后继续向下
  let solid = range(0, 81).map(i => {
    let t = i / 80
    let x = 215 + t * 585
    let xm = 432.5
    let s = (x - xm) / (xm - 215)
    P(x, oy - 240 * (1 - s * s))
  })
  draw.line(..solid, stroke: 1.5pt)

  // x 轴刻度标签与箭头
  draw.content(P(215, oy + 45), anchor: "center", text(size: 15pt)[$0$])
  draw.content(P(385, oy + 45), anchor: "center", text(size: 15pt)[$ln n$])
  draw.line(P(335, oy + 30), P(275, oy + 5), stroke: 1.1pt, mark: (end: "stealth", fill: black, scale: 0.7))
  draw.content(P(615, oy + 45), anchor: "center", text(size: 15pt)[$n theta$])
  draw.line(P(650, oy + 30), P(660, oy + 5), stroke: 1.1pt, mark: (end: "stealth", fill: black, scale: 0.7))
  draw.content(P(915, oy + 45), anchor: "center", text(size: 15pt)[$n$])

  // 轴标题
  draw.content(P(90, 170), anchor: "center", text(size: 15pt)[
    Size of \
    frontier
  ])
  draw.content(P(1060, 420), anchor: "center", text(size: 15pt)[
    Number of \
    search steps
  ])
})
