// 图 5.2 三维拟合曲面与响应变量示意
// 手写 CeTZ 矢量图；画布 684×659。
#import "/fig_kit.typ": *

#fig(684, 659, (u, p) => {
  let f = n => fpt(n, u)
  // 三维立方体线框与内部拟合曲面（i=1,2,3 三个坐标轴）
  let O = (240, 560)
  let A = (40, 470)
  let B = (560, 470)
  let C = (330, 600)
  let D = (360, 80)
  // 立方体棱
  seg(p, O, A, lw: 1.2pt, color: blk)
  seg(p, O, B, lw: 1.2pt, color: blk)
  seg(p, O, C, lw: 1.2pt, color: blk)
  seg(p, A, D, lw: 1.2pt, color: blk)
  seg(p, B, (620, 210), lw: 1.2pt, color: blk)
  seg(p, D, (620, 210), lw: 1.2pt, color: blk)
  seg(p, A, (100, 120), lw: 1.0pt, color: blk, dash: (4pt, 3pt))
  seg(p, (100, 120), (360, 80), lw: 1.0pt, color: blk)
  seg(p, (100, 120), (240, 560), lw: 1.0pt, color: blk, dash: (4pt, 3pt))
  seg(p, (360, 80), (330, 600), lw: 1.0pt, color: blk)
  seg(p, C, (620, 210), lw: 1.0pt, color: blk, dash: (4pt, 3pt))
  txt(p, 30, 540, [i=3], size: f(36))
  txt(p, 240, 625, [i=2], size: f(36))
  txt(p, 520, 630, [i=1], size: f(36))
  // 拟合曲面网格（紫红色线框）
  let du = 14
  for a in range(0, 15) {
    let pts1 = ()
    let pts2 = ()
    for b in range(0, 15) {
      let s = a / 14.0
      let t = b / 14.0
      let basex = 120 + 440 * s + 60 * t
      let basey = 520 - 210 * s - 120 * t + 90 * s * s
      pts1.push((basex, basey))
      pts2.push((120 + 440 * t + 60 * s, 520 - 210 * t - 120 * s + 90 * t * t))
    }
    poly(p, pts1, lw: 0.8pt, color: rgb(150, 60, 140))
    poly(p, pts2, lw: 0.8pt, color: rgb(150, 60, 140))
  }
  // 样本点 Y 与投影到流形上的点（连接线）
  seg(p, (520, 290), (466, 359), lw: 2.2pt, color: rgb(60, 90, 170))
  circ(u, p, 520, 290, 16, fill: rgb(120, 210, 210), stroke: none)
  circ(u, p, 466, 359, 12, fill: rgb(170, 232, 232), stroke: none)
  txt(p, 555, 280, [Y], size: f(46), fill: rgb(40, 120, 120))

})
