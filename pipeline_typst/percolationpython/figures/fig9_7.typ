// 图 9.7：质量指数 y(q) 随矩阶 q 的单调衰减，以及 q = 1 的 ζ_R、q = 2 的 D_SC 等标度指数
// 原图 1388×523 px；红色虚线标出 q=1 处的 ζ_R，绿色虚线标出 q=2 处，蓝色虚线为 D_SC 渐近线。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1388
#let H = 523
#let w-cm = 14
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let red = rgb("#d62728")
#let green = rgb("#2ca02c")
#let blue = rgb("#3155b0")

// y(q) 曲线控制点（像素坐标），由原图量取
#let curve = (
  (105, 120), (180, 150), (240, 170), (300, 187), (350, 208), (400, 225),
  (450, 240), (490, 250), (540, 258), (600, 265), (700, 271), (800, 276),
  (950, 280), (1100, 283), (1250, 285), (1272, 286),
)
#let yDs = 289   // D_SC 水平虚线高度
#let y1 = 187     // q=1 处 ζ_R
#let y2 = 252     // q=2 处
#let x1 = 300
#let x2 = 490

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 坐标轴（带箭头） ----
  let oy = 472
  draw.line(P(105, 472), P(105, 40), stroke: 1.5pt + black)
  draw.line(P(96, 56), P(105, 40), stroke: 1.5pt + black)
  draw.line(P(114, 56), P(105, 40), stroke: 1.5pt + black)
  draw.line(P(80, oy), P(1330, oy), stroke: 1.5pt + black)
  draw.line(P(1314, oy - 9), P(1330, oy), stroke: 1.5pt + black)
  draw.line(P(1314, oy + 9), P(1330, oy), stroke: 1.5pt + black)

  // 轴标签
  draw.content(P(12, 30), text(size: 14pt, style: "italic")[y(q)])
  draw.content(P(1318, 500), text(size: 14pt, style: "italic")[q])
  draw.content(P(58, 108), text(size: 13pt, style: "italic")[D#sub[B]])
  draw.content(P(46, 200), text(size: 13pt, fill: red)[ζ#sub[R]])
  draw.content(P(1295, 280), text(size: 13pt, fill: blue, style: "italic")[D#sub[SC]])
  draw.content(P(x1 - 8, 496), text(size: 12pt, fill: red, style: "italic")[1])
  draw.content(P(x2 - 8, 496), text(size: 12pt, fill: green, style: "italic")[2])

  // ---- 水平 / 竖直辅助虚线 ----
  draw.line(P(105, y1), P(x1, y1), stroke: (paint: red, thickness: 1.2pt, dash: (5pt, 4pt)))
  draw.line(P(x1, y1), P(x1, 470), stroke: (paint: red, thickness: 1.2pt, dash: (5pt, 4pt)))
  draw.line(P(105, y2), P(x2, y2), stroke: (paint: green, thickness: 1.2pt, dash: (5pt, 4pt)))
  draw.line(P(x2, y2), P(x2, 470), stroke: (paint: green, thickness: 1.2pt, dash: (5pt, 4pt)))
  draw.line(P(105, yDs), P(1250, yDs), stroke: (paint: blue, thickness: 1.2pt, dash: (7pt, 5pt)))

  // ---- y(q) 曲线（平滑折线） ----
  let pts = ()
  for (x, y) in curve {
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: 1.4pt + black)
})
