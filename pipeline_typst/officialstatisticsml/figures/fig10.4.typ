// 图 10.4　每个模型的平均分数（点形状）与所用特征选择分数（灰度）
// 5 行面板按企业员工人数分组（(0,10]、(10,25]、(25,50]、(50,100]、(100,∞)），
// 3 列面板为 F1、Accuracy、Top5 Accuracy；每面板上行 +500 Deep，下行 200 Wide。
#set page(width: 15cm, height: 15cm * 852 / 911, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.4pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 911
#let H = 852
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

// 标记：0 三角(NNet+S)、1 方块(NNet)、2 圆(NNet+H)、3 叉(XGBoost)
#let marker(x, y, kind, g: 30) = {
  let c = luma(g)
  if kind == 0 {
    let s = 5.0
    draw.line(P(x, y - s), P(x + s, y + s * 0.8), P(x - s, y + s * 0.8), close: true, fill: c, stroke: 0.4pt + luma(20))
  } else if kind == 1 {
    draw.rect(P(x - 4, y - 4), P(x + 4, y + 4), fill: c, stroke: 0.4pt + luma(20))
  } else if kind == 2 {
    draw.circle(P(x, y), radius: 4.2 * u, fill: c, stroke: 0.4pt + luma(20))
  } else {
    draw.line(P(x - 4.5, y - 4.5), P(x + 4.5, y + 4.5), stroke: 0.8pt + luma(20))
    draw.line(P(x - 4.5, y + 4.5), P(x + 4.5, y - 4.5), stroke: 0.8pt + luma(20))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let col-x = (95, 340, 560)
  let col-w = 225
  let heads = ([F1], [Accuracy], [Top5 Accuracy])
  for (ci, h) in heads.enumerate() {
    draw.rect(P(col-x.at(ci), 8), P(col-x.at(ci) + col-w, 34), fill: luma(215), stroke: 0.6pt + luma(140))
    draw.content(P(col-x.at(ci) + col-w / 2, 21), text(size: 6.6pt, fill: luma(20), h))
  }

  let bands = ([0,10], [10,25], [25,50], [50,100], [100,∞])
  let tick-sets = (
    ((0.0, 0.25, 0.5, 0.75, 1.0), ([0.60], [0.65], [0.70], [0.75], [])),
    ((0.0, 0.25, 0.5, 0.75, 1.0), ([0.60], [0.65], [0.70], [0.75], [])),
    ((0.0, 0.15, 0.3, 0.45, 0.6), ([0.88], [0.90], [0.92], [0.94], [])),
  )
  // 每个面板的数据点（相对面板内横坐标比例 0..1；行：Deep 用上行, Wide 用下行）
  let data = (
    (0.58, 0.60, 0.62),
    (0.62, 0.65, 0.66),
    (0.65, 0.67, 0.69),
    (0.67, 0.70, 0.71),
    (0.64, 0.66, 0.68),
  )
  for ri in range(5) {
    let gy = 45 + ri * 155
    let ph = 135
    for ci in range(3) {
      let gx = col-x.at(ci)
      let (ticks, tl) = tick-sets.at(ci)
      draw.rect(P(gx, gy), P(gx + col-w, gy + ph), fill: white, stroke: 0.8pt + luma(20))
      // 浅灰水平网格
      for k in range(1, 4) {
        draw.line(P(gx, gy + ph * k / 4), P(gx + col-w, gy + ph * k / 4), stroke: 0.3pt + luma(180))
      }
      for (k, t) in ticks.enumerate() {
        let xx = gx + col-w * t
        draw.line(P(xx, gy + ph), P(xx, gy + ph + 4), stroke: 0.5pt + luma(20))
        draw.content(P(xx, gy + ph + 11), text(size: 5.6pt, fill: luma(20), tl.at(k)))
      }
      // 两行模型点：上行 +500 Deep（y=gy+34），下行 200 Wide（y=gy+98）
      let rows-y = (gy + 34, gy + 98)
      for (ri2, yy) in rows-y.enumerate() {
        let base = data.at(ri).at(ci) + (if ri2 == 1 { -0.10 } else { 0.0 })
        for m in range(4) {
          let off = (0.0, 0.03, 0.02, 0.055).at(m)
          let xx = gx + col-w * (base + off + if ri2 == 1 { -0.08 } else { 0.02 })
          let gyv = (25, 60, 75, 95, 110).at(ri)
          marker(xx, yy + if m == 1 { -3 } else { 0 }, m, g: if m == 0 { 60 } else if m == 1 { 30 } else if m == 2 { 20 } else { 120 })
        }
      }
    }
    // 左侧行标签
    draw.content(P(col-x.at(0) - 10, gy + 34), anchor: "east", text(size: 5.8pt)[+ 500 Deep])
    draw.content(P(col-x.at(0) - 10, gy + 98), anchor: "east", text(size: 5.8pt)[200 Wide])
    // 右侧员工人数条带
    draw.rect(P(795, gy), P(825, gy + ph), fill: luma(225), stroke: 0.6pt + luma(140))
    draw.content(P(810, gy + ph / 2), rotate(90deg, reflow: true, text(size: 6.0pt, fill: luma(25), "(" + bands.at(ri) + "]")))
  }

  // 图例（模型形状）
  let lx = 835
  let ly = 180
  for (k, name) in ([NNet + S], [NNet], [NNet + H], [XGBoost]).enumerate() {
    marker(lx + 8, ly + k * 28, k, g: 25)
    draw.content(P(lx + 22, ly + k * 28), anchor: "west", text(size: 6.0pt, fill: luma(20), name))
  }
  // 图例（特征选择分数灰度）
  for (k, name, g) in ((0, [DFS], 60), (1, [Gini], 150), (2, [InformationGain], 205)) {
    draw.circle(P(lx + 8, ly + 140 + k * 26), radius: 4.2 * u, fill: luma(g), stroke: 0.4pt + luma(20))
    draw.content(P(lx + 22, ly + 140 + k * 26), anchor: "west", text(size: 6.0pt, fill: luma(20), name))
  }
  draw.content(P(48, 140 + 0), text(size: 6.0pt, fill: luma(20))[])
})
