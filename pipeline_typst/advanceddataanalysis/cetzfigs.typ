// CeTZ 重绘的关键示意图（中文标签；依据原书图注与图示重绘）
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#2b2b2b")
#let blue = rgb("#2471a3")
#let red = rgb("#c0392b")
#let soft = luma(110)

// 矩形节点（带文字）
#let box(x, y, w, h, body, fill: white, stroke-col: ink) = {
  draw.rect((x - w / 2, y - h / 2), (x + w / 2, y + h / 2),
    fill: fill, stroke: (paint: stroke-col, thickness: 0.8pt), radius: 0.06)
  draw.content((x, y), text(size: 8.2pt, fill: ink, body), anchor: "center")
}
// 圆形节点
#let circ(x, y, r, body, fill: white, stroke-col: ink) = {
  draw.circle((x, y), radius: r, fill: fill, stroke: (paint: stroke-col, thickness: 0.8pt))
  draw.content((x, y), text(size: 8.2pt, fill: ink, body), anchor: "center")
}
// 带箭头的边
#let arr(a, b, col: ink, dashed: false, trim: 0.0) = {
  let (dx, dy) = (b.at(0) - a.at(0), b.at(1) - a.at(1))
  let d = calc.sqrt(dx * dx + dy * dy)
  let u = (a.at(0) + dx / d * trim, a.at(1) + dy / d * trim)
  let v = (b.at(0) - dx / d * trim, b.at(1) - dy / d * trim)
  let st = if dashed { (paint: col, thickness: 0.8pt, dash: "dashed") } else { (paint: col, thickness: 0.8pt) }
  draw.line(u, v, stroke: st, mark: (end: "stealth", scale: 0.45, fill: col))
}

// ---------- 图 6.1：基于模型的 Bootstrap 示意 ----------
#let fig-6-1() = canvas(length: 1.5cm, {
  box(0, 1.05, 2.0, 0.62, [原始数据], fill: rgb("#eef3f8"))
  box(0, 0.0, 2.2, 0.62, [拟合模型], fill: rgb("#f7f2e8"))
  box(0, -1.05, 2.0, 0.62, [模拟数据], fill: rgb("#eef6ee"))
  arr((0, 0.74), (0, 0.31), col: blue)
  arr((0, -0.31), (0, -0.74), col: blue)
  // 左侧注记：模拟数据被视作新样本
  draw.content((-1.75, -1.05), text(size: 7.8pt, fill: soft)[视为“新”样本], anchor: "center")
  draw.line((-0.95, -1.05), (-1.28, -1.05), stroke: (paint: soft, thickness: 0.6pt, dash: "dotted"))
})

// ---------- 图 6.3：重抽样 Bootstrap 示意 ----------
#let fig-6-3() = canvas(length: 1.5cm, {
  box(0, 1.05, 2.0, 0.62, [原始数据], fill: rgb("#eef3f8"))
  box(0, 0.0, 2.4, 0.62, [有放回重抽样], fill: rgb("#f7f2e8"))
  box(0, -1.05, 2.2, 0.62, [重抽样数据], fill: rgb("#eef6ee"))
  arr((0, 0.74), (0, 0.31), col: red)
  arr((0, -0.31), (0, -0.74), col: red)
  // 右侧环形箭头表示反复抽样
  draw.line((1.45, 0.15), (1.85, 0.0), stroke: (paint: red, thickness: 0.7pt, dash: "dashed"))
  draw.line((1.85, 0.0), (1.75, -0.35), stroke: (paint: red, thickness: 0.7pt, dash: "dashed"))
  draw.line((1.75, -0.35), (1.45, -0.15), stroke: (paint: red, thickness: 0.7pt, dash: "dashed"), mark: (end: "stealth", scale: 0.4))
  draw.content((1.95, -0.25), text(size: 7.6pt, fill: soft)[重复 B 次], anchor: "west")
})

