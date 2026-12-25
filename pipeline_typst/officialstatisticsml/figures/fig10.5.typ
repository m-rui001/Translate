// 图 10.5　不同模型设定（线型与点形状）和特征选择分数（灰度）下，
// 给定平均分类案例数的平均准确率。上下面板分别对应 200 Wide 与 200 Wide + 500 Deep。
#set page(width: 15cm, height: 15cm * 852 / 1188, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.4pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1188
#let H = 852
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#let marker(x, y, kind) = {
  if kind == "dot" { draw.circle(P(x, y), radius: 2.6 * u, fill: luma(30), stroke: none) }
  else if kind == "square" { draw.rect(P(x - 2.5, y - 2.5), P(x + 2.5, y + 2.5), fill: luma(30), stroke: none) }
  else if kind == "cross" {
    draw.line(P(x - 3.5, y - 3.5), P(x + 3.5, y + 3.5), stroke: 0.8pt + luma(30))
    draw.line(P(x - 3.5, y + 3.5), P(x + 3.5, y - 3.5), stroke: 0.8pt + luma(30))
  } else if kind == "tri" {
    draw.line(P(x, y - 4), P(x + 4, y + 3), P(x - 4, y + 3), close: true, fill: luma(30), stroke: none)
  }
}


// 折线 + 可选点标记
#let curve(pts, stroke: 0.9pt + luma(30), dash: none, mark: none) = {
  for i in range(1, pts.len()) {
    draw.line(P(..pts.at(i - 1)), P(..pts.at(i)), stroke: stroke, ..if dash != none { (dash: dash) } else { (:) })
  }
  if mark != none {
    for p in pts {
      marker(p.at(0), p.at(1), mark)
    }
  }
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 上下面板几何：x 0..45% 映射到 115..745；y 85..100 映射到面板高度
  let x0 = 115
  let x1 = 745
  let panels = ((y0: 30, y1: 355, label: "200 Wide", strip: "200 Wide"), (y0: 390, y1: 790, label: "200 Wide + 500 Deep", strip: "200 Wide + 500 Deep"))
  for (pi, pn) in panels.enumerate() {
    let (py0, py1) = (pn.y0, pn.y1)
    let ph = py1 - py0
    // 灰色面板背景与网格
    draw.rect(P(x0, py0), P(x1, py1), fill: rgb("#f2f2f2"), stroke: none)
    for k in range(0, 4) {
      let yy = py0 + ph * k / 3
      draw.line(P(x0, yy), P(x1, yy), stroke: 0.4pt + luma(200))
      draw.content(P(x0 - 8, yy), anchor: "east", text(size: 6.0pt, fill: luma(30))[#(100 - k * 5)%])
    }
    for k in range(0, 10) {
      let xx = x0 + (x1 - x0) * k / 9
      draw.line(P(xx, py0), P(xx, py1), stroke: 0.4pt + luma(200))
    }
    // 右侧条带
    draw.rect(P(x1, py0), P(x1 + 55, py1), fill: luma(225), stroke: 0.6pt + luma(120))
    draw.content(P(x1 + 28, (py0 + py1) / 2), rotate(90deg, reflow: true, text(size: 6.4pt, fill: luma(25), pn.strip)))
    // 横轴刻度
    for k in range(5) {
      let xx = x0 + (x1 - x0) * k / 4
      draw.content(P(xx, py1 + 14), text(size: 6.0pt, fill: luma(25))[#(k * 11)%])
    }
    // 生成近似曲线：4 条模型 × 3 种灰度特征选择 = 12 条，整体随 x 递减
    let bases = (
      (99.0, 97.5, 96.5, 95.0, 93.5, 91.5, 89.5),
      (98.0, 96.8, 95.6, 94.0, 92.6, 90.5, 88.5),
      (99.5, 98.2, 97.2, 95.6, 94.4, 92.4, 90.4),
      (96.5, 96.8, 95.2, 93.8, 91.8, 89.2, 87.0),
    )
    let spans = ((0.0, 0.0), (1.5, -3.0), (2.5, -5.0))
    for (mi, base) in bases.enumerate() {
      for (si, (off, endd)) in spans.enumerate() {
        let pts = ()
        for (k, v) in base.enumerate() {
          let xv = k / 6 * 0.46
          let val = v - off * (k / 6) + endd * (k /6) * (k / 6) * 0.0
          let yy = py1 - (val - 85) / 15 * ph
          pts.push((x0 + (x1 - x0) * xv / 0.46, yy))
        }
        let g = (30, 90, 160).at(si)
        let marks = ("dot", "square", "cross", "dot")
        curve(pts, stroke: 0.9pt + luma(g), mark: if si == 0 { marks.at(mi) } else { none })
      }
    }
  }
  // 横轴总标签
  draw.content(P((x0 + x1) / 2, 825), text(size: 6.6pt, fill: luma(20))[Average cases classified])

  // 图例
  let lx = 835
  let ly = 190
  let names = ([NNet + Selected Links], [NNet], [NNet + Hierarchy], [XGBoost])
  let kinds = ("dot", "square", "tri", "cross")
  for (k, name) in names.enumerate() {
    let yy = ly + k * 32
    curve(((lx, yy), (lx + 45, yy)), stroke: 0.9pt + luma(25), mark: kinds.at(k))
    draw.content(P(lx + 55, yy), anchor: "west", text(size: 6.2pt, fill: luma(20), name))
  }
  for (k, name, g) in ((0, [DFS], 30), (1, [Gini], 120), (2, [InformationGain], 190)) {
    let yy = ly + 150 + k * 30
    curve(((lx, yy), (lx + 45, yy)), stroke: 0.9pt + luma(g), mark: "dot")
    draw.content(P(lx + 55, yy), anchor: "west", text(size: 6.2pt, fill: luma(20), name))
  }
})
