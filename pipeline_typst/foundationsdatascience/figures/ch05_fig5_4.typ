// 图 5.4：卷积神经网络中每个门（gate）连接一个 k×k 网格且权重共享
#set page(width: 16cm, height: 8.62cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1598.0
#let PH = 850.0
#let u = 16cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 12×12 输入网格
  let gx0 = 20
  let gy0 = 235
  let cell = 50
  for i in range(13) {
    draw.line(P(gx0 + i * cell, gy0), P(gx0 + i * cell, gy0 + 12 * cell), stroke: 0.55pt)
    draw.line(P(gx0, gy0 + i * cell), P(gx0 + 12 * cell, gy0 + i * cell), stroke: 0.55pt)
  }

  // 三个加粗的 k×k 窗口（4×4 单元）
  let blocks = (
    (gx0, gy0, 4),
    (gx0, gy0 + 4 * cell, 4),
    (gx0 + 7 * cell, gy0 + 4 * cell, 4),
  )
  for (bx, by, k) in blocks {
    draw.rect(P(bx, by), P(bx + k * cell, by + k * cell), stroke: 2.4pt)
  }

  // 每个窗口内的向右小三角（示意权重共享方向）
  for (bx, by, k) in blocks {
    for r in range(k) {
      draw.line(P(bx + 8, by + r * cell + cell / 2),
        P(bx + cell * 0.55, by + r * cell + 8),
        P(bx + cell * 0.55, by + r * cell + cell - 8),
        close: true, stroke: 0.55pt, fill: none)
    }
  }

  // 右侧六个圆形门
  let circles = ((840, 65), (830, 245), (825, 350), (825, 570), (820, 710), (815, 800))
  for (cx, cy) in circles {
    draw.circle(P(cx, cy), radius: 32 * u, fill: white, stroke: 1.2pt)
  }

  // 从每个 4×4 块连接到对应两个门（33 条线可用网格采样简化）
  let targets = (
    (0, (0, 1)),
    (1, (2, 3)),
    (2, (4, 5)),
  )
  for (bi, (bx, by, k)) in blocks.enumerate() {
    let (t0, t1) = targets.at(bi).at(1)
    for r in range(k) {
      for c in range(k) {
        let px = bx + c * cell + cell / 2
        let py = by + r * cell + cell / 2
        for ti in (t0, t1) {
          let (cx, cy) = circles.at(ti)
          draw.line(P(px, py), P(cx - 38, cy), stroke: 0.45pt)
        }
      }
    }
  }

  // 右侧花括号与说明文字
  draw.line(P(900, 20), P(925, 45), P(925, 320), P(900, 345), stroke: 2.2pt)
  draw.line(P(900, 540), P(925, 565), P(925, 790), P(900, 815), stroke: 2.2pt)
  draw.content(P(965, 140), anchor: "north-west", text(size: 13pt)[
    Each gate is connected to a \
    $k times k$ grid. Weights are tied \
    together.
  ])
  draw.content(P(965, 640), anchor: "north-west", text(size: 13pt)[
    Second set of gates each \
    connected to a $k times k$ grid. \
    Weights are tied together.
  ])
})
