#import "../_vec_common.typ": *
// SmoothLineP134h7：三维散点 + 一条黑色光滑主曲线
#fig(980, 834, 11 / 980, P => {
  let st = (paint: rgb("#555555"), thickness: 0.6pt)
  // 立方体透视线框
  draw.line(P(170, 400), P(455, 505), P(760, 290), P(465, 185), closed: true, stroke: st)
  draw.line(P(170, 400), P(170, 690), P(440, 800), P(455, 505), stroke: st)
  draw.line(P(440, 800), P(745, 585), P(760, 290), stroke: st)
  draw.line(P(465, 185), P(470, 470), P(455, 505), stroke: st)
  draw.line(P(470, 470), P(760, 290), stroke: st)
  draw.line(P(170, 690), P(470, 470), stroke: st)
  draw.line(P(745, 585), P(470, 470), stroke: st)

  let cols = (rgb("#e41a1c"), rgb("#4daf4a"), rgb("#377eb8"), rgb("#984ea3"), rgb("#ff7f00"))
  // 左侧竖直密集点云（紫/橙/蓝）
  for k in range(300) {
    let q = k / 299
    let x = 250 + 45 * calc.sin(k * 0.7) + 30 * q
    let y = 250 + 300 * q + 25 * calc.cos(k * 1.9)
    let c = if calc.rem(k, 4) == 0 { cols.at(3) } else if calc.rem(k, 4) == 1 { cols.at(4) } else if calc.rem(k, 4) == 2 { cols.at(2) } else { cols.at(1) }
    draw.circle(P(x, y), radius: 1.7pt, fill: c, stroke: none)
  }
  // 中部散布的蓝/绿/橙点
  for k in range(200) {
    let x = 380 + 130 * calc.sin(k * 0.61) + 40 * calc.cos(k * 0.23)
    let y = 400 + 110 * calc.cos(k * 0.47) + 30 * calc.sin(k * 1.1)
    let c = if calc.rem(k, 3) == 0 { cols.at(2) } else if calc.rem(k, 3) == 1 { cols.at(1) } else { cols.at(4) }
    draw.circle(P(x, y), radius: 1.6pt, fill: c, stroke: none)
  }
  // 右侧红色上翘臂
  for k in range(150) {
    let q = k / 149
    let x = 520 + 210 * q + 8 * calc.sin(k * 1.3)
    let y = 470 + 60 * calc.sin(q * 3.1) - 220 * q * q
    draw.circle(P(x, y), radius: 1.8pt, fill: if q > 0.65 { cols.at(0) } else { cols.at(1) }, stroke: none)
  }
  // 黑色光滑主曲线（沿点云脊线）
  let curve = ()
  for i in range(41) {
    let q = i / 40
    let x = 285 + 280 * q + 80 * q * q
    let y = 560 - 330 * q + 80 * calc.sin(q * 3.14159)
    curve.push(P(x, y))
  }
  draw.line(..curve, stroke: (paint: black, thickness: 3.2pt, cap: "round", join: "round"))

  // 坐标轴文字与刻度
  t(P, 130, 340, [10], size: 5.5pt)
  t(P, 255, 245, [5], size: 5.5pt)
  t(P, 355, 210, [0], size: 5.5pt)
  t(P, 445, 180, [-5], size: 5.5pt)
  t(P, 530, 160, [-10], size: 5.5pt)
  t(P, 610, 135, [-15], size: 5.5pt)
  t(P, 700, 110, [-20], size: 5.5pt)
  t(P, 820, 290, [1], size: 5.5pt)
  t(P, 820, 370, [0], size: 5.5pt)
  t(P, 820, 440, [-1], size: 5.5pt)
  t(P, 795, 500, [Axis4], size: 6.5pt)
  t(P, 700, 570, [-2], size: 5.5pt)
  t(P, 720, 610, [-1], size: 5.5pt)
  t(P, 750, 650, [0], size: 5.5pt)
  t(P, 780, 690, [1], size: 5.5pt)
  t(P, 810, 730, [2], size: 5.5pt)
  t(P, 815, 760, [3], size: 5.5pt)
  t(P, 700, 640, [Axis3], size: 6.5pt)
  t(P, 590, 560, [Axis1], size: 6.5pt)
})
