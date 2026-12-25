// 图 5.6：六层全连接神经网络（权重矩阵 W_1 … W_6）
#set page(width: 16cm, height: 7.2cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1512.0
#let PH = 680.0
#let u = 16cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 各层节点坐标：左侧 7 个、5 个隐层各 4 个、右侧 7 个
  let in-x = 38
  let in-ys = (30, 120, 220, 320, 420, 520, 615)
  let h-xs = (270, 500, 730, 960, 1190)
  let h-ys = (150, 260, 370, 480)
  let out-x = 1480
  let out-ys = in-ys
  let r = 26

  // 层间全连接
  for y1 in in-ys {
    for y2 in h-ys {
      draw.line(P(in-x + r, y1), P(h-xs.at(0) - r, y2), stroke: 0.75pt)
    }
  }
  for ci in range(4) {
    for y1 in h-ys {
      for y2 in h-ys {
        draw.line(P(h-xs.at(ci) + r, y1), P(h-xs.at(ci + 1) - r, y2), stroke: 0.75pt)
      }
    }
  }
  for y1 in h-ys {
    for y2 in out-ys {
      draw.line(P(h-xs.at(4) + r, y1), P(out-x - r, y2), stroke: 0.75pt)
    }
  }

  // 节点圆
  for y in in-ys { draw.circle(P(in-x, y), radius: r * u, fill: white, stroke: 1.1pt) }
  for x in h-xs {
    for y in h-ys { draw.circle(P(x, y), radius: r * u, fill: white, stroke: 1.1pt) }
  }
  for y in out-ys { draw.circle(P(out-x, y), radius: r * u, fill: white, stroke: 1.1pt) }

  // 权重矩阵标注
  let labs = ([$W_1$], [$W_2$], [$W_3$], [$W_4$], [$W_5$], [$W_6$])
  let lx = (175, 400, 630, 860, 1090, 1340)
  for (i, l) in labs.enumerate() {
    draw.content(P(lx.at(i), 55), anchor: "center", text(size: 24pt, l))
  }
})
