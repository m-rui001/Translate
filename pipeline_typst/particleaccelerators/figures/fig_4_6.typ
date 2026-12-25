// 图 4.6  扇形磁铁（120°）边界：E>0、E<0 区域，"field is added / field is missing"
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 9.23cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt)
#let W = 213
#let H = 164
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let red = rgb("#c0392b")
#let blue = rgb("#2f5fc0")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 扇形边界：顶点 O 在下，左右两条斜边
  draw.line(P(90, 140), P(30, 46), stroke: (paint: rgb("#222"), thickness: 0.8pt))
  draw.line(P(90, 140), P(156, 40), stroke: (paint: rgb("#222"), thickness: 0.8pt))
  // 竖直中线
  draw.line(P(90, 140), P(90, 20), stroke: (paint: rgb("#222"), thickness: 0.4pt, dash: "dashed"))
  draw.circle(P(90, 140), radius: 1 * u, fill: black, stroke: none)
  draw.content(P(84, 148), anchor: "center", text(7pt)[$O$])
  draw.content(P(96, 70), anchor: "center", text(7pt)[120 deg])
  // 圆弧轨迹族（蓝，从左上到右上的弯转轨迹）
  for j in range(3) {
    let r = 70 + j * 8
    let pts = ()
    for k in range(31) {
      let a = (50 + k * 2.0) * calc.pi / 180
      pts.push(P(90 + r * calc.cos(a) * 0.8, 140 - r * calc.sin(a)))
    }
    draw.line(..pts, stroke: (paint: blue, thickness: 0.55pt))
  }
  // 红色偏转轨迹
  draw.line(P(34, 50), P(56, 28), P(82, 16), P(112, 14), P(140, 24), P(158, 40),
    stroke: (paint: red, thickness: 0.7pt))
  // E>0 / E<0 标注
  draw.content(P(28, 38), anchor: "center", text(8pt)[$E > 0$])
  draw.content(P(164, 32), anchor: "center", text(8pt)[$E < 0$])
  // 区域文字
  draw.content(P(36, 78), anchor: "center", text(7pt, fill: red)[磁场为])
  draw.content(P(36, 92), anchor: "center", text(7pt, fill: red)[加入])
  draw.content(P(116, 44), anchor: "center", text(7pt)[磁场为])
  draw.content(P(116, 58), anchor: "center", text(7pt)[缺失])
  // 60 deg 标注与弧
  draw.line(P(74, 32), P(90, 28), P(106, 30), stroke: (paint: rgb("#222"), thickness: 0.4pt))
  draw.content(P(90, 44), anchor: "center", text(6.5pt)[60 deg])
  // 左侧 dashed 圆
  draw.line(P(62, 22), P(48, 36), P(36, 62), P(34, 86), stroke: (paint: rgb("#222"), thickness: 0.4pt, dash: "dashed"))
})
