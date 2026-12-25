// 图 6.35　按文件/模块/行数统计的故障百分比（双对数散点 + 拟合线）
// 原图：figures/6.35.png（761×1858，图上方有大片空白）
// 说明：红=文件、绿=模块、蓝=行数；横轴 1–10（对数），纵轴 1–50（对数），
// 三条拟合线均随 x 增大而下降。
#import "kit_es.typ": *

#let W = 761
#let H = 1858
#escanvas(W, H, 9.5cm, (P, u) => {
  let X(v) = 133 + calc.log(v, base: 10) * 532.0
  let Y(v) = 1751 - calc.log(v, base: 10) * 320.0
  let rd = rgb("#e00000")
  let gr = rgb("#40e000")
  let bl = rgb("#2030e0")
  // 坐标轴
  draw.line(P(133, 1780), P(133, 1160), stroke: (paint: black, thickness: 1.2pt))
  draw.line(P(133, 1780), P(690, 1780), stroke: (paint: black, thickness: 1.2pt))
  for (v, lab) in ((1, "1"), (2, "2"), (5, "5"), (10, "10")) {
    draw.line(P(X(v), 1780), P(X(v), 1768), stroke: (paint: black, thickness: 1.1pt))
    T(P, X(v), 1792, lab, size: 11, anchor: "north")
  }
  for (v, lab) in ((1, "1"), (2, "2"), (5, "5"), (10, "10"), (20, "20"), (50, "50")) {
    let py = Y(v)
    draw.line(P(133, py), P(145, py), stroke: (paint: black, thickness: 1.1pt))
    T(P, 122, py, lab, size: 11, anchor: "east")
  }
  TY(P, 62, 1450, "故障（百分比）", size: 11)
  T(P, 420, 1834, "行/模块/文件", size: 11, anchor: "north")

  // 散点
  let pts = (
    (rd, ((1, 58), (2, 17.5), (3, 5.4), (4, 2.9), (6, 1.35), (5, 1.07), (8, 1.02))),
    (gr, ((1, 48), (2, 17.5), (3, 9.2), (4, 5.4), (6, 2.9), (6, 1.42), (8, 3.7), (9, 1.6), (10, 1.03), (10, 1.23))),
    (bl, ((1, 38), (2, 18), (3, 11), (4, 6.0), (4, 4.4), (5, 5.4), (6, 2.75), (7, 2.3), (9, 2.7), (9, 1.4), (10, 2.05))),
  )
  for s in pts {
    for p in s.at(1) {
      mark(P, X(p.at(0)), Y(p.at(1)), kind: "plus", color: s.at(0), size: 8, width: 1.9)
    }
  }
  // 拟合直线
  line(P, ((X(1), Y(66)), (X(8), Y(0.85))), color: rd, width: 1.8)
  line(P, ((X(1), Y(50)), (X(10), Y(1.35))), color: gr, width: 1.8)
  line(P, ((X(1), Y(40)), (X(10), Y(2.0))), color: bl, width: 1.8)

  // 右上角图例
  let items = ((rd, "文件"), (gr, "模块"), (bl, "行数"))
  for i in range(items.len()) {
    let yy = 1202 + i * 36
    draw.rect(P(556, yy - 12), P(584, yy + 12), fill: items.at(i).at(0), stroke: (paint: black, thickness: 1.5pt))
    T(P, 620, yy, items.at(i).at(1), size: 11, anchor: "west")
  }
})
