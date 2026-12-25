// 图 3.2　先进子抽样置信区间方法的覆盖率（三种重采样设计三面板）
// 水平黑线为目标置信水平；实线/虚线分别表示 Expected Risk 与 Risk，颜色表示模型类别；
// 底部条形表示相应置信区间的中位宽度（仅作方法间比较）。
#set page(width: 15cm, height: 15cm * 742 / 1379, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.4pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1379
#let H = 742
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let x0 = 80
  let y0 = 55
  let y1 = 370
  let ymax = 1.0
  let ymin = 0.75
  let Y(v) = y1 - (v - ymin) / (ymax - ymin) * (y1 - y0)
  let heads = ([5-fold cross validation], [Holdout with 2:1 split], [Holdout with 9:1 split])
  let pw = 420
  let blue = rgb("#2b2b7a")
  let orange = rgb("#e08a2e")

  // 三个面板
  for ci in range(3) {
    let px = x0 + ci * (pw + 12)
    draw.rect(P(px, y0), P(px + pw, y1), fill: white, stroke: 0.6pt + luma(120))
    // 面板标题条
    draw.rect(P(px, 20), P(px + pw, 50), fill: luma(215), stroke: 0.6pt + luma(120))
    draw.content(P(px + pw / 2, 35), text(size: 7.6pt, fill: luma(25), heads.at(ci)))
    // 网格与刻度
    let ylabs = ("0.75", "0.8", "0.85", "0.9", "0.95", "1.0")
    for k in range(0, 6) {
      let v = 0.75 + k * 0.05
      let yy = Y(v)
      draw.line(P(px, yy), P(px + pw, yy), stroke: 0.3pt + luma(205))
      if ci == 0 { draw.content(P(px - 8, yy), anchor: "east", text(size: 7.0pt, fill: luma(25))[#(ylabs.at(k))]) }
    }
    for k in range(0, 5) {
      let xx = px + pw * k / 4
      draw.line(P(xx, y0), P(xx, y1), stroke: 0.3pt + luma(215))
      draw.content(P(xx, y1 + 14), text(size: 6.4pt, fill: luma(25))[#(k * 2500)])
    }
    // 目标置信水平
    draw.line(P(px, Y(0.92)), P(px + pw, Y(0.92)), stroke: 0.8pt + luma(15))
    // 折线数据：x 比例 0..1 对应 1000..10000（4 个点）
    let xs = (0.0, 0.22, 0.5, 0.78, 1.0)
    // 面板 0：RF 实线下降，虚线更低；橙线平缓
    let rf-s = ((0.930, 0.900, 0.862, 0.820, 0.785), (0.910, 0.888, 0.858, 0.820, 0.770), (0.905, 0.912, 0.925, 0.932, 0.936)).at(ci)
    let rf-d = ((0.928, 0.882, 0.835, 0.798, 0.764), (0.905, 0.862, 0.820, 0.783, 0.752), (0.900, 0.895, 0.918, 0.925, 0.928)).at(ci)
    let rg-s = ((0.932, 0.935, 0.940, 0.938, 0.937), (0.918, 0.930, 0.938, 0.940, 0.940), (0.880, 0.905, 0.922, 0.934, 0.936)).at(ci)
    let rg-d = ((0.930, 0.936, 0.942, 0.940, 0.938), (0.915, 0.922, 0.930, 0.932, 0.932), (0.878, 0.902, 0.920, 0.930, 0.932)).at(ci)
    for (arr, col, dash) in ((rf-s, blue, none), (rf-d, blue, ("dot", 3pt)), (rg-s, orange, none), (rg-d, orange, ("dot", 3pt))) {
      for i in range(1, 5) {
        let a = P(px + pw * xs.at(i - 1), Y(arr.at(i - 1)))
        let b = P(px + pw * xs.at(i), Y(arr.at(i)))
        if dash != none { draw.line(a, b, stroke: 0.9pt + col, dash: (3pt, 2pt)) }
        else { draw.line(a, b, stroke: 0.9pt + col) }
      }
    }
    // 底部中位宽度条形（蓝/橙成对）
    let by = y1
    let bars = (
      ((0.06, 0.55, 0.14), (0.06, 0.50, 0.13)),
      ((0.06, 0.50, 0.14), (0.06, 0.47, 0.13)),
      ((0.06, 0.45, 0.14), (0.06, 0.42, 0.13)),
    ).at(ci)
    for (bi, vals) in bars.enumerate() {
      for (j, v) in vals.enumerate() {
        let bx = px + 26 + bi * 150 + j * 13
        let bh = 155 * v
        draw.rect(P(bx, by - bh), P(bx + 9, by), fill: if bi == 0 { blue } else { orange }, stroke: none)
      }
    }
  }

  // 纵轴标题、横轴标题
  draw.content(P(30, (y0 + y1) / 2), rotate(-90deg, reflow: true, text(size: 8.6pt, fill: luma(20))[Average coverage]))
  draw.content(P(680, 410), text(size: 8.6pt, fill: luma(20))[Data size])

  // 图例
  draw.content(P(170, 452), anchor: "west", text(size: 7.2pt, fill: luma(25))[Model-class])
  draw.line(P(285, 452), P(320, 452), stroke: 1.0pt + blue)
  draw.content(P(326, 452), anchor: "west", text(size: 7.2pt, fill: luma(25))[Random Forest])
  draw.line(P(480, 452), P(515, 452), stroke: 1.0pt + orange)
  draw.content(P(521, 452), anchor: "west", text(size: 7.2pt, fill: luma(25))[Ridge-penalized Linear or Logistic regression])
  draw.content(P(300, 496), anchor: "west", text(size: 7.2pt, fill: luma(25))[Coverage of])
  draw.line(P(455, 496), P(490, 496), stroke: 1.0pt + luma(20))
  draw.content(P(496, 496), anchor: "west", text(size: 7.2pt, fill: luma(25))[Expected Risk])
  draw.line(P(600, 496), P(635, 496), stroke: 1.0pt + luma(20), dash: (4pt, 2pt))
  draw.content(P(641, 496), anchor: "west", text(size: 7.2pt, fill: luma(25))[Risk])
  draw.line(P(700, 496), P(735, 496), stroke: 1.0pt + luma(20), dash: (1pt, 2pt))
  draw.content(P(741, 496), anchor: "west", text(size: 7.2pt, fill: luma(25))[formal target quantity])
})
