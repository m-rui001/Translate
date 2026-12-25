// 图 6.26　故障报告 ID 与其发生次数（对数纵轴散点 + 拟合线）
// 原图：figures/6.26.png（769×747）
// 说明：棕色十字为观测次数（低次数处呈整数行）；红/青/紫/绿为不同衰减模型曲线，
// 纵轴对数刻度（1–10000）。
#import "kit_es.typ": *

#let W = 769
#let H = 747
#escanvas(W, H, 10cm, (P, u) => {
  let X(t) = 152 + t * 3.68
  let Y(t) = 640 - calc.log(t, base: 10) * 145.0
  draw.line(P(152, 640), P(152, 10), stroke: (paint: black, thickness: 1.2pt))
  draw.line(P(152, 640), P(760, 640), stroke: (paint: black, thickness: 1.2pt))
  for (v, lab) in ((50, "50"), (100, "100"), (150, "150")) {
    draw.line(P(X(v), 640), P(X(v), 628), stroke: (paint: black, thickness: 1.1pt))
    T(P, X(v), 662, lab, size: 8.5, anchor: "north")
  }
  for (v, lab) in ((1, "1"), (10, "10"), (100, "100"), (1000, "1000"), (10000, "10000")) {
    let py = Y(v)
    draw.line(P(152, py), P(162, py), stroke: (paint: black, thickness: 1.1pt))
    T(P, 138, py, lab, size: 8.5, anchor: "east")
  }
  TY(P, 40, 330, "发生次数", size: 11)
  T(P, 430, 700, "故障报告 ID", size: 11, anchor: "north")

  let br = rgb("#b05030")
  let fr(i, k) = calc.rem(i * k + 0.173, 1.0)
  // 高次数区（ID 8–40）：沿陡峭曲线衰减并取整数
  for i in range(75) {
    let x = 8 + 32 * fr(i, 0.61803)
    let ly = calc.log(14000.0, base: 10) - (x - 8) * 0.105 + (fr(i * 1.7, 0.7548) - 0.5) * 0.14
    let v = calc.max(3.0, calc.pow(10, ly))
    if v < 30 { v = calc.round(v) }
    mark(P, X(x), Y(v), kind: "plus", color: br, size: 8, width: 1.8)
  }
  // 低次数整数行（y=1..7），按原图的横向分布带生成
  let rows = (
    (1.0, ((52, 95), (100, 128), (134, 170))),
    (2.0, ((43, 48), (58, 68), (98, 101), (114, 126), (140, 152), (160, 168))),
    (3.0, ((42, 47), (55, 66), (85, 90), (110, 113), (150, 152))),
    (4.0, ((38, 42), (55, 70), (80, 84), (108, 111))),
    (5.0, ((55, 60), (64, 67), (97, 100))),
    (6.0, ((35, 40), (58, 61), (82, 86))),
    (7.0, ((30, 34), (55, 58))),
  )
  for r in rows {
    let yy = r.at(0)
    for seg in r.at(1) {
      let xa = seg.at(0)
      let xb = seg.at(1)
      let n = calc.floor((xb - xa) * 0.9) + 1
      for i in range(n) {
        let x = xa + i * (xb - xa) / calc.max(1, n - 1)
        mark(P, X(x), Y(yy), kind: "plus", color: br, size: 8, width: 1.8)
      }
    }
  }

  // 拟合曲线
  // 红色陡降直线（半对数坐标下的指数）
  line(P, ((X(8), Y(14000)), (X(13.5), Y(60)), (X(17.5), Y(1))), color: rgb("#e00000"), width: 1.8)
  // 青色陡降
  line(P, ((X(10), Y(5000)), (X(22), Y(30)), (X(37), Y(1))), color: rgb("#00e0e0"), width: 1.8)
  // 紫色缓降直线
  line(P, ((X(3), Y(13)), (X(40), Y(8.5)), (X(79), Y(6))), color: rgb("#8000ff"), width: 1.8)
  // 绿色：前段陡降后接长尾幂律
  let gpts = ((8, 14000), (12, 400), (18, 100), (25, 40), (30, 22), (40, 11), (50, 8), (70, 5.2), (90, 3.8), (110, 2.8), (130, 2.0), (150, 1.3), (165, 0.8))
  line(P, gpts.map(p => (X(p.at(0)), Y(p.at(1)))), color: rgb("#30d000"), width: 1.8)
})
