// 图 7.3 深度 d=2 的全连接网络的判别区域
// 手写 CeTZ 矢量图；数据坐标由原图像素量取。画布 679×688。
#import "/fig_kit.typ": *

#fig(679, 688, (u, p) => {
  let f = n => fpt(n, u)
  boxr(p, 75, 51, 666, 626, stroke: 0.7pt + blk)
  txt(p, 370.5, 27, [深度 d=2 的深前馈网络], size: f(30), anchor: "center", fill: blk, weight: "bold")
  txt(p, 370.5, 674, [x1], size: f(26), anchor: "center")
  txt(p, 31, 338.5, [x2], size: f(26), rot: -90deg)
  seg(p, (76, 626), (76, 634), lw: 0.7pt)
  txt(p, 76, 646, [-1], size: f(18))
  seg(p, (223, 626), (223, 634), lw: 0.7pt)
  txt(p, 223, 646, [-0.5], size: f(18))
  seg(p, (371, 626), (371, 634), lw: 0.7pt)
  txt(p, 371, 646, [0], size: f(18))
  seg(p, (518, 626), (518, 634), lw: 0.7pt)
  txt(p, 518, 646, [0.5], size: f(18))
  seg(p, (665, 626), (665, 634), lw: 0.7pt)
  txt(p, 665, 646, [1], size: f(18))
  seg(p, (67, 195), (75, 195), lw: 0.7pt)
  txt(p, 51, 195, [0.5], size: f(18), rot: -90deg)
  seg(p, (67, 338.5), (75, 338.5), lw: 0.7pt)
  txt(p, 51, 338.5, [0.0], size: f(18), rot: -90deg)
  seg(p, (67, 482), (75, 482), lw: 0.7pt)
  txt(p, 51, 482, [-0.5], size: f(18), rot: -90deg)
  // 背景为黄色，中心为红色正方形（[-0.5,0.5]^2），边缘有橙色过渡带
  let sx = (665 - 76) / 2
  let sy = (626 - 51) / 2
  let cx = 371
  let cy = 338.5
  boxr(p, cx - 0.5 * sx - 14, cy - 0.5 * sy - 14, cx + 0.5 * sx + 14, cy + 0.5 * sy + 14, fill: rgb(248, 170, 30), stroke: none)
  boxr(p, cx - 0.5 * sx, cy - 0.5 * sy, cx + 0.5 * sx, cy + 0.5 * sy, fill: rgb(237, 50, 35), stroke: none)

})
