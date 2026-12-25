// 图 6.36　各开源项目的提交归一化量与文件数的关系（双对数散点图）
// 原图：figures/6.36.png（761×773）
// 说明：Aries 红、Cassandra 黄、Derby 绿、Lucene 蓝、Mahout 紫；
// 灰色直线为斜率约 −1 的参考线（与数据集无关）。
#import "kit_es.typ": *

#let W = 761
#let H = 773
#escanvas(W, H, 10cm, (P, u) => {
  let X(r) = 152 + calc.log(r, base: 10) * 555.0
  let Y(v) = 660 - calc.log(v, base: 10) * 305.0
  draw.line(P(140, 660), P(140, 25), stroke: (paint: black, thickness: 1.2pt))
  draw.line(P(140, 660), P(730, 660), stroke: (paint: black, thickness: 1.2pt))
  for (r, lab) in ((1, "1"), (2, "2"), (5, "5")) {
    draw.line(P(X(r), 660), P(X(r), 650), stroke: (paint: black, thickness: 1.1pt))
    T(P, X(r), 678, lab, size: 8.5, anchor: "north")
  }
  for (v, lab) in ((1, "1"), (2, "2"), (5, "5"), (10, "10"), (20, "20"), (50, "50"), (100, "100")) {
    let py = Y(v)
    draw.line(P(140, py), P(152, py), stroke: (paint: black, thickness: 1.1pt))
    T(P, 128, py, lab, size: 8.5, anchor: "east")
  }
  TY(P, 52, 350, "提交（归一化）", size: 11)
  T(P, 415, 735, "文件", size: 11, anchor: "north")

  // 灰色参考线（对数斜率 −1）
  draw.line(P(X(1), Y(105)), P(X(9), Y(0.85)), stroke: (paint: rgb("#b8b8b8"), thickness: 2pt))

  let d = (
    (rgb("#e00000"), ((2, 23), (3, 11), (4, 10), (5, 2.1), (7, 1.02))),
    (rgb("#d8e000"), ((2, 55), (3, 23), (4, 16), (5, 10), (6, 6.2), (7, 5.5), (8, 2.1), (9, 2.0))),
    (rgb("#00e040"), ((3, 8.5), (4, 4.2), (5, 4.2), (6, 2.7), (8, 2.0), (9, 1.15), (9, 1.05))),
    (rgb("#0080f0"), ((2, 21), (3, 9.4), (4, 6.1), (5, 2.3), (5, 1.5), (7, 2.1), (8, 1.2))),
    (rgb("#b000e0"), ((1, 105), (2, 19.5), (3, 13), (3, 12.3), (4, 5.3), (5, 2.2), (5, 1.2), (7, 2.8), (8, 2.3), (9, 1.05))),
  )
  for s in d {
    for p in s.at(1) {
      mark(P, X(p.at(0)), Y(p.at(1)), kind: "plus", color: s.at(0), size: 9, width: 2)
    }
  }

  // 右上角图例
  let names = ("Aries", "Cassandra", "Derby", "Lucene", "Mahout")
  for i in range(names.len()) {
    let yy = 60 + i * 42
    draw.rect(P(520, yy - 14), P(550, yy + 14), fill: d.at(i).at(0), stroke: (paint: black, thickness: 1.6pt))
    T(P, 570, yy, names.at(i), size: 11, anchor: "west")
  }
})
