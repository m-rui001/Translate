// 图 5.5：卷积神经网络总体结构（卷积层、池化、全连接层、softmax）
#set page(width: 16cm, height: 8.51cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 13pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1598.0
#let PH = 850.0
#let u = 16cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 上半部：卷积与池化 ----------
  // 输入图像 10×10 网格
  let gx0 = 145
  let gy0 = 40
  let cell = 26
  for i in range(11) {
    draw.line(P(gx0 + i * cell, gy0), P(gx0 + i * cell, gy0 + 10 * cell), stroke: 0.6pt)
    draw.line(P(gx0, gy0 + i * cell), P(gx0 + 10 * cell, gy0 + i * cell), stroke: 0.6pt)
  }
  // 加粗的 3×3 卷积核窗口
  draw.rect(P(gx0 + 2 * cell, gy0 + 1 * cell), P(gx0 + 5 * cell, gy0 + 4 * cell), stroke: 2.2pt)

  // 三层特征图（叠放矩形）
  for i in range(3) {
    draw.rect(P(520 + i * 28, 15 + i * 28), P(740 + i * 28, 320 + i * 28), stroke: 1.1pt, fill: white)
  }
  // 特征图上的小方格（对应卷积核响应）
  draw.rect(P(560, 80), P(600, 100), stroke: 1.0pt)
  draw.line(P(gx0 + 2 * cell, gy0 + 1 * cell), P(560, 80), stroke: 0.6pt)
  draw.line(P(gx0 + 5 * cell, gy0 + 4 * cell), P(600, 100), stroke: 0.6pt)
  draw.rect(P(640, 270), P(690, 320), stroke: 1.0pt)
  for i in (1, 2) {
    draw.line(P(640 + i * 25, 270), P(640 + i * 25, 320), stroke: 0.8pt)
    draw.line(P(640, 270 + i * 25), P(690, 270 + i * 25), stroke: 0.8pt)
  }

  // 池化后的三层特征图
  for i in range(3) {
    draw.rect(P(1160 + i * 35, 90 + i * 35), P(1290 + i * 35, 235 + i * 35), stroke: 1.1pt, fill: white)
  }
  draw.rect(P(1260, 195), P(1305, 235), stroke: 1.0pt)
  draw.line(P(690, 270), P(1260, 195), stroke: 0.6pt)
  draw.line(P(690, 320), P(1305, 235), stroke: 0.6pt)

  draw.content(P(480, 365), anchor: "center", text(size: 18pt)[卷积])
  draw.content(P(1130, 365), anchor: "center", text(size: 18pt)[池化])

  // ---------- 下半部：网络层 ----------
  // 输入图像（四个小圆与竖线）
  let inx = 85
  for i in range(4) {
    let cy = 505 + i * 52
    draw.circle(P(70, cy), radius: 12 * u, stroke: 1.0pt, fill: white)
    draw.line(P(82, cy), P(130, cy), stroke: 1.0pt)
  }

  // 五个卷积层矩形
  for i in range(5) {
    let rx = 150 + i * 175
    draw.rect(P(rx, 470), P(rx + 120, 730), stroke: 1.1pt, fill: white)
    if i < 4 {
      for j in range(4) {
        let cy = 505 + j * 52
        draw.line(P(rx + 120, cy), P(rx + 175, cy), stroke: 1.0pt)
      }
    }
  }

  // 三个全连接层：每层 4 个节点，层间全连接
  let lx = (1005, 1180, 1350)
  for li in range(3) {
    for j in range(4) {
      draw.circle(P(lx.at(li), 500 + j * 60), radius: 14 * u, fill: white, stroke: 1.0pt)
    }
  }
  // 卷积层输出到第一全连接层
  for j in range(4) {
    for k in range(4) {
      draw.line(P(1010, 505 + j * 52), P(991, 500 + k * 60), stroke: 0.55pt)
    }
  }
  for li in range(2) {
    for j in range(4) {
      for k in range(4) {
        draw.line(P(lx.at(li) + 14, 500 + j * 60), P(lx.at(li + 1) - 14, 500 + k * 60), stroke: 0.55pt)
      }
    }
  }
  // 全连接层到 softmax
  for j in range(4) {
    draw.line(P(lx.at(2) + 14, 500 + j * 60), P(1470, 500 + j * 60), stroke: 0.8pt)
  }
  // softmax 三角形
  draw.line(P(1470, 430), P(1575, 560), P(1470, 690), close: true, stroke: 1.2pt, fill: white)

  // 底部标签
  draw.content(P(55, 775), anchor: "center", text(size: 15pt)[图像])
  draw.content(P(400, 775), anchor: "center", text(size: 15pt)[五个卷积层])
  draw.content(P(1195, 785), anchor: "center", text(size: 13pt)[三层全连接层])
  draw.content(P(1470, 775), anchor: "center", text(size: 15pt)[softmax])
})