// ---------- 图 16.1：因子模型的图模型 ----------
#let fig-16-1() = canvas(length: 1.5cm, {
  // 潜在因子
  circ(-0.9, 1.15, 0.34, [$F_1$], fill: rgb("#eef3f8"))
  circ(0.9, 1.15, 0.34, [$F_2$], fill: rgb("#eef3f8"))
  // 观测变量
  let xs = (-1.5, -0.5, 0.5, 1.5)
  for i in range(4) {
    box(xs.at(i), 0.0, 0.62, 0.52, [$X_#(i + 1)$], fill: white)
    // 噪声变量
    circ(xs.at(i), -1.15, 0.24, [$epsilon_#(i + 1)$], fill: rgb("#f6f6f6"), stroke-col: soft)
    arr((xs.at(i), -0.91), (xs.at(i), -0.26), col: soft)
  }
  // 因子到观测变量的载荷箭头
  for i in range(4) {
    let x = xs.at(i)
    if i < 2 { arr((-0.72, 0.85), (x, 0.26), col: blue) } else { arr((0.72, 0.85), (x, 0.26), col: blue) }
    if i >= 2 and i < 4 { arr((0.72, 0.85), (x, 0.26), col: blue) }
  }
  // 第一因子也在左侧与第三个观测有载荷
  arr((-0.72, 0.85), (0.5, 0.26), col: blue)
  // 图例
  draw.content((-1.85, -1.15), text(size: 7.4pt, fill: soft)[圆：未观测；方：观测], anchor: "west")
})

// ---------- 图 18.3：链、叉与对撞（四个 DAG） ----------
#let _small-dag(ox, oy, title, edges) = {
  let pos = ((0.0, 0.55), (0.45, 0.0), (0.9, 0.55))
  for (a, b) in edges { arr((ox + pos.at(a).at(0), oy + pos.at(a).at(1)),
                          (ox + pos.at(b).at(0), oy + pos.at(b).at(1)), col: ink, trim: 0.24) }
  circ(ox + 0.0, oy + 0.55, 0.22, [$X$], fill: white)
  circ(ox + 0.45, oy + 0.0, 0.22, [$Y$], fill: white)
  circ(ox + 0.9, oy + 0.55, 0.22, [$Z$], fill: white)
  draw.content((ox + 0.45, oy + 1.05), text(size: 8pt, fill: blue, weight: "bold")[#title], anchor: "center")
}
#let fig-18-3() = canvas(length: 1.5cm, {
  // 上排：两个链；左下：叉；右下：对撞
  _small-dag(-1.15, 0.35, [链（一）], ((0, 1), (1, 2)))
  _small-dag(0.75, 0.35, [链（二）], ((2, 1), (1, 0)))
  _small-dag(-1.15, -1.35, [叉], ((1, 0), (1, 2)))
  _small-dag(0.75, -1.35, [对撞], ((0, 1), (2, 1)))
  draw.content((0.45, -2.05), text(size: 7.4pt, fill: soft)[箭头表示直接依赖；链与叉可传递依赖，对撞在给定 Y 后打开路径], anchor: "center")
})

// ---------- 图 18.5：混合模型的 DAG ----------
#let fig-18-5() = canvas(length: 1.5cm, {
  circ(-1.0, 0.35, 0.3, [$C$], fill: rgb("#eef3f8"))
  box(0.75, 0.35, 1.15, 0.58, [$arrow(X)$], fill: white)
  arr((-0.7, 0.35), (0.17, 0.35), col: blue)
  draw.content((0.75, -0.25), text(size: 7.6pt, fill: soft)[潜类别 $C$ 是外生变量，也是观测向量 $arrow(X)$ 的父节点], anchor: "center")
})

// ---------- 图 23.11：分块 Bootstrap 示意 ----------
#let fig-23-11() = canvas(length: 1.5cm, {
  // 原始时间序列：一排小方块
  for i in range(8) {
    draw.rect((i * 0.42, 0.55), (i * 0.42 + 0.32, 0.95),
      fill: rgb("#eef3f8"), stroke: (paint: ink, thickness: 0.6pt))
    draw.content((i * 0.42 + 0.16, 0.75), text(size: 6.6pt)[#(i + 1)], anchor: "center")
  }
  // 分成连续块
  for k in range(2) {
    let x0 = k * 2 * 0.42
    draw.rect((x0 - 0.05, 0.46), (x0 + 1.55 * 0.42 + 0.32 + 0.05, 1.04),
      stroke: (paint: blue, thickness: 0.9pt), radius: 0.03)
  }
  draw.content((1.6, 1.27), text(size: 7.8pt, fill: blue)[分成连续块（块长 ℓ）], anchor: "center")
  // 箭头到重排后的块序列
  arr((0.2, 0.3), (-0.45, -0.18), col: ink, trim: 0.0)
  arr((2.25, 0.3), (2.9, -0.18), col: ink)
  // 下方：重抽样拼接的块
  let order = (2, 1, 3, 0)
  for j in range(4) {
    let bx = j * 1.72 - 0.35
    draw.rect((bx, -0.55), (bx + 1.55, -0.15), fill: rgb("#eef6ee"), stroke: (paint: ink, thickness: 0.6pt))
    draw.content((bx + 0.78, -0.35), text(size: 7.4pt)[块 #(order.at(j) + 1)], anchor: "center")
    if j < 3 { draw.line((bx + 1.55, -0.35), (bx + 1.72, -0.35), stroke: (paint: ink, thickness: 0.7pt)) }
  }
  draw.content((2.55, -0.85), text(size: 7.6pt, fill: soft)[按块有放回重抽样并拼接], anchor: "center")
})

#let cetz-figs = (
  "6.1": fig-6-1,
  "6.3": fig-6-3,
  "16.1": fig-16-1,
  "18.3": fig-18-3,
  "18.5": fig-18-5,
  "23.11": fig-23-11,
)
