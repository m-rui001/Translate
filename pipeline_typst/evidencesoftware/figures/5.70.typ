// 图 5.70　持续演进率随年份的阶梯曲线
// 原图：figures/5.70.png（749×754）
// 说明：红色实线为估计值，上下青色虚线为置信带；横轴 0–8 年，纵轴 0–0.8。
#import "kit_es.typ": *

#let steps(P, pts, color, X, Y, width: 1.3, dash: none) = {
  let path = ()
  for i in range(pts.len()) {
    let (t, v) = pts.at(i)
    if i > 0 {
      let (tp, vp) = pts.at(i - 1)
      path.push((t, vp))
    }
    path.push((t, v))
  }
  line(P, path.map(p => (X(p.at(0)), Y(p.at(1)))), color: color, width: width, dash: dash)
}

#let W = 749
#let H = 754
#escanvas(W, H, 10cm, (P, u) => {
  let X(t) = lin(t, 0, 8, 130, 720)
  let Y(t) = lin(t, 0, 0.8, 640, 32)
  axis-y(P, 130, 640, 32, Y, ((0.0, "0.0"), (0.2, "0.2"), (0.4, "0.4"), (0.6, "0.6"), (0.8, "0.8")), len: 6, labdx: 6, size: 11)
  axis-x(P, 130, 640, 720, X, ((0, "0"), (2, "2"), (4, "4"), (6, "6"), (8, "8")), len: 6, labdy: 8, size: 11)
  TY(P, 46, 335, "持续演进", size: 11)
  T(P, 425, 730, "年", size: 13, anchor: "north")

  // 中心估计（红实线）
  steps(P, ((0, 0.65), (1, 0.49), (2, 0.39), (3, 0.29), (4, 0.21), (5, 0.15), (6, 0.105), (8, 0.105)), rgb("#e00000"), X, Y, width: 1.4)
  // 上置信带
  steps(P, ((0, 0.665), (1, 0.50), (2, 0.40), (3, 0.30), (4, 0.22), (5, 0.16), (6, 0.12), (8, 0.12)), cyan, X, Y, width: 1.2, dash: "dashed")
  // 下置信带
  steps(P, ((0, 0.635), (1, 0.475), (2, 0.375), (3, 0.275), (4, 0.195), (5, 0.135), (6, 0.09), (8, 0.09)), cyan, X, Y, width: 1.2, dash: "dashed")
})
