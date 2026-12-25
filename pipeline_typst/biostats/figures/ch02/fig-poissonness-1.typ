// 图 2.24 —— 泊松模型评估的 Poissonness 图（原图 640×800，base R 风格）
// 实心/空心点表示分布变形计数的观测值与理论值；红色回归线的斜率/截距与 ML 估计标注在图内。
#import "/figures/_vec_common.typ": *
#let W = 640
#let H = 800
#let u = 8 / W

#fig(W, H, u, P => {
  let bx0 = 130
  let bx1 = 573
  let by0 = 130
  let by1 = 637
  // 映射：x 0..4 → 155..565；y 0 at 225，-1 at 347.5（122.5 px/单位）
  let x(v) = 155 + v * 102.5
  let y(v) = 225 - v * 122.5
  bpanel(P, bx0, by0, bx1, by1, sw: 1.2pt)
  // 刻度与标签
  for v in range(5) {
    seg(P, x(v), by1, x(v), by1 + 9, sw: 0.9pt)
    t(P, x(v), by1 + 21, str(v), size: 11pt, anchor: "center")
  }
  for (v, lab) in ((-3, "-3"), (-2, "-2"), (-1, "-1"), (0, "0")) {
    seg(P, bx0, y(v), bx0 - 9, y(v), sw: 0.9pt)
    t(P, bx0 - 14, y(v), lab, size: 11pt, anchor: "center", rot: 90deg)
  }
  t(P, 350, 765, "数量 of occurrences", size: 12pt, anchor: "center")
  t(P, 45, 390, "Distribution metametamer", size: 12pt, anchor: "center", rot: 90deg)
  t(P, 350, 45, "Poissonness plot", size: 13pt, weight: "bold", anchor: "center")
  // 红色回归线 y = -1.043 - 0.058 x
  seg(P, x(-0.15), y(-1.043 - 0.058 * -0.15), x(4.15), y(-1.043 - 0.058 * 4.15), paint: rgb("#E0355A"), sw: 1.8pt)
  // 观测值（实心点）与期望值（空心圆），x = 0..4
  let obs = (-0.68, -1.05, -1.82, -1.88, -1.05)
  let exp = (-0.72, -1.08, -1.80, -1.65, -0.68)
  for k in range(5) {
    cr(P, x(k), y(obs.at(k)), 6.2 * u, fill: black)
    cr(P, x(k), y(exp.at(k)), 7.4 * u, fill: white, paint: black, sw: 1.3pt)
  }
  // 虚线误差棒
  let bars = ((-0.08, -1.15), (-0.40, -1.55), (-1.20, -2.40), (-0.55, -3.20), (0.60, -2.70))
  for k in range(5) {
    let (ytop, ybot) = bars.at(k)
    seg(P, x(k), y(ytop), x(k), y(ybot), paint: black, sw: 1.3pt, dash: (4pt, 3pt))
  }
  // 文本注释
  t(P, 150, 405, "slope = -0.058", size: 11pt, anchor: "start")
  t(P, 150, 450, "intercept = -1.043", size: 11pt, anchor: "start")
  t(P, 130, 540, "lambda : ML = 0.699", size: 11pt, anchor: "start")
  t(P, 130, 590, "exp(slope) = 0.944", size: 11pt, anchor: "start")
}, size: 8pt)
