// 图 6.17　故障经验随输入用例数的分布（半对数散点图 + 两条拟合直线）
// 原图：figures/6.17.png（742×795）
// 说明：横轴为对数刻度（1–1,000,000 条用例），纵轴为整数故障经验（1–9）；
// 四种颜色对应重复 1–4，灰色直线为拟合/包络线。
#import "kit_es.typ": *

#let W = 742
#let H = 795
#escanvas(W, H, 9.5cm, (P, u) => {
  let X(t) = logm(t, 0.8, 1.9e6, 105, 665)
  let Y(t) = lin(t, 1, 9, 660, 55)
  axis-y(P, 105, 660, 30, Y, ((2, "2"), (4, "4"), (6, "6"), (8, "8")), len: 7, labdx: 6, size: 8.5)
  axis-x(P, 105, 660, 665, X, ((1, "1"), (100, "100"), (10000, "10000"), (1000000, "1000000")), len: 7, labdy: 10, size: 8.5)
  TY(P, 40, 340, "故障经验", size: 9.75)
  T(P, 395, 748, "输入用例", size: 9.75, anchor: "north")

  // 四条重复序列
  let cyanP = ((1.4, 1), (35, 3), (45, 3), (55, 3), (85, 3), (140, 3), (150, 3), (95, 6), (400, 6), (4000, 7), (90, 4), (180, 4), (150, 5), (60, 5), (5, 2), (80, 4))
  let redP = ((1.8, 1), (2.3, 3), (2.5, 2), (55, 3), (90, 4), (100, 4), (110, 6), (90, 5), (160, 7), (350, 5), (450, 6), (2700, 8), (5000, 6), (4500, 9))
  let grnP = ((1.6, 2), (2.8, 2), (65, 5), (80, 6), (85, 4), (120, 5), (130, 4), (190, 7), (230, 5), (410, 6), (2500, 8), (3500, 6), (15000, 9))
  // 上面的 Typst 元组需为对子，重写紫色点列
  let purP2 = ((4, 2), (40, 3), (70, 5), (140, 6), (300, 4), (300, 5), (800, 7), (1300, 6), (1800, 8), (2500, 9), (2200, 7))
  for p in cyanP { mark(P, X(p.at(0)), Y(p.at(1)), kind: "plus", color: cyan, size: 8, width: 1.6) }
  for p in redP { mark(P, X(p.at(0)), Y(p.at(1)), kind: "plus", color: rgb("#e00000"), size: 8, width: 1.6) }
  for p in grnP { mark(P, X(p.at(0)), Y(p.at(1)), kind: "plus", color: rgb("#50e000"), size: 8, width: 1.6) }
  for p in purP2 { mark(P, X(p.at(0)), Y(p.at(1)), kind: "plus", color: rgb("#9000ff"), size: 8, width: 1.6) }

  // 两条灰色拟合直线
  line(P, ((X(1), Y(1.45)), (X(1.3e5), Y(7.4))), color: rgb("#b0b0b0"), width: 1.6)
  line(P, ((X(1), Y(1.85)), (X(1.3e5), Y(9.6))), color: rgb("#b0b0b0"), width: 1.6)

  // 右下角图例
  let items = ((rgb("#e00000"), "重复 1"), (rgb("#50e000"), "重复 2"), (cyan, "重复 3"), (rgb("#8000ff"), "重复 4"))
  for i in range(items.len()) {
    let yy = 512 + i * 36
    draw.rect(P(600, yy - 13), P(624, yy + 13), fill: items.at(i).at(0), stroke: (paint: black, thickness: 1.6pt))
    T(P, 636, yy, items.at(i).at(1), size: 11, anchor: "west")
  }
})
