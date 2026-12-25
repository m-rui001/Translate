// 图 6.27　各 Firefox 版本的源代码行数（MLOC，对数纵轴）
// 原图：figures/6.27.png（755×726）
// 说明：7 个版本序列（v1.0–v3.6）以不同颜色与十字标记表示，图例在左下方；
// 纵轴为对数刻度（0.01–5.00 MLOC）。
#import "kit_es.typ": *

#let W = 755
#let H = 726
#escanvas(W, H, 10cm, (P, u) => {
  // 各版本在横轴上的中心位置
  let xs = ((148, "v1.0"), (252, "v1.5"), (368, "v2.0"), (486, "v3.0"), (600, "v3.5"), (704, "v3.6"))
  let Y(v) = 172 - calc.log(v, base: 10) * 198.0
  // 坐标轴
  draw.line(P(130, 640), P(130, 15), stroke: (paint: black, thickness: 1.2pt))
  draw.line(P(130, 640), P(735, 640), stroke: (paint: black, thickness: 1.2pt))
  for it in xs {
    draw.line(P(it.at(0), 640), P(it.at(0), 630), stroke: (paint: black, thickness: 1.1pt))
    T(P, it.at(0), 660, it.at(1), size: 8.5, anchor: "north")
  }
  for (v, lab) in ((5.0, "5.00"), (2.0, "2.00"), (1.0, "1.00"), (0.5, "0.50"), (0.2, "0.20"), (0.1, "0.10"), (0.05, "0.05"), (0.02, "0.02"), (0.01, "0.01")) {
    let py = Y(v)
    draw.line(P(130, py), P(142, py), stroke: (paint: black, thickness: 1.1pt))
    T(P, 120, py, lab, size: 8.5, anchor: "east")
  }
  TY(P, 52, 320, "MLOC", size: 11)
  T(P, 430, 700, "Firefox 版本", size: 11, anchor: "north")

  // 各版本序列：(颜色, 在各版本的取值表)
  let series = (
    (rgb("#e00000"), ((148, 4.0), (252, 2.8), (368, 3.2), (486, 1.8), (600, 1.45), (704, 1.2))),
    (rgb("#e8e000"), ((252, 1.15), (368, 1.12), (486, 0.62), (600, 0.46), (704, 0.42))),
    (rgb("#00e000"), ((368, 0.27), (486, 0.02), (600, 0.02), (704, 0.01))),
    (cyan, ((486, 1.35), (600, 1.15), (704, 0.95))),
    (rgb("#0000e0"), ((600, 0.70), (704, 0.34))),
    (rgb("#e000e0"), ((704, 1.22),)),
  )
  for s in series {
    let col = s.at(0)
    let pts = s.at(1)
    if pts.len() > 1 {
      line(P, pts.map(p => (p.at(0), Y(p.at(1)))), color: col, width: 1.8)
    }
    for p in pts {
      mark(P, p.at(0), Y(p.at(1)), kind: "plus", color: col, size: 9, width: 2.0)
    }
  }

  // 左下角图例
  let items = (
    (rgb("#e00000"), "v1.0"),
    (rgb("#e8e000"), "v1.5"),
    (rgb("#00e000"), "v2.0"),
    (cyan, "v3.0"),
    (rgb("#0000e0"), "v3.5"),
    (rgb("#e000e0"), "v3.6"),
  )
  for i in range(items.len()) {
    let yy = 425 + i * 36
    draw.rect(P(158, yy - 12), P(185, yy + 12), fill: items.at(i).at(0), stroke: (paint: black, thickness: 1.5pt))
    T(P, 205, yy, items.at(i).at(1), size: 11, anchor: "west")
  }
})
