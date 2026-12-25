// 图 6.34　各编程语言在“已编译/已执行/输出正确”三阶段的比例（分组柱状图）
// 原图：figures/6.34.png（683×722）
// 说明：三组各 10 根柱，颜色对应右侧图例中的 10 种语言。
#import "kit_es.typ": *

#let W = 683
#let H = 722
#escanvas(W, H, 9.5cm, (P, u) => {
  let Y(v) = 648 - v * 1300.0
  // 坐标轴
  draw.line(P(72, 648), P(72, 12), stroke: (paint: black, thickness: 1.2pt))
  draw.line(P(72, 648), P(670, 648), stroke: (paint: black, thickness: 1.2pt))
  for (v, lab) in ((0.0, "0.0"), (0.1, "0.1"), (0.2, "0.2"), (0.3, "0.3"), (0.4, "0.4")) {
    let py = Y(v)
    draw.line(P(72, py), P(82, py), stroke: (paint: black, thickness: 1.1pt))
    T(P, 62, py, lab, size: 8.5, anchor: "east")
  }
  for (x, lab) in ((210, "已编译"), (400, "已执行"), (575, "输出正确")) {
    T(P, x, 682, lab, size: 11, anchor: "north")
  }

  let cols = (rgb("#e00000"), rgb("#ff8000"), rgb("#f0f000"), rgb("#40e000"), rgb("#00e060"), rgb("#00e0f0"), rgb("#2060e0"), rgb("#6020e0"), rgb("#c000e0"), rgb("#e00060"))
  let names = ("rb", "php", "js", "py", "pl", "c", "cpp", "hs", "cs", "java")
  let g1 = (0.465, 0.455, 0.447, 0.412, 0.394, 0.288, 0.194, 0.184, 0.182, 0.166)
  let g2 = (0.286, 0.374, 0.205, 0.232, 0.284, 0.191, 0.118, 0.169, 0.157, 0.142)
  let g3 = (0.137, 0.043, 0.048, 0.084, 0.087, 0.091, 0.036, 0.032, 0.068, 0.048)
  let bw = 13.5
  let step = 18.6
  for (gi, vals) in ((0, g1), (1, g2), (2, g3)) {
    let x0 = 92 + gi * 196.5
    for i in range(10) {
      let xa = x0 + i * step
      draw.rect(P(xa, Y(vals.at(i))), P(xa + bw, 648), fill: cols.at(i), stroke: (paint: black, thickness: 0.9pt))
    }
  }

  // 右上角图例
  for i in range(10) {
    let yy = 53 + i * 38
    draw.rect(P(540, yy - 13), P(572, yy + 13), fill: cols.at(i), stroke: (paint: black, thickness: 1.6pt))
    T(P, 592, yy, names.at(i), size: 11, anchor: "west")
  }
})
