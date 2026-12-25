// 图 5.52　供应商生存率（阶梯曲线；红线为估计值，青色虚线为 95% 置信区间）
#import "kit_es.typ": *

#let W = 761
#let H = 755
#let step_curve(P, xs, ys, color, width: 1.5, dash: none) = {
  for i in range(xs.len() - 1) {
    draw.line(P(xs.at(i), ys.at(i)), P(xs.at(i + 1), ys.at(i)), stroke: (paint: color, thickness: width, dash: dash))
    draw.line(P(xs.at(i + 1), ys.at(i)), P(xs.at(i + 1), ys.at(i + 1)), stroke: (paint: color, thickness: width, dash: dash))
  }
  draw.line(P(xs.at(xs.len() - 1), ys.last()), P(724, ys.last()), stroke: (paint: color, thickness: width, dash: dash))
}
#escanvas(W, H, 10cm, (P, u) => {
  draw.line(P(137, 660), P(724, 660), stroke: (paint: black, thickness: 1.2pt))
  draw.line(P(137, 660), P(137, 36), stroke: (paint: black, thickness: 1.2pt))
  for (x, lab) in ((137, "0"), (220, "1"), (304, "2"), (388, "3"), (472, "4"), (556, "5"), (640, "6"), (724, "7")) {
    draw.line(P(x, 660), P(x, 665), stroke: (paint: black, thickness: 1.1pt))
    T(P, x, 673, lab, size: 11, anchor: "north")
  }
  for (y, lab) in ((660, "0.0"), (535, "0.2"), (411, "0.4"), (286, "0.6"), (162, "0.8"), (37, "1.0")) {
    draw.line(P(131, y), P(137, y), stroke: (paint: black, thickness: 1.1pt))
    T(P, 125, y, lab, size: 11, anchor: "east")
  }
  T(P, 430, 710, "年", size: 13, anchor: "north")
  TY(P, 42, 350, "供应商存续", size: 13)
  // 上下置信区间
  step_curve(P, (137, 220, 304, 388, 472, 556, 640, 724), (37, 98, 174, 246, 341, 628, 633, 633), rgb("#00e0e0"), width: 1.2, dash: "dashed")
  step_curve(P, (137, 220, 304, 388, 472, 556, 640, 724), (37, 122, 198, 270, 371, 648, 649, 649), rgb("#00e0e0"), width: 1.2, dash: "dashed")
  // 中心估计阶梯线
  step_curve(P, (137, 220, 304, 388, 472, 556, 640, 724), (37, 110, 186, 258, 356, 636, 641, 641), rgb("#e00000"), width: 1.4)
})
