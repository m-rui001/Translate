// 图 6.49　十类系统的经历故障百分比随因子组合的变化（折线图）
// 原图：figures/6.49.png（760×2848，图上方有大片空白）
// 说明：横轴为因子组合 1–6，纵轴为经历故障（百分比，可见刻度 20–100）；
// 十条彩色折线带十字标记，图例位于右下方。
#import "kit_es.typ": *

#let W = 760
#let H = 2848
#escanvas(W, H, 8.5cm, (P, u) => {
  let X(k) = 150 + (k - 1) * 110.0
  // 纵轴：100% 在 y=2123，每 20% 对应 137px；横轴画在 8% 高度
  let Y(v) = 2808 - v * 6.85
  draw.line(P(150, 2753), P(150, 2090), stroke: (paint: black, thickness: 1.6pt))
  draw.line(P(150, 2753), P(750, 2753), stroke: (paint: black, thickness: 1.6pt))
  for k in range(1, 7) {
    draw.line(P(X(k), 2753), P(X(k), 2739), stroke: (paint: black, thickness: 1.4pt))
    T(P, X(k), 2784, str(k), size: 9, anchor: "north")
  }
  for v in (20, 40, 60, 80, 100) {
    draw.line(P(150, Y(v)), P(163, Y(v)), stroke: (paint: black, thickness: 1.4pt))
    T(P, 138, Y(v), str(v), size: 8.5, anchor: "east")
  }
  TY(P, 100, 2420, "经历故障（百分比）", size: 9)
  T(P, 450, 2822, "因子组合", size: 9, anchor: "north")

  let series = (
    (rgb("#e00000"), "Medical.devices", ((1, 67), (2, 98), (3, 100), (4, 100), (5, 100), (6, 100))),
    (rgb("#ff8000"), "Firefox", ((1, 44), (2, 76), (3, 94), (4, 100), (5, 100), (6, 100))),
    (rgb("#d8e000"), "Apache.2001.02", ((1, 42), (2, 72), (3, 88), (4, 99), (5, 100), (6, 100))),
    (rgb("#00e040"), "NADA.database", ((1, 44), (2, 70), (3, 90), (4, 98), (5, 100), (6, 100))),
    (rgb("#00c080"), "TCP.IP", ((1, 30), (2, 88), (3, 93), (4, 100), (5, 100), (6, 100))),
    (rgb("#00e8e8"), "MySQL.2001", ((1, 49), (2, 86), (3, 94), (4, 99), (5, 100), (6, 100))),
    (rgb("#0060e0"), "MySQL.2002.06", ((1, 28), (2, 79), (3, 92), (4, 98), (5, 100), (6, 100))),
    (rgb("#0000c0"), "Apache", ((1, 6), (2, 48), (3, 74), (4, 96), (5, 100), (6, 100))),
    (rgb("#9000e0"), "DSCS", ((1, 48), (2, 66), (3, 82), (4, 90), (5, 100), (6, 100))),
    (rgb("#e000e0"), "麒麟操作系统", ((1, 8), (2, 55), (3, 68), (4, 99), (5, 100), (6, 100))),
  )
  for s in series {
    let col = s.at(0)
    let pts = s.at(2)
    line(P, pts.map(p => (X(p.at(0)), Y(p.at(1)))), color: col, width: 1.7)
    for p in pts {
      mark(P, X(p.at(0)), Y(p.at(1)), kind: "plus", color: col, size: 7, width: 1.7)
    }
  }

  // 右下方图例
  for i in range(series.len()) {
    let yy = 2250 + i * 55
    draw.rect(P(435, yy - 16), P(460, yy + 16), fill: series.at(i).at(0), stroke: (paint: black, thickness: 1.6pt))
    T(P, 475, yy, series.at(i).at(1), size: 8.5, anchor: "west")
  }
})
