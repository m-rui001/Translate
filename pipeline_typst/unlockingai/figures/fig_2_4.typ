// =====================================================================
// 图 2.4  时间卷积网络（TCN）：多层空洞因果卷积
// 原图：fig_2_4.png（365×250 px）。按像素坐标手绘节点与箭头。
// 拓扑：8 列 × 4 行节点；顶行蓝色（输出），底行橙色（输入），中间白色。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 10
#let u = W / 365
#let H = 250
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")

#canvas({
  draw.rect(P(0, 0), P(365, 250), fill: white, stroke: none)
  let xs = (30, 74, 118, 162, 206, 250, 294, 338)
  let ys = (28, 82, 136, 190)
  // 节点：圆角小方块
  for (r, y) in ys.enumerate() {
    for (c, x) in xs.enumerate() {
      let fill = if r == 0 { rgb("#9ec5e8") } else if r == 3 { rgb("#f0a060") } else { white }
      draw.rect(P(x - 14, y - 14), P(x + 14, y + 14), fill: fill, stroke: 0.6pt + luma(80), radius: 2pt)
    }
  }
  // 顶部与底部波浪（感受野/输入输出符号）
  draw.content(P(150, 10), text(size: 8pt)[$y_T$], anchor: "center")
  draw.content(P(28, 218), text(size: 8pt)[$x_1$], anchor: "center")
  // 箭头：从输入层底行向上逐层传递（空洞因果卷积：跨度 1,2,4）
  let arr(x1, y1, x2, y2, col: luma(70)) = {
    draw.line(P(x1, y1), P(x2, y2), stroke: 0.55pt + col, mark: (end: ">", fill: col, scale: 0.35))
  }
  // 相邻层连接：每层节点连向上一层的相邻/跨步节点（示意性因果卷积）
  let conn(rb, rt, span) = {
    for c in range(8) {
      let x = xs.at(c)
      let targets = ()
      if c - span >= 0 { targets += (c - span,) }
      if c + span <= 7 { targets += (c + span,) }
      for t in targets {
        arr(x, ys.at(rb) - 14, xs.at(t), ys.at(rt) + 14)
      }
    }
  }
  // 底行→第三行（span=1），第三行→第二行（span=2），第二行→顶行（span=4）
  conn(3, 2, 1)
  conn(2, 1, 2)
  conn(1, 0, 4)
})
