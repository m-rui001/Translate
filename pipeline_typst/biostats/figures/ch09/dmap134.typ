#import "../_vec_common.typ": *
// dmap134：三维散点（U 形点云），Axis1/Axis3/Axis4
#fig(878, 836, 10.8 / 878, P => {
  let st = (paint: rgb("#606060"), thickness: 0.6pt)
  // 透视长方体线框
  draw.line(P(300, 640), P(660, 760), P(690, 420), P(370, 330), closed: true, stroke: st)
  draw.line(P(300, 640), P(270, 380), P(560, 280), P(690, 420), stroke: st)
  draw.line(P(660, 760), P(600, 480), P(560, 280), stroke: st)
  draw.line(P(270, 380), P(370, 330), stroke: st)
  draw.line(P(600, 480), P(690, 420), stroke: st)

  let cols = (rgb("#e41a1c"), rgb("#4daf4a"), rgb("#377eb8"), rgb("#984ea3"), rgb("#ff7f00"))
  // 底部 U 形点带：从左侧 (300,560) 下弯到 (470,690) 再向右上 (640,520)
  for k in range(320) {
    let q = k / 319
    let x = 300 + 360 * q + 14 * calc.sin(k * 1.9) + 8 * calc.sin(k * 0.37)
    let y = 540 + 170 * calc.sin(q * 3.14159) - 120 * q * q + 16 * calc.cos(k * 2.3)
    let c = if q < 0.3 { cols.at(0) } else if q < 0.55 { cols.at(1) } else if q < 0.8 { cols.at(2) } else { cols.at(4) }
    draw.circle(P(x, y), radius: 1.7pt, fill: c, stroke: none)
  }
  // 右侧向上红色臂
  for k in range(130) {
    let q = k / 129
    let x = 640 - 20 * q + 10 * calc.sin(k * 1.4)
    let y = 500 - 150 * q + 8 * calc.cos(k * 2.1)
    draw.circle(P(x, y), radius: 1.8pt, fill: cols.at(0), stroke: none)
  }
  // 左中部上升的混合点云（紫/蓝/绿）
  for k in range(160) {
    let q = k / 159
    let x = 300 - 60 * q + 30 * calc.sin(k * 0.8)
    let y = 520 - 130 * q + 24 * calc.cos(k * 1.5)
    let c = if calc.rem(k, 3) == 0 { cols.at(3) } else if calc.rem(k, 3) == 1 { cols.at(2) } else { cols.at(1) }
    draw.circle(P(x, y), radius: 1.6pt, fill: c, stroke: none)
  }
  // 坐标轴标签与刻度
  t(P, 700, 400, [Axis4], size: 7pt)
  t(P, 745, 480, [Axis3], size: 7pt)
  t(P, 649, 400, [2], size: 5.5pt)
  t(P, 649, 440, [1], size: 5.5pt)
  t(P, 649, 480, [0], size: 5.5pt)
  t(P, 649, 520, [-1], size: 5.5pt)
  t(P, 649, 560, [-2], size: 5.5pt)
  t(P, 220, 620, [1], size: 5.5pt)
  t(P, 250, 660, [0], size: 5.5pt)
  t(P, 285, 700, [-1], size: 5.5pt)
  t(P, 330, 725, [-2], size: 5.5pt)
  t(P, 580, 750, [10], size: 5.5pt)
  t(P, 640, 710, [5], size: 5.5pt)
  t(P, 680, 680, [0], size: 5.5pt)
  t(P, 700, 650, [-5], size: 5.5pt)
  t(P, 720, 620, [-10], size: 5.5pt)
  t(P, 760, 590, [-15], size: 5.5pt)
})
