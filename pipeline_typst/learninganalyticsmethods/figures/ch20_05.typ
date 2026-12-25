// 图 20.5：平行分析碎石图（Parallel Analysis Scree Plots）
// 原图 676×512 px；蓝线空心三角为实际特征值（第 1 点与第 2 点间有连线），红线为模拟/重抽样特征值。
#import "/figures/ch1922_util.typ": *
#let W = 676
#let H = 512
#let u = 12.4cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", size: 10pt, fill: INK)
#let BLUE = rgb("#2f45a0")
#let GREEN = rgb("#098d0e")
#let RED = rgb("#e41a1c")
#let GRAY = rgb("#e6e6e6")

#context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  // 标题
  T(P, 393, 22, "平行分析碎石图", size: 13pt, weight: "bold")
  // 绘图区边框
  draw.rect(P(118, 77), P(667, 393), fill: white, stroke: 1pt + INK)
  // 坐标映射：x=1..23，y=-1..9.5
  let xm(k) = 138.6 + (k - 1) * 23.1
  let ym(v) = 371 - 30 * v
  // 实际数据特征值（蓝线仅连接前两点，与原图一致）
  let eig = (8.95, 1.27, 1.15, 0.60, 0.47, 0.33, 0.26, 0.20, 0.13, 0.07, 0.02, -0.03, -0.08, -0.12, -0.15, -0.19, -0.22, -0.26, -0.29, -0.31, -0.34, -0.37, -0.40)
  draw.line(P(xm(1), ym(eig.at(0))), P(xm(2), ym(eig.at(1))), stroke: 1.3pt + BLUE)
  // 模拟数据（红点线）与重抽样数据（红虚线）
  let sim = (0.55, 0.42, 0.33, 0.26, 0.20, 0.15, 0.11, 0.07, 0.04, 0.01, -0.02, -0.05, -0.08, -0.11, -0.14, -0.17, -0.20, -0.23, -0.26, -0.29, -0.32, -0.35, -0.38)
  let res = (0.58, 0.45, 0.36, 0.29, 0.23, 0.18, 0.13, 0.09, 0.06, 0.03, 0.00, -0.03, -0.06, -0.09, -0.12, -0.15, -0.18, -0.21, -0.24, -0.27, -0.30, -0.33, -0.36)
  let spts = ()
  let rpts = ()
  for k in range(1, 24) {
    spts.push((xm(k), ym(sim.at(k - 1))))
    rpts.push((xm(k), ym(res.at(k - 1))))
  }
  draw.line(..spts.map(q => P(q.at(0), q.at(1))), stroke: (paint: RED, thickness: 1.4pt, dash: "dotted"))
  draw.line(..rpts.map(q => P(q.at(0), q.at(1))), stroke: (paint: RED, thickness: 1.4pt, dash: "dashed"))
  // 空心三角标记
  for k in range(23) {
    let cx = xm(k + 1)
    let cy = ym(eig.at(k))
    let pts = ((cx, cy - 8), (cx - 8, cy + 6), (cx + 8, cy + 6))
    draw.line(..pts.map(q => P(q.at(0), q.at(1))), close: true, stroke: 1.4pt + BLUE, fill: none)
  }
  // 坐标轴刻度
  for (v, lab) in ((0, "0"), (2, "2"), (4, "4"), (6, "6"), (8, "8")) {
    let yy = ym(v)
    draw.line(P(118, yy), P(124, yy), stroke: 1pt + INK)
    T(P, 108, yy, lab, size: 11pt, anchor: "east")
  }
  for (k, lab) in ((5, "5"), (10, "10"), (15, "15"), (20, "20")) {
    let xx = xm(k)
    draw.line(P(xx, 393), P(xx, 399), stroke: 1pt + INK)
    T(P, xx, 419, lab, size: 11pt)
  }
  // 轴标题
  T(P, 27, 235, "主因子的特征值", size: 11pt, rot: -90deg, weight: "bold")
  T(P, 393, 496, "因子数", size: 11pt, weight: "bold")
  // 图例（灰底黑边）
  draw.rect(P(352, 198), P(665, 78), fill: GRAY, stroke: 1pt + INK)
  // 第 1 行：FA Actual Data（蓝线 + × 标记）
  draw.line(P(362, 104), P(425, 104), stroke: 1.2pt + BLUE)
  draw.line(P(386, 98), P(402, 110), stroke: 1.2pt + BLUE)
  draw.line(P(386, 110), P(402, 98), stroke: 1.2pt + BLUE)
  T(P, 437, 104, "因子分析实际数据", size: 10.2pt, anchor: "west", fill: GREEN)
  // 第 2 行：FA Simulated Data（红点线）
  draw.line(P(362, 141), P(425, 141), stroke: (paint: RED, thickness: 1.2pt, dash: "dotted"))
  T(P, 437, 141, "因子分析模拟数据", size: 10.2pt, anchor: "west", fill: GREEN)
  // 第 3 行：FA Resampled Data（红虚线）
  draw.line(P(362, 178), P(425, 178), stroke: (paint: RED, thickness: 1.2pt, dash: "dashed"))
  T(P, 437, 178, "因子分析重采样数据", size: 10.2pt, anchor: "west", fill: GREEN)
})
