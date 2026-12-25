// 图 4.4：区域 R 中两圆 S_i 与 S_{i+1} 的关系（左）及其在网格中的离散示意（右）
#set page(width: 15cm, height: 5.9cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1348.0
#let PH = 530.0
#let u = 15cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 左图：区域、S_{i+1}、S_i ----------
  // 区域 R 的边界（粗折线 + 圆弧近似）
  draw.line(P(150, 200), P(150, 500), P(330, 500), stroke: 2.2pt)
  draw.line(P(150, 200), P(330, 20), stroke: 2.2pt)
  draw.bezier(P(330, 20), P(430, 90), P(420, 210), P(330, 260), stroke: 2.2pt)
  draw.bezier(P(330, 260), P(340, 380), P(420, 480), P(330, 500), stroke: 2.2pt)

  // 外圆 S_{i+1} 与内圆（灰色填充）S_i
  draw.circle(P(285, 265), radius: 175 * u, stroke: 1.0pt)
  draw.circle(P(300, 250), radius: 95 * u, stroke: 1.0pt, fill: rgb("#c8c8c8"))

  // 标签
  draw.content(P(105, 265), anchor: "center", text(size: 12pt)[$S_(i+1)$])
  draw.content(P(400, 250), anchor: "center", text(size: 12pt)[$S_i$])
  draw.line(P(360, 235), P(420, 235), stroke: 0.9pt, mark: (end: "stealth", fill: black, scale: 0.6))
  draw.content(P(490, 460), anchor: "center", text(size: 13pt)[$R$])

  // ---------- 右图：离散网格上的同一结构 ----------
  // 网格线
  for i in range(31) {
    draw.line(P(680 + i * 20, 20), P(680 + i * 20, 505), stroke: (paint: rgb("#888888"), thickness: 0.45pt))
  }
  for j in range(25) {
    draw.line(P(680, 20 + j * 20), P(1280, 20 + j * 20), stroke: (paint: rgb("#888888"), thickness: 0.45pt))
  }
  // 粗轮廓（与左图对应的离散形状）
  draw.line(P(760, 170), P(760, 460), P(950, 460), stroke: 2.2pt)
  draw.line(P(760, 170), P(950, 40), stroke: 2.2pt)
  draw.bezier(P(950, 40), P(1050, 100), P(1050, 200), P(950, 250), stroke: 2.2pt)
  draw.bezier(P(950, 250), P(950, 380), P(1030, 470), P(950, 460), stroke: 2.2pt)
  // 圆与灰色圆
  draw.circle(P(900, 290), radius: 175 * u, stroke: 1.0pt)
  draw.circle(P(895, 285), radius: 105 * u, stroke: 1.0pt, fill: rgb("#c8c8c8"))
})
