// 图 6.2 ridge、LASSO 与 elastic net 约束域的对比
// 手写 CeTZ 矢量图；数据坐标由原图像素量取。画布 679×646。
#import "/fig_kit.typ": *

#fig(679, 646, (u, p) => {
  let f = n => fpt(n, u)
  boxr(p, 76, 37, 675, 574, stroke: 0.7pt + blk)
  txt(p, 375.5, 13, [弹性网络], size: f(29), anchor: "center", fill: blk, weight: "bold")
  txt(p, 375.5, 622, [特征分量 x_1], size: f(26), anchor: "center")
  txt(p, 32, 305.5, [特征分量 x_2], size: f(26), rot: -90deg)
  seg(p, (143, 574), (143, 582), lw: 0.7pt)
  txt(p, 143, 594, [-4], size: f(18))
  seg(p, (260, 574), (260, 582), lw: 0.7pt)
  txt(p, 260, 594, [-2], size: f(18))
  seg(p, (376, 574), (376, 582), lw: 0.7pt)
  txt(p, 376, 594, [0], size: f(18))
  seg(p, (493, 574), (493, 582), lw: 0.7pt)
  txt(p, 493, 594, [2], size: f(18))
  seg(p, (610, 574), (610, 582), lw: 0.7pt)
  txt(p, 610, 594, [4], size: f(18))
  seg(p, (68, 540), (76, 540), lw: 0.7pt)
  txt(p, 52, 540, [-4], size: f(18), rot: -90deg)
  seg(p, (68, 465), (76, 465), lw: 0.7pt)
  txt(p, 52, 465, [-2], size: f(18), rot: -90deg)
  seg(p, (68, 390), (76, 390), lw: 0.7pt)
  txt(p, 52, 390, [0], size: f(18), rot: -90deg)
  seg(p, (68, 315), (76, 315), lw: 0.7pt)
  txt(p, 52, 315, [2], size: f(18), rot: -90deg)
  seg(p, (68, 240), (76, 240), lw: 0.7pt)
  txt(p, 52, 240, [4], size: f(18), rot: -90deg)
  // 坐标轴
  seg(p, (76, 390), (675, 390), lw: 0.9pt, color: lgry)
  seg(p, (376, 37), (376, 574), lw: 0.9pt, color: lgry)
  // 岭回归约束（圆）
  let circ_pts = ()
  for k in range(0, 120) {
    let a = k * 3deg
    circ_pts.push((376 + 233 * calc.cos(a), 390 - 150 * calc.sin(a)))
  }
  poly(p, circ_pts, lw: 1.2pt, color: blk, close: true)
  // LASSO 约束（菱形）
  poly(p, ((143, 390), (376, 240), (610, 390), (376, 540)), lw: 1.2pt, color: rgb(60, 80, 160), close: true)
  // elastic net 约束（介于菱形与圆之间）
  let en = ()
  for k in range(0, 120) {
    let a = k * 3deg
    let cx = calc.cos(a)
    let sy = calc.sin(a)
    let ex = if cx >= 0 { calc.pow(cx, 0.62) } else { -calc.pow(-cx, 0.62) }
    let ey = if sy >= 0 { calc.pow(sy, 0.62) } else { -calc.pow(-sy, 0.62) }
    en.push((376 + 233 * ex, 390 - 150 * ey))
  }
  poly(p, en, lw: 1.5pt, color: rgb(240, 160, 30), close: true)
  // 图例
  boxr(p, 83, 48, 240, 115, stroke: 0.7pt + blk)
  seg(p, (95, 64), (118, 64), lw: 1.2pt, color: blk)
  txt(p, 124, 64, [岭], size: f(18), anchor: "west")
  seg(p, (95, 82), (118, 82), lw: 1.2pt, color: rgb(60, 80, 160))
  txt(p, 124, 82, [LASSO], size: f(18), anchor: "west")
  seg(p, (95, 100), (118, 100), lw: 1.5pt, color: rgb(240, 160, 30))
  txt(p, 124, 100, [弹性网络], size: f(18), anchor: "west")

})
