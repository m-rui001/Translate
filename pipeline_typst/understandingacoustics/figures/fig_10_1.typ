// 图 10.1 一维声学低通梯形网络：串联电感线圈 + 7 个并联接地电容
#set page(width: 14cm, height: 2.47cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1119
#let H = 197
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

// 椭圆采样点（用于线圈电感环）
#let ell(cx, cy, rx, ry, n: 28) = range(n + 1).map(i => {
  let a = i * 360deg / n
  P(cx + rx * calc.cos(a), cy + ry * calc.sin(a))
})

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let xs = (49, 219, 389, 559, 729, 900, 1069)
  // 节点顶部高度、极板与接地线高度
  let yn = 17
  let yp1 = 81
  let yp2 = 108
  let yg1 = 167
  let yg2 = 178
  let yg3 = 189
  for (i, x) in xs.enumerate() {
    // 节点上引线 + 电容两极板 + 接地线
    draw.line(P(x, yn), P(x, yp1), stroke: 1.1pt + ink)
    draw.line(P(x - 38, yp1), P(x + 38, yp1), stroke: 1.2pt + ink)
    draw.line(P(x - 38, yp2), P(x + 38, yp2), stroke: 1.2pt + ink)
    draw.line(P(x, yp2), P(x, yg1), stroke: 1.1pt + ink)
    // 接地符号（三条递减横线）
    draw.line(P(x - 36, yg1), P(x + 36, yg1), stroke: 1.2pt + ink)
    draw.line(P(x - 24, yg2), P(x + 24, yg2), stroke: 1.2pt + ink)
    draw.line(P(x - 12, yg3), P(x + 12, yg3), stroke: 1.2pt + ink)
    // 节点间串联电感（6 个线圈环）
    if i < xs.len() - 1 {
      let x2 = xs.at(i + 1)
      draw.line(P(x, yn), P(x + 42, yn), stroke: 1.1pt + ink)
      draw.line(P(x2 - 42, yn), P(x2, yn), stroke: 1.1pt + ink)
      for k in range(6) {
        let cx = x + 48 + k * 16.4
        draw.line(..ell(cx, yn, 8.8, 13), stroke: 1.1pt + ink)
      }
    }
  }
})
