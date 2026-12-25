// 图 12.2：Jensen 不等式与凸函数在 x_1、x_2 处的切线
#set page(width: 15cm, height: 8.31cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 13pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1514.0
#let PH = 839.0
#let u = 15cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 顶部（被裁切的原图文字与公式）
  draw.content(P(15, 35), anchor: "west", text(size: 16pt)[$a_i) = alpha_i:$])
  draw.content(P(900, 125), anchor: "center", text(size: 15pt)[$
    E(f(x)) = sum_i alpha_i f(a_i) >= f( sum_i alpha_i a_i ) = f(E(x)).
  $])

  // 坐标轴
  let ox = 490
  let oy = 760
  draw.line(P(ox, 300), P(ox, oy), stroke: 1.4pt)
  draw.line(P(ox, oy), P(1445, oy), stroke: 1.4pt)

  // 凸曲线 f(x)：单调下降且下凸
  let anchors = (
    (495, 300), (530, 380), (570, 420), (615, 455), (670, 492), (740, 524),
    (810, 548), (880, 574), (965, 615), (1040, 642), (1150, 668),
    (1300, 690), (1440, 700),
  )
  let curve = ()
  for i in range(anchors.len() - 1) {
    let (xa, ya) = anchors.at(i)
    let (xb, yb) = anchors.at(i + 1)
    for j in range(8) {
      let t = j / 8
      curve.push(P(xa + (xb - xa) * t, ya + (yb - ya) * t))
    }
  }
  curve.push(P(1440, 700))
  draw.line(..curve, stroke: 1.6pt)

  // 两切点与切线
  let x1 = (615, 455)
  let x2 = (965, 615)
  draw.line(P(540, 408), P(705, 512), stroke: 1.1pt)
  draw.line(P(880, 578), P(1035, 651), stroke: 1.1pt)

  // 切点与虚线
  draw.circle(P(..x1), radius: 8 * u, fill: black)
  draw.circle(P(..x2), radius: 8 * u, fill: black)
  draw.line(P(615, 463), P(615, oy), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))
  draw.line(P(965, 623), P(965, oy), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))
  draw.content(P(615, oy + 42), anchor: "center", text(size: 18pt)[$x_1$])
  draw.content(P(965, oy + 42), anchor: "center", text(size: 18pt)[$x_2$])

  // f(x1)、f(x2) 标签
  draw.content(P(660, 375), anchor: "center", text(size: 18pt)[$f(x_1)$])
  draw.content(P(1005, 540), anchor: "center", text(size: 18pt)[$f(x_2)$])
})
