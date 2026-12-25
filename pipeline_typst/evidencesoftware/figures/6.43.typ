// 图 6.43　不同实现中三类（手动/blackbox/两者）的数量（堆叠柱状图）
// 原图：figures/6.43.png（769×777）
// 说明：横轴为实现编号 1–9，纵轴为数量（0–35）；每根柱由粉（手动）、
// 绿（blackbox）、蓝（两者）三段堆叠。
#import "kit_es.typ": *

#let W = 769
#let H = 777
#escanvas(W, H, 10cm, (P, u) => {
  let Y(v) = 675 - v * 18.2
  let x0 = 160
  let step = 62.5
  let bw = 50
  // 坐标轴
  draw.line(P(x0, 675), P(x0, 35), stroke: (paint: black, thickness: 1.3pt))
  draw.line(P(x0, 675), P(740, 675), stroke: (paint: black, thickness: 1.3pt))
  for k in range(9) {
    let cx = 190 + k * step
    draw.line(P(cx, 675), P(cx, 664), stroke: (paint: black, thickness: 1.2pt))
    T(P, cx, 688, str(k + 1), size: 11, anchor: "north")
  }
  for v in range(0, 36, step: 5) {
    draw.line(P(x0, Y(v)), P(x0 + 12, Y(v)), stroke: (paint: black, thickness: 1.2pt))
    T(P, x0 - 10, Y(v), str(v), size: 11, anchor: "east")
  }
  TY(P, 64, 355, "数量", size: 11)
  T(P, 445, 735, "实现", size: 11, anchor: "north")

  let manual = rgb("#e890a8")
  let blackbox = rgb("#78c078")
  let both = rgb("#78a8e0")
  let data = ((4, 1, 0), (3, 1, 0), (1, 7, 0), (2, 2, 0), (12, 3, 18), (7, 3, 0), (7, 3, 0), (11, 0, 1), (5, 0, 0))
  for k in range(9) {
    let xa = 190 + k * step - bw / 2
    let xb = xa + bw
    let d = data.at(k)
    let v0 = 0
    let segs = ((manual, d.at(0)), (blackbox, d.at(1)), (both, d.at(2)))
    for s in segs {
      let col = s.at(0)
      let h = s.at(1)
      if h > 0 {
        draw.rect(P(xa, Y(v0 + h)), P(xb, Y(v0)), fill: col, stroke: (paint: black, thickness: 1.8pt))
        v0 = v0 + h
      }
    }
  }

  // 左上角图例
  let items = ((manual, "手动"), (blackbox, "blackbox"), (both, "两者"))
  for i in range(items.len()) {
    let yy = 78 + i * 40
    draw.rect(P(170, yy - 14), P(198, yy + 14), fill: items.at(i).at(0), stroke: (paint: black, thickness: 1.8pt))
    T(P, 220, yy, items.at(i).at(1), size: 10.5, anchor: "west")
  }
})
