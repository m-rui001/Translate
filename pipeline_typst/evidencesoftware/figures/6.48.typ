// 图 6.48　四类测试对象的覆盖率分布（水平小提琴图）
// 原图：figures/6.48.png（750×663）
// 说明：自上而下为边缘故障（紫）、边缘匹配（青）、节点故障（绿）、
// 节点匹配（红）；黑色粗条为四分位区间，白点为中位数，细线为离群范围。
#import "kit_es.typ": *

// 水平小提琴：cy 行中心；prof 为 (覆盖率 0–100, 半高像素) 控制点
#let vshape(P, X, cy, prof, fill) = {
  let top = ()
  let bot = ()
  for p in prof {
    let x = X(p.at(0))
    top.push((x, cy - p.at(1)))
    bot.push((x, cy + p.at(1)))
  }
  let pts = ()
  for p in top { pts.push(p) }
  for i in range(bot.len()) { pts.push(bot.at(bot.len() - 1 - i)) }
  draw.line(..pts.map(p => P(..p)), close: true, fill: fill, stroke: (paint: black, thickness: 1.2pt))
}

#let W = 750
#let H = 663
#escanvas(W, H, 10cm, (P, u) => {
  let X(v) = 183 + v * 5.32
  draw.line(P(183, 615), P(183, 10), stroke: (paint: black, thickness: 1.4pt))
  draw.line(P(183, 615), P(730, 615), stroke: (paint: black, thickness: 1.4pt))
  for v in range(0, 101, step: 20) {
    draw.line(P(X(v), 615), P(X(v), 605), stroke: (paint: black, thickness: 1.2pt))
    T(P, X(v), 626, str(v), size: 9, anchor: "north")
  }
  T(P, 455, 638, "覆盖率", size: 9, anchor: "north")

  // 四行：标签, 中心 y, 轮廓控制点, 中位数, 四分位范围, 颜色, 细线范围
  let rows = (
    ("边缘故障", 92, ((0, 40), (1.5, 48), (4, 50), (9, 42), (16, 28), (26, 15), (40, 8), (55, 4), (70, 2), (90, 1), (100, 0.6)), 2.8, (0.5, 12.0), 90, rgb("#8000e8")),
    ("边缘匹配", 228, ((0, 36), (2, 32), (6, 30), (11, 36), (15, 44), (19, 40), (24, 30), (30, 28), (36, 38), (42, 40), (48, 34), (54, 24), (62, 20), (70, 14), (80, 8)), 11.8, (0.5, 49.5), 81, rgb("#00e8e8")),
    ("节点故障", 360, ((0, 34), (2, 36), (5, 42), (9, 40), (15, 32), (22, 22), (32, 14), (45, 8), (62, 4), (80, 2), (100, 0.8)), 8.5, (0.5, 24.8), 100, rgb("#70e800")),
    ("节点匹配", 493, ((0, 20), (2, 28), (6, 32), (14, 34), (28, 33), (40, 34), (50, 28), (60, 32), (72, 38), (82, 42), (92, 44), (100, 43)), 45.0, (0.5, 90.0), 100, rgb("#f00000")),
  )
  for r in rows {
    let (lab, cy, prof, med, iqr, hi, col) = r
    vshape(P, X, cy, prof, col)
    // 细线与四分位粗条
    draw.line(P(X(0), cy), P(X(hi), cy), stroke: (paint: black, thickness: 1.4pt))
    draw.line(P(X(iqr.at(0)), cy), P(X(iqr.at(1)), cy), stroke: (paint: black, thickness: 4.5pt, cap: "round"))
    draw.circle(P(X(med), cy), radius: 4.5 * u, fill: white, stroke: (paint: black, thickness: 1.2pt))
    T(P, 175, cy, lab, size: 10, anchor: "east")
    draw.line(P(183, cy), P(191, cy), stroke: (paint: black, thickness: 2.4pt))
  }
})
