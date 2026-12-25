// 图 6.5 软阈值算子（soft-thresholding）
// 手写 CeTZ 矢量图；数据坐标由原图像素量取。画布 879×846。
#import "/fig_kit.typ": *

#fig(879, 846, (u, p) => {
  let f = n => fpt(n, u)
  boxr(p, 47, 55, 875, 796, stroke: 0.7pt + blk)
  txt(p, 461, 31, [软阈值算子], size: f(34), anchor: "center", fill: blk, weight: "bold")
  seg(p, (85, 796), (85, 804), lw: 0.7pt)
  txt(p, 85, 816, [-20], size: f(24))
  seg(p, (273, 796), (273, 804), lw: 0.7pt)
  txt(p, 273, 816, [-10], size: f(24))
  seg(p, (461, 796), (461, 804), lw: 0.7pt)
  txt(p, 461, 816, [0], size: f(24))
  seg(p, (649, 796), (649, 804), lw: 0.7pt)
  txt(p, 649, 816, [10], size: f(24))
  seg(p, (837, 796), (837, 804), lw: 0.7pt)
  txt(p, 837, 816, [20], size: f(24))
  seg(p, (39, 55), (47, 55), lw: 0.7pt)
  txt(p, 23, 55, [20], size: f(24), rot: -90deg)
  seg(p, (39, 239), (47, 239), lw: 0.7pt)
  txt(p, 23, 239, [10], size: f(24), rot: -90deg)
  seg(p, (39, 425.5), (47, 425.5), lw: 0.7pt)
  txt(p, 23, 425.5, [0], size: f(24), rot: -90deg)
  seg(p, (39, 612), (47, 612), lw: 0.7pt)
  txt(p, 23, 612, [-10], size: f(24), rot: -90deg)
  seg(p, (39, 796), (47, 796), lw: 0.7pt)
  txt(p, 23, 796, [-20], size: f(24), rot: -90deg)
  // 坐标轴
  seg(p, (47, 425.5), (875, 425.5), lw: 1.4pt)
  seg(p, (461, 55), (461, 796), lw: 1.4pt)
  // 恒等线
  seg(p, (52, 787), (871, 61), lw: 1.2pt, color: rgb(39, 58, 154))
  // 阈值线 ±4
  seg(p, (461 - 4 * 18.8, 55), (461 - 4 * 18.8, 796), lw: 1.0pt, color: rgb(214, 39, 40), dash: (4pt, 3pt))
  seg(p, (461 + 4 * 18.8, 55), (461 + 4 * 18.8, 796), lw: 1.0pt, color: rgb(214, 39, 40), dash: (4pt, 3pt))
  // 软阈值算子
  poly(p, ((52, 61 + 150), (461 - 4 * 18.8, 425.5), (461 + 4 * 18.8, 425.5), (871, 61 + 150)), lw: 2.2pt, color: rgb(214, 39, 40))
  // 图例
  boxr(p, 592, 738, 875, 796, stroke: 0.8pt + blk)
  seg(p, (612, 767), (672, 767), lw: 2.2pt, color: rgb(214, 39, 40))
  txt(p, 684, 767, [软阈值化], size: f(24), anchor: "west")

})
