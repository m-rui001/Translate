// 图 10.6　基于类别距离的评估指标总体结果（小提琴图）
// 2 列面板：F1 micro Class Distance、Accuracy Class Distance；
// 3 行条带：DFS、Gini、InformationGain；每个面板含 4 个模型分布（+500 Deep 与 200 Wide）。
#set page(width: 15cm, height: 15cm * 852 / 1196, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.4pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1196
#let H = 852
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#let lens = ((0.0, 0.0), (0.12, 0.5), (0.3, 0.9), (0.48, 1.0), (0.66, 0.75), (0.84, 0.4), (1.0, 0.0))
#let viol(cx, cy, w, h, pat) = {
  let pts = ()
  for (t, f) in lens { pts.push(P(cx + w * f, cy - h / 2 + h * t)) }
  for (t, f) in lens.rev() { pts.push(P(cx - w * f, cy - h / 2 + h * t)) }
  draw.line(..pts, close: true, fill: luma(232), stroke: 0.6pt + luma(25))
  if pat == 0 { for k in range(5) { let dx = -w * 0.5 + k * w * 0.26; draw.line(P(cx + dx, cy - h * 0.25), P(cx + dx + w * 0.28, cy + h * 0.25), stroke: 0.4pt + luma(70)) } }
  else if pat == 1 { for k in range(4) { let dx = -w * 0.5 + k * w * 0.3; draw.line(P(cx + dx, cy - h * 0.25), P(cx + dx + w * 0.25, cy + h * 0.25), stroke: 0.4pt + luma(70)); draw.line(P(cx + dx, cy + h * 0.25), P(cx + dx + w * 0.25, cy - h * 0.25), stroke: 0.4pt + luma(70)) } }
  else if pat == 2 { for k in range(3) { for j in range(2) { draw.circle(P(cx - w * 0.3 + k * w * 0.3, cy - h * 0.1 + j * h * 0.2), radius: 2.0 * u, fill: luma(110), stroke: none) } } }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let col-x = (105, 465)
  let col-w = 320
  let heads = ([F1 micro Class Distance], [Accuracy Class Distance])
  for (ci, h) in heads.enumerate() {
    draw.rect(P(col-x.at(ci), 15), P(col-x.at(ci) + col-w, 45), fill: luma(215), stroke: 0.6pt + luma(140))
    draw.content(P(col-x.at(ci) + col-w / 2, 30), text(size: 7.0pt, fill: luma(20), h))
  }
  // 左侧总轴标签
  draw.content(P(22, 430), rotate(-90deg, reflow: true, text(size: 7.0pt, fill: luma(20))[Data Input]))

  let bands = ([DFS], [Gini], [InformationGain])
  let tick-sets = (
    ((0.0, 0.25, 0.5, 0.75, 1.0), ([0.350], [0.375], [0.400], [0.425], [0.450])),
    ((0.0, 0.25, 0.5, 0.75, 1.0), ([0.48], [0.50], [0.52], [0.54], [])),
  )
  // 每组内 4 条小提琴的 y 偏移与半宽/高度
  let rows = ((42, 62, 22), (84, 48, 20), (136, 58, 24), (178, 68, 24))

  for ri in range(3) {
    let gy = 60 + ri * 255
    for ci in range(2) {
      let gx = col-x.at(ci)
      let (ticks, tl) = tick-sets.at(ci)
      draw.rect(P(gx, gy), P(gx + col-w, gy + 225), fill: white, stroke: 0.8pt + luma(20))
      // 浅色水平网格
      for k in range(1, 4) { draw.line(P(gx, gy + 225 * k / 4), P(gx + col-w, gy + 225 * k / 4), stroke: 0.3pt + luma(185)) }
      for (k, t) in ticks.enumerate() {
        let xx = gx + col-w * t
        draw.line(P(xx, gy + 225), P(xx, gy + 229), stroke: 0.5pt + luma(20))
        draw.content(P(xx, gy + 238), text(size: 6.2pt, fill: luma(20), tl.at(k)))
      }
      // 每个面板 4 个小提琴（DFS 模型：上两 +500 Deep，下两 200 Wide）
      let centers = ((0.42, 0.44, 0.46, 0.48), (0.45, 0.44, 0.47, 0.46), (0.44, 0.46, 0.48, 0.50))
      for (vi, (dy, w, h)) in rows.enumerate() {
        let cx = gx + col-w * centers.at(ri).at(ci) + (vi * 14 - 21)
        viol(cx, gy + dy, w * (0.9 + 0.08 * calc.rem(vi + ci, 3)), h, calc.rem(vi, 3))
      }
    }
    // 行标签
    draw.content(P(col-x.at(0) - 10, gy + 42), anchor: "east", text(size: 6.0pt)[200 Wide + 500 Deep])
    draw.content(P(col-x.at(0) - 10, gy + 86), anchor: "east", text(size: 6.0pt)[200 Wide + 500 Deep])
    draw.content(P(col-x.at(0) - 10, gy + 138), anchor: "east", text(size: 6.0pt)[200 Wide])
    draw.content(P(col-x.at(0) - 10, gy + 180), anchor: "east", text(size: 6.0pt)[200 Wide])
    // 右侧条带
    draw.rect(P(815, gy), P(848, gy + 225), fill: luma(222), stroke: 0.6pt + luma(140))
    draw.content(P(831, gy + 112), rotate(-90deg, reflow: true, text(size: 6.8pt, fill: luma(20), bands.at(ri))))
  }

  // 图例
  let lx = 862
  let ly = 300
  for (k, name, pat) in ((0, [NNet + Selected Links], 0), (1, [NNet], 0), (2, [NNet + Hierarchy], 2), (3, [XGBoost], 3)) {
    let yy = ly + k * 46
    draw.rect(P(lx, yy), P(lx + 42, yy + 36), fill: luma(235), stroke: 0.5pt + luma(40))
    if pat == 0 { for j in range(4) { draw.line(P(lx + 2, yy + 6 + j * 8), P(lx + 40, yy + 14 + j * 8), stroke: 0.4pt + luma(60)) } }
    if pat == 2 { for j in range(3) { for i in range(4) { draw.circle(P(lx + 8 + i * 9, yy + 10 + j * 8), radius: 2.2 * u, fill: luma(110), stroke: none) } } }
    draw.content(P(lx + 50, yy + 18), anchor: "west", text(size: 6.4pt, fill: luma(20), name))
  }
  draw.content(P((col-x.at(0) + 795) / 2, 828), text(size: 6.8pt, fill: luma(20))[Score])
})
