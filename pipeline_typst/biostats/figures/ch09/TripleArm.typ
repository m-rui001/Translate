#import "../_vec_common.typ": *
// TripleArm：三维排序散点（三条"臂"状点云，颜色按聚类分组）
#fig(844, 738, 10.5 / 844, P => {
  // 三维坐标系投影（手写轴顶点，模拟原图透视盒）
  let O = (430, 610)
  let A = (115, 470)   // Axis1 左
  let B = (560, 250)   // Axis3 远
  let C = (735, 470)   // Axis4 右
  let D = (135, 300)
  let E = (575, 300)
  let F = (755, 520)

  // 立方体线框
  let st = (paint: rgb("#555555"), thickness: 0.6pt)
  draw.line(P(115, 470), P(430, 610), P(735, 470), P(430, 340), closed: true, stroke: st) // 底面
  draw.line(P(115, 470), P(300, 330), P(610, 330), P(735, 470), stroke: st) // 带上沿
  draw.line(P(430, 610), P(530, 500), P(735, 470), P(430, 340), stroke: st)
  draw.line(P(300, 330), P(430, 340), P(610, 330), stroke: st)

  // 点云：点按参数曲线分布，颜色分段（红/绿/蓝/紫/橙）
  // 三条臂从共同中心 (430, 470) 伸展
  let cols = (rgb("#e41a1c"), rgb("#4daf4a"), rgb("#377eb8"), rgb("#984ea3"), rgb("#ff7f00"))
  // 臂 1：向左上
  for k in range(150) {
    let q = k / 149
    let x = 430 - 290 * q + 12 * calc.sin(k * 1.7)
    let y = 470 - 250 * q + 8 * calc.cos(k * 2.3)
    let c = if q < 0.25 { cols.at(0) } else if q < 0.5 { cols.at(1) } else if q < 0.75 { cols.at(2) } else { cols.at(3) }
    draw.circle(P(x, y), radius: 1.8pt, fill: c, stroke: none)
  }
  // 臂 2：向左下
  for k in range(120) {
    let q = k / 119
    let x = 430 - 300 * q + 10 * calc.sin(k * 1.3)
    let y = 470 + 110 * q + 8 * calc.cos(k * 1.9)
    let c = if q < 0.3 { cols.at(1) } else if q < 0.65 { cols.at(2) } else { cols.at(0) }
    draw.circle(P(x, y), radius: 1.8pt, fill: c, stroke: none)
  }
  // 臂 3：向右前（紫色密集）
  for k in range(260) {
    let q = k / 259
    let x = 430 + 240 * q + 14 * calc.sin(k * 0.9) + 6 * calc.sin(k * 3.1)
    let y = 470 + 15 * q + 40 * q * calc.sin(k * 0.7) + 14 * calc.cos(k * 1.7)
    let c = if q < 0.35 { cols.at(2) } else if q < 0.7 { cols.at(3) } else { cols.at(4) }
    draw.circle(P(x, y), radius: 1.7pt, fill: c, stroke: none)
  }

  // 轴标签
  t(P, 150, 500, [Axis1], size: 7pt)
  t(P, 590, 190, [Axis4], size: 7pt)
  t(P, 150, 330, [Axis3], size: 7pt)
  // 轴刻度
  for (i, v) in ("-2", "-1", "0", "1", "2", "3").enumerate() {
    t(P, 190 + i * 30, 668, v, size: 5.5pt, anchor: "center")
    t(P, 690 - i * 28, 318 + i * 0, v, size: 5.5pt, anchor: "center")
  }
  t(P, 770, 410, [-20], size: 5.5pt)
  t(P, 770, 450, [-15], size: 5.5pt)
  t(P, 770, 490, [-10], size: 5.5pt)
  t(P, 690, 530, [-5], size: 5.5pt)
})
