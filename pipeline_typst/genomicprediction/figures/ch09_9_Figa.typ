// 图（ch09_9_Figa）：二维输入经 φ 映射到十维特征空间
#import "../fig_common.typ": *
#let W = 920
#let H = 406
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(460, 28), [x_1, x_2], anchor: "center", padding: 0pt)
  // 蓝色粗向下箭头
  poly(P, ((420, 68), (500, 68), (500, 148), (535, 148), (460, 240), (385, 148), (420, 148)), fill: rgb("#5b9bd5"), stroke: rgb("#2e75b6"), w: 1.6pt, close: true)
  draw.content(P(650, 130), [→ φ(x)], anchor: "center", padding: 0pt)
  draw.content(P(460, 300), "十维空间", anchor: "center", padding: 0pt)
  // 底部十维特征项
  let terms = ("1", "x_1", "x_2", "x_1^2", "x_2^2", "x_1 x_2", "x_1^3", "x_2^3", "x_1 x_2^2", "x_1^2 x_2")
  for (i, t) in terms.enumerate() {
    draw.content(P(46 + i * 92, 368), t, anchor: "center", padding: 0pt)
  }
})
