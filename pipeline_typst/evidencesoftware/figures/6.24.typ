// 图 6.24　各年份崩溃位置分布与书页正文（原图为书页局部截图）
// 原图：figures/6.24.png（987×765）
// 说明：左侧为半对数（纵轴）崩溃位置曲线，红/黄/绿分别对应 2003/2007/2010；
// 右侧为被页面裁切的原书英文正文（逐行重排）。
#import "kit_es.typ": *

// 分段线性插值（对数纵轴时先对 log10(y) 插值）
#let interp(tbl, x) = {
  let y = tbl.at(0).at(1)
  for i in range(tbl.len() - 1) {
    let a = tbl.at(i)
    let b = tbl.at(i + 1)
    if x >= a.at(0) and x <= b.at(0) {
      let t = (x - a.at(0)) / (b.at(0) - a.at(0))
      y = a.at(1) + t * (b.at(1) - a.at(1))
    }
  }
  y
}

#let W = 987
#let H = 765
#escanvas(W, H, 12.5cm, (P, u) => {
  let X(t) = 150 + t * 10.0
  let Y(t) = 630 - calc.log(t, base: 10) * 140
  // 坐标轴
  draw.line(P(140, 630), P(140, 15), stroke: (paint: black, thickness: 1.1pt))
  draw.line(P(140, 630), P(625, 630), stroke: (paint: black, thickness: 1.1pt))
  for (v, lab) in ((10, "10"), (20, "20"), (30, "30"), (40, "40")) {
    draw.line(P(X(v), 630), P(X(v), 623), stroke: (paint: black, thickness: 1pt))
    T(P, X(v), 650, lab, size: 9, anchor: "north")
  }
  for (v, lab) in ((1, "1"), (5, "5"), (10, "10"), (50, "50"), (100, "100"), (500, "500"), (1000, "1000"), (5000, "5000")) {
    let py = Y(v)
    draw.line(P(140, py), P(147, py), stroke: (paint: black, thickness: 1pt))
    T(P, 132, py, lab, size: 9, anchor: "east")
  }
  TY(P, 42, 330, "崩溃", size: 10)
  T(P, 380, 694, "崩溃位置ID", size: 10, anchor: "north")

  let rd = rgb("#e00000")
  let ye = rgb("#d8d800")
  let gr = rgb("#00d800")
  let rT = ((1, 4500), (2, 2000), (3, 900), (4, 500), (5, 300), (6, 200), (8, 120), (10, 65), (12, 40), (14, 32), (16, 28), (18, 22), (20, 17), (22, 14), (24, 11), (26, 8), (28, 6.5), (30, 5.2), (32, 4), (34, 3.3), (36, 2.8), (38, 2.3), (40, 1.9), (42, 1.6), (45, 1.3))
  let yT = ((1, 4000), (2, 1800), (3, 800), (4, 350), (5, 220), (6, 150), (7, 80), (8, 45), (10, 30), (12, 18), (14, 9), (16, 6), (18, 5), (20, 4), (24, 3.5), (28, 2.8), (32, 2.3), (36, 2.0), (40, 1.8), (45, 1.5))
  let gT = ((1, 3200), (2, 1500), (3, 600), (4, 300), (5, 150), (6, 80), (8, 40), (10, 22), (12, 10), (14, 5), (16, 3), (18, 2.5), (20, 2), (25, 1.2), (28, 1))
  let lx(tbl) = tbl.map(p => (p.at(0), calc.log(p.at(1), base: 10)))

  // 三条曲线与数据点
  for (col, tbl, xs) in ((rd, rT, range(1, 46)), (ye, yT, range(1, 49)), (gr, gT, range(1, 29))) {
    line(P, tbl.map(p => (X(p.at(0)), Y(p.at(1)))), color: col, width: 1.8)
    for x in xs {
      // 仅在曲线覆盖范围内画点
      if x >= tbl.at(0).at(0) and x <= tbl.at(tbl.len() - 1).at(0) {
        let v = calc.pow(10, interp(lx(tbl), x))
        mark(P, X(x), Y(v), kind: "plus", color: col, size: 8, width: 1.8)
      }
    }
  }
  // 绿色在 y=1 处的水平点列与左侧零星点
  for x in range(18, 33) {
    mark(P, X(x), Y(1), kind: "plus", color: gr, size: 8, width: 1.8)
  }
  for p in ((13, 3.3), (14, 2.2), (14, 1.8)) {
    mark(P, X(p.at(0)), Y(p.at(1)), kind: "plus", color: gr, size: 8, width: 1.8)
  }
  // 红色高 y 处左侧点的水平簇
  for p in ((10, 45), (22, 6), (23, 6), (24, 5.5)) {
    mark(P, X(p.at(0)), Y(p.at(1)), kind: "plus", color: rd, size: 8, width: 1.8)
  }

  // 图例
  for (i, col, lab) in ((0, rd, "2003"), (1, ye, "2007"), (2, gr, "2010")) {
    let yy = 55 + i * 42
    draw.rect(P(600, yy - 14), P(630, yy + 14), fill: col, stroke: (paint: black, thickness: 1.6pt))
    T(P, 670, yy, lab, size: 10.5, anchor: "west")
  }

  // 右侧英文正文（被右边缘裁切，按可见部分重排）
  let lines = (
    (20, [后续版本]),
    (80, [较早版本]),
    (140, [作为独立产品]),
    (200, [增长，但可能]),
    (260, [基础]),
    (350, [若唯一的变]),
    (410, [由该]),
    (470, [不变）。]),
    (555, [一项由 M]),
    (615, [Firefox 报告]),
    (675, [一致认为]),
    (735, [用于]),
  )
  for it in lines {
    draw.content(P(770, it.at(0)), anchor: "west", text(size: 8.5pt, it.at(1)))
  }
})
