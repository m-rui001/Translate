// 图 10.3　神经网络 / XGBoost 在不同特征选择分数下的总体性能（小提琴图）
// 3 列面板：F1、Accuracy、Top5 Accuracy；3 行条带：DPS、Gini、InformationGain；
// 每个面板内上行为 +500 Deep，下行为 200 Wide；图例以纹理区分 NNet、NNet+S、NNet+H、XGBoost。
#set page(width: 15cm, height: 15cm * 835 / 1060, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.4pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1060
#let H = 835
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

// 标准小提琴轮廓（t 从上到下，w 为半宽比例）
#let lens = ((0.0, 0.0), (0.12, 0.45), (0.28, 0.85), (0.45, 1.0), (0.62, 0.8), (0.8, 0.45), (1.0, 0.0))
#let viol(cx, cy, w, h, pat: 0) = {
  let pts = ()
  for (t, f) in lens { pts.push(P(cx + w * f, cy - h / 2 + h * t)) }
  for (t, f) in lens.rev() { pts.push(P(cx - w * f, cy - h / 2 + h * t)) }
  draw.line(..pts, close: true, fill: luma(225), stroke: 0.6pt + luma(30))
  // 纹理示意：0 斜线、1 交叉、2 点、3 浅底色
  if pat == 0 {
    for k in range(5) {
      let dx = -w * 0.55 + k * w * 0.28
      draw.line(P(cx + dx, cy - h * 0.28), P(cx + dx + w * 0.32, cy + h * 0.28), stroke: 0.4pt + luma(60))
    }
  } else if pat == 1 {
    for k in range(4) {
      let dx = -w * 0.5 + k * w * 0.32
      draw.line(P(cx + dx, cy - h * 0.26), P(cx + dx + w * 0.26, cy + h * 0.26), stroke: 0.4pt + luma(60))
      draw.line(P(cx + dx, cy + h * 0.26), P(cx + dx + w * 0.26, cy - h * 0.26), stroke: 0.4pt + luma(60))
    }
  } else if pat == 2 {
    for k in range(3) {
      for j in range(2) {
        draw.circle(P(cx - w * 0.32 + k * w * 0.3, cy - h * 0.12 + j * h * 0.22), radius: 2.0 * u, fill: luma(120), stroke: none)
      }
    }
  }
}

// 面板边框 + 横轴刻度
#let panel(x1, y1, x2, y2, ticks, ticklabels, showlabels: false) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: 0.8pt + luma(20))
  for (k, t) in ticks.enumerate() {
    let xx = x1 + (x2 - x1) * t
    draw.line(P(xx, y2), P(xx, y2 + 4), stroke: 0.5pt + luma(20))
    if showlabels {
      draw.content(P(xx, y2 + 12), text(size: 6.0pt, fill: luma(20), ticklabels.at(k)))
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 列标题
  let col-x = (50, 330, 610)
  let heads = ([F1], [Accuracy], [Top5 Accuracy])
  for (ci, h) in heads.enumerate() {
    draw.rect(P(col-x.at(ci), 12), P(col-x.at(ci) + 245, 38), fill: luma(215), stroke: 0.6pt + luma(140))
    draw.content(P(col-x.at(ci) + 122, 25), text(size: 6.6pt, fill: luma(20), h))
  }

  // 行条带标签
  let bands = ([DFS], [Gini], [InformationGain])
  for (ri, b) in bands.enumerate() {
    let gy = 45 + ri * 255
    draw.rect(P(865, gy), P(898, gy + 235), fill: luma(220), stroke: 0.6pt + luma(140))
    draw.content(P(881, gy + 117), rotate(-90deg, reflow: true, text(size: 6.4pt, fill: luma(20), b)))
  }

  // 9 个面板
  let tick-sets = (
    ((0.0, 0.33, 0.67, 1.0), ([0.66], [0.68], [0.70], [0.72])),
    ((0.0, 0.33, 0.67, 1.0), ([0.68], [0.70], [0.72], [0.74])),
    ((0.0, 0.25, 0.5, 0.75, 1.0), ([0.91], [0.92], [0.93], [0.94], [0.95])),
  )
  // 每个面板内 4 条小提琴：(中心 y 偏移, 半宽, 高度, 纹理)
  let rowv = ((58, 58, 28), (104, 48, 24), (152, 54, 28), (196, 60, 28))
  // 逐列代表性分布（宽度变化）
  for ri in range(3) {
    let gy = 45 + ri * 255
    for ci in range(3) {
      let gx = col-x.at(ci)
      let (ticks, tl) = tick-sets.at(ci)
      panel(gx, gy, gx + 245, gy + 235, ticks, tl, showlabels: ri == 2)
      // y 标签
      if ci == 0 {
        draw.content(P(gx - 8, gy + 58), anchor: "east", text(size: 5.6pt)[+500 Deep])
        draw.content(P(gx - 8, gy + 108), anchor: "east", text(size: 5.6pt)[+500 Deep])
        draw.content(P(gx - 8, gy + 160), anchor: "east", text(size: 5.6pt)[200 Wide])
        draw.content(P(gx - 8, gy + 205), anchor: "east", text(size: 5.6pt)[200 Wide])
      }
      // 四个模型的小提琴（沿横轴略有位移，模拟真实分布中心）
      let shape-w = (34, 48, 30, 52)
      let centers = (0.42, 0.45, 0.47, 0.50)
      for (vi, (dy, w, h)) in rowv.enumerate() {
        let wob = ((0, 3, -2, 4), (2, -3, 3, -2), (-3, 2, -4, 3)).at(ri).at(ci)
        let cx = gx + 245 * (centers.at(calc.rem(vi + ci, 4))) + wob
        viol(cx, gy + dy, w * (0.9 + 0.06 * calc.rem(ci + vi, 3)), h, pat: vi)
      }
    }
  }

  // 图例（右侧独立区域，避免遮挡条带与裁切）
  let lx = 912
  let ly = 300
  let legend = ((0, [NNet + S], 1), (1, [NNet], 0), (2, [NNet + H], 2), (3, [XGBoost], 3))
  for (k, name, pat) in legend {
    let yy = ly + k * 48
    draw.rect(P(lx, yy), P(lx + 44, yy + 38), fill: luma(235), stroke: 0.5pt + luma(40))
    if pat == 0 { for j in range(4) { draw.line(P(lx + 2, yy + 6 + j * 8), P(lx + 42, yy + 14 + j * 8), stroke: 0.4pt + luma(60)) } }
    if pat == 1 { for j in range(4) { draw.line(P(lx + 2, yy + 6 + j * 8), P(lx + 42, yy + 14 + j * 8), stroke: 0.4pt + luma(60)); draw.line(P(lx + 2, yy + 36 - j * 8), P(lx + 42, yy + 28 - j * 8), stroke: 0.4pt + luma(60)) } }
    if pat == 2 { for j in range(3) { for i in range(4) { draw.circle(P(lx + 8 + i * 9, yy + 10 + j * 9), radius: 2.2 * u, fill: luma(110), stroke: none) } } }
    draw.content(P(lx + 53, yy + 19), anchor: "west", text(size: 6.4pt, fill: luma(20), name))
  }
})
