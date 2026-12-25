// 图 10.19：单输入、单隐层单神经元、单输出的简单人工神经网络
#import "../fig_common.typ": *
#let W = 920
#let H = 363
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 水平连接线
  draw.line(P(0, 300), P(920, 300), stroke: (paint: black, thickness: 1.4pt))
  poly(P, ((902, 288), (920, 300), (902, 312)), fill: black, stroke: none, close: true)
  draw.content(P(8, 312), text(size: 15pt, style: "italic", "x"), anchor: "west", padding: 0pt)
  // 三个椭圆节点
  let node(x, y, lab) = {
    draw.circle(P(x, y), radius: (28 * u, 22 * u), fill: white, stroke: black, w: 1.4pt)
    if lab != "" { draw.content(P(x, y - 4), text(size: 14pt, lab), anchor: "center", padding: 0pt) }
  }
  node(212, 300, "")
  node(440, 300, "")
  node(668, 300, "v")
  draw.content(P(732, 292), text(size: 15pt, style: "italic", "v"), anchor: "west", padding: 0pt)
  // 偏置节点（蓝色 1）
  draw.circle(P(350, 26), radius: (30 * u, 22 * u), fill: white, stroke: rgb("#1f3f9a"), w: 1.6pt)
  draw.content(P(350, 24), text(size: 16pt, fill: rgb("#1f3f9a"), "1"), anchor: "center", padding: 0pt)
  draw.line(P(360, 46), P(442, 280), stroke: (paint: rgb("#1f3f9a"), thickness: 1.6pt))
  poly(P, ((436, 268), (445, 285), (430, 280)), fill: rgb("#1f3f9a"), stroke: none, close: true)
  draw.circle(P(580, 26), radius: (30 * u, 22 * u), fill: white, stroke: rgb("#1f3f9a"), w: 1.6pt)
  draw.content(P(580, 24), text(size: 16pt, fill: rgb("#1f3f9a"), "1"), anchor: "center", padding: 0pt)
  draw.line(P(590, 46), P(672, 280), stroke: (paint: rgb("#1f3f9a"), thickness: 1.6pt))
  poly(P, ((666, 268), (675, 285), (660, 280)), fill: rgb("#1f3f9a"), stroke: none, close: true)
})
