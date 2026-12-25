#import "../_vec_common.typ": *
// 约束排序（CMDS）第一层二维图：C 形点云，颜色代表聚类分组
#fig(800, 800, 11.5 / 800, P => {
  // ggplot 风格灰底与白色网格
  gpanel(P, 60, 40, 780, 740, xg: (160, 300, 440, 580, 720), yg: (165, 350, 535, 675))
  // 坐标轴标注与刻度
  t(P, 420, 785, [L1_PCo1], size: 9pt, anchor: "center")
  t(P, 28, 450, [L1_PCo2], size: 9pt, anchor: "center", rot: -90deg)
  for (x, s) in ((95, [-200]), (245, [-100]), (400, [0]), (550, [100]), (700, [200])) {
    t(P, x, 760, s, size: 9pt, anchor: "center")
  }
  for (y, s) in ((165, [100]), (350, [0]), (520, [-100])) {
    t(P, 45, y, s, size: 9pt, anchor: "end")
  }
  let cs = (rgb("#e41a1c"), rgb("#377eb8"), rgb("#4daf4a"), rgb("#ff7f00"), rgb("#984ea3"))
  // 红色臂（左上）
  for k in range(240) {
    let a = 0.55 + 1.35 * k / 239
    let r = 1 + 0.12 * calc.sin(k * 1.7)
    let x = 420 - 265 * r * calc.cos(a - 0.9)
    let y = 380 - 110 * r * calc.sin(a) - 55 * calc.sin(k * 0.9)
    draw.circle(P(x, y), radius: 2.4pt, fill: cs.at(0), stroke: none)
  }
  // 右侧大弧（绿/蓝/紫/橙混合）
  for k in range(520) {
    let q = k / 519
    let a = -0.5 - 2.4 * q
    let r = 1 + 0.16 * calc.sin(k * 1.3)
    let x = 470 + 250 * r * calc.cos(a)
    let y = 370 + 300 * r * calc.sin(a)
    let c = if calc.rem(k, 4) == 0 { cs.at(1) } else if calc.rem(k, 4) == 1 { cs.at(2) } else if calc.rem(k, 4) == 2 { cs.at(4) } else { cs.at(3) }
    // 颜色随区域渐变：右侧下部偏紫
    let cc = if y < 430 and q < 0.55 { cs.at(4) } else { c }
    draw.circle(P(x, y), radius: 2.3pt, fill: cc, stroke: none)
  }
  // 左下蓝色簇
  for k in range(220) {
    let x = 250 - 160 * calc.sin(k * 0.71) * calc.sin(k * 0.13)
    let y = 580 + 55 * calc.cos(k * 1.13) - 25 * calc.sin(k * 0.31)
    let c = if k < 150 { cs.at(1) } else if k < 190 { cs.at(2) } else { cs.at(4) }
    draw.circle(P(x, y), radius: 2.3pt, fill: c, stroke: none)
  }
  // 底部连接带
  for k in range(120) {
    let q = k / 119
    let x = 330 + 180 * q
    let y = 580 - 100 * q + 25 * calc.sin(k * 1.1)
    draw.circle(P(x, y), radius: 2.2pt, fill: cs.at(4), stroke: none)
  }
})
