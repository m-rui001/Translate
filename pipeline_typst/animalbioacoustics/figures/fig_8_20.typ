// 图 8.20 多层前馈神经网络结构：输入层 3 节点、两个隐藏层各 4 节点、输出层 2 节点
#set page(width: 12cm, height: 6.91cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 561
#let H = 323
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 四个层背景色块（圆角矩形用直角近似）
  let layers = (
    (18, 96, 84, 300, rgb("#a8bce0")),   // 输入层
    (160, 60, 252, 312, rgb("#f0b48a")), // 隐藏层1
    (322, 60, 414, 312, rgb("#a8d0a0")), // 隐藏层2
    (466, 118, 548, 294, rgb("#f0dc8a")), // 输出层
  )
  for (x0, y0, x1, y1, col) in layers {
    draw.rect(P(x0, y0), P(x1, y1), fill: col, stroke: none)
  }
  // 节点坐标
  let in-nodes = (152, 198, 244).map(y => (51, y))
  let h1-nodes = (106, 155, 204, 253).map(y => (206, y))
  let h2-nodes = (106, 155, 204, 253).map(y => (368, y))
  let out-nodes = (168, 240).map(y => (507, y))
  // 连接线（全连接）
  for a in in-nodes {
    for b in h1-nodes { draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 1.4pt + ink) }
  }
  for a in h1-nodes {
    for b in h2-nodes { draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 1.4pt + ink) }
  }
  for a in h2-nodes {
    for b in out-nodes { draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 1.4pt + ink) }
  }
  // 节点圆（白底遮住连线）
  for p in in-nodes + h1-nodes + h2-nodes + out-nodes {
    draw.circle(P(p.at(0), p.at(1)), radius: 20 * u, fill: white, stroke: 1.6pt + ink)
  }
  // 文字标注
  draw.content(P(52, 60), anchor: "center", text(size: 12pt, fill: ink)[输入层])
  draw.content(P(120, 66), anchor: "center", text(size: 12pt, fill: ink)[隐藏])
  draw.content(P(130, 88), anchor: "center", text(size: 12pt, fill: ink)[层])
  draw.content(P(508, 92), anchor: "center", text(size: 12pt, fill: ink)[输出层])
  // 隐藏层上方花括号（折线近似）
  draw.line(P(110, 92), P(160, 66), P(322, 66), P(414, 66), P(464, 92), stroke: 3pt + ink)
})
