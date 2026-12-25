// 图 6.33　错误消息的出现次数与排名关系（双对数散点图）
// 原图：figures/6.33.png（746×743）
// 说明：红色十字为 Java、青色十字为 Python；次数随排名增加而下降。
// 散点由确定性伪随机按分段趋势生成（非逐点精确），整体密度与走势一致。
#import "kit_es.typ": *

#let interp(tbl, x) = {
  let y = tbl.at(0).at(1)
  for i in range(tbl.len() - 1) {
    let a = tbl.at(i)
    let b = tbl.at(i + 1)
    if x >= a.at(0) and x <= b.at(0) {
      let t = (calc.log(x) - calc.log(a.at(0))) / (calc.log(b.at(0)) - calc.log(a.at(0)))
      y = a.at(1) + t * (b.at(1) - a.at(1))
    }
  }
  y
}

#let W = 746
#let H = 743
#escanvas(W, H, 10cm, (P, u) => {
  let X(r) = 165 + calc.log(r, base: 10) * 198.0
  let Y(f) = 635 - calc.log(f, base: 10) * 99.3
  let rd = rgb("#e00000")
  let cy = cyan
  draw.line(P(148, 635), P(148, 20), stroke: (paint: black, thickness: 1.2pt))
  draw.line(P(148, 635), P(730, 635), stroke: (paint: black, thickness: 1.2pt))
  for (r, lab) in ((1, "1"), (2, "2"), (5, "5"), (10, "10"), (20, "20"), (50, "50"), (200, "200"), (500, "500")) {
    draw.line(P(X(r), 635), P(X(r), 625), stroke: (paint: black, thickness: 1.1pt))
    T(P, X(r), 652, lab, size: 9.5, anchor: "north")
  }
  for (f, lab) in ((1, "1"), (100, "100"), (10000, "10000"), (1000000, "1000000")) {
    let py = Y(f)
    draw.line(P(148, py), P(158, py), stroke: (paint: black, thickness: 1.1pt))
    T(P, 138, py, lab, size: 9.5, anchor: "east")
  }
  TY(P, 48, 330, "发生次数", size: 11)
  T(P, 430, 705, "错误消息排名", size: 10, anchor: "north")

  // Java 趋势（log10 频率控制点）
  let jt = ((1, 5.95), (1.5, 5.82), (2, 5.72), (3, 5.55), (5, 5.42), (8, 5.35), (15, 5.25), (25, 4.95), (35, 4.62), (50, 4.55), (70, 4.2), (100, 3.9), (140, 3.5), (180, 3.2), (220, 2.75), (280, 2.2), (350, 1.6), (420, 1.05), (500, 0.6))
  // Python 趋势
  let pt = ((1, 5.48), (2, 5.3), (3, 5.1), (5, 4.68), (8, 4.32), (15, 4.12), (25, 4.02), (35, 3.82), (50, 3.35), (80, 2.95), (110, 2.4), (140, 1.9), (170, 1.4), (200, 0.9), (230, 0.45), (260, 0.0))
  let fr(i, k) = calc.rem(i * k + 0.283, 1.0)
  // Java 散点
  for r in range(1, 501) {
    let base = interp(jt, r)
    let n = if r < 60 { 1 } else if r < 200 { 2 } else { 3 }
    for j in range(n) {
      let lf = base + (fr(r * 3.1 + j * 7.7, 0.61803) - 0.5) * 0.16
      let f = calc.max(1.0, calc.pow(10, lf))
      if f < 6 { f = calc.round(f) }
      mark(P, X(r), Y(f), kind: "plus", color: rd, size: 7, width: 1.8)
    }
  }
  // Python 散点
  for r in range(1, 261) {
    let base = interp(pt, r)
    let n = if r < 30 { 1 } else if r < 120 { 2 } else { 3 }
    for j in range(n) {
      let lf = base + (fr(r * 2.7 + j * 5.3, 0.5918) - 0.5) * 0.16
      let f = calc.max(1.0, calc.pow(10, lf))
      if f < 6 { f = calc.round(f) }
      mark(P, X(r), Y(f), kind: "plus", color: cy, size: 7, width: 1.8)
    }
  }

  // 左下角图例
  draw.rect(P(170, 570), P(196, 596), fill: rd, stroke: (paint: black, thickness: 1.6pt))
  T(P, 206, 583, "Java", size: 10, anchor: "west")
  draw.rect(P(170, 606), P(196, 632), fill: cy, stroke: (paint: black, thickness: 1.6pt))
  T(P, 206, 619, "Python", size: 10, anchor: "west")
})
