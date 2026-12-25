// 图 13.21 相关性矩阵与 OwnerAge、RiskClass、VehAge 对 Area 的箱线图
// 手写 CeTZ 矢量图。
#import "/fig_kit.typ": *

#fig(1371, 713, (u, p) => {
  let f = n => fpt(n, u)
  // 顶部相关矩阵（3×3）
  let cells = ((.9, -.10, -.11), (.15, .6, .07), (.25, .1, .5))
  draw.rect(p(300, 40), p(450, 95), fill: rgb(235,235,235), stroke: (paint: black, thickness: 0.4pt))
  draw.rect(p(450, 40), p(600, 95), fill: rgb(235,235,235), stroke: (paint: black, thickness: 0.4pt))
  draw.rect(p(600, 40), p(750, 95), fill: rgb(235,235,235), stroke: (paint: black, thickness: 0.4pt))
  draw.rect(p(300, 95), p(450, 150), fill: rgb(235,235,235), stroke: (paint: black, thickness: 0.4pt))
  draw.rect(p(450, 95), p(600, 150), fill: rgb(235,235,235), stroke: (paint: black, thickness: 0.4pt))
  draw.rect(p(600, 95), p(750, 150), fill: rgb(235,235,235), stroke: (paint: black, thickness: 0.4pt))
  draw.rect(p(300, 150), p(450, 205), fill: rgb(235,235,235), stroke: (paint: black, thickness: 0.4pt))
  draw.rect(p(450, 150), p(600, 205), fill: rgb(235,235,235), stroke: (paint: black, thickness: 0.4pt))
  draw.rect(p(600, 150), p(750, 205), fill: rgb(235,235,235), stroke: (paint: black, thickness: 0.4pt))
  txt(p, 255, 70, [车主年龄], size: f(12), anchor: "east")
  txt(p, 255, 125, [风险等级], size: f(12), anchor: "east")
  txt(p, 255, 180, [车辆车龄], size: f(12), anchor: "east")
  txt(p, 375, 28, [车主年龄], size: f(12)); txt(p, 525, 28, [风险等级], size: f(12)); txt(p, 675, 28, [车辆车龄], size: f(12))
  txt(p, 525, 72, [−11%], size: f(12)); txt(p, 675, 72, [7%], size: f(12)); txt(p, 375, 127, [−10%], size: f(12)); txt(p, 675, 127, [−19%], size: f(12))
  frame(p, 70, 320, 440, 660, lw: 0.55pt)
  txt(p, 255.0, 692, [瑞典区域（5—7 区合并）], size: f(10), anchor: "center")
  txt(p, 32, 490.0, [车主年龄（岁）], size: f(10), rot: -90deg)
  for (xx, lab) in ((100, [第 1 区]), (160, [第 2 区]), (220, [第 3 区]), (280, [第 4 区]), (340, [第 5 区])) {
    seg(p, (xx, 660), (xx, 665), lw: 0.45pt)
    txt(p, xx, 674, lab, size: f(8), anchor: "center")
  }
  for (yy, lab) in ((360, [0]), (440, [10]), (520, [20]), (600, [30])) {
    seg(p, (65, yy), (70, yy), lw: 0.45pt)
    txt(p, 62, yy, lab, size: f(8), anchor: "east")
  }
  boxplot(p, 105, 40, 516, 476, 456, 436, 396, fill: rgb(200,200,200), outs: ())
  boxplot(p, 165, 40, 501, 461, 441, 421, 381, fill: rgb(200,200,200), outs: ())
  boxplot(p, 225, 40, 463, 423, 403, 383, 343, fill: rgb(200,200,200), outs: ())
  boxplot(p, 285, 40, 532, 492, 472, 452, 412, fill: rgb(200,200,200), outs: ())
  boxplot(p, 345, 40, 506, 466, 446, 426, 386, fill: rgb(200,200,200), outs: ())
  frame(p, 500, 320, 870, 660, lw: 0.55pt)
  txt(p, 685.0, 692, [瑞典区域（5—7 区合并）], size: f(10), anchor: "center")
  txt(p, 462, 490.0, [风险等级], size: f(10), rot: -90deg)
  for (xx, lab) in ((530, [第 1 区]), (590, [第 2 区]), (650, [第 3 区]), (710, [第 4 区]), (770, [第 5 区])) {
    seg(p, (xx, 660), (xx, 665), lw: 0.45pt)
    txt(p, xx, 674, lab, size: f(8), anchor: "center")
  }
  for (yy, lab) in ((360, [0]), (440, [10]), (520, [20]), (600, [30])) {
    seg(p, (495, yy), (500, yy), lw: 0.45pt)
    txt(p, 492, yy, lab, size: f(8), anchor: "east")
  }
  boxplot(p, 535, 40, 532, 492, 472, 452, 412, fill: rgb(200,200,200), outs: ())
  boxplot(p, 595, 40, 517, 477, 457, 437, 397, fill: rgb(200,200,200), outs: ())
  boxplot(p, 655, 40, 474, 434, 414, 394, 354, fill: rgb(200,200,200), outs: ())
  boxplot(p, 715, 40, 517, 477, 457, 437, 397, fill: rgb(200,200,200), outs: ())
  boxplot(p, 775, 40, 503, 463, 443, 423, 383, fill: rgb(200,200,200), outs: ())
  frame(p, 930, 320, 1300, 660, lw: 0.55pt)
  txt(p, 1115.0, 692, [瑞典区域（5—7 区合并）], size: f(10), anchor: "center")
  txt(p, 892, 490.0, [车辆车龄], size: f(10), rot: -90deg)
  for (xx, lab) in ((960, [第 1 区]), (1020, [第 2 区]), (1080, [第 3 区]), (1140, [第 4 区]), (1200, [第 5 区])) {
    seg(p, (xx, 660), (xx, 665), lw: 0.45pt)
    txt(p, xx, 674, lab, size: f(8), anchor: "center")
  }
  for (yy, lab) in ((360, [0]), (440, [10]), (520, [20]), (600, [30])) {
    seg(p, (925, yy), (930, yy), lw: 0.45pt)
    txt(p, 922, yy, lab, size: f(8), anchor: "east")
  }
  boxplot(p, 965, 40, 457, 417, 397, 377, 337, fill: rgb(200,200,200), outs: ())
  boxplot(p, 1025, 40, 491, 451, 431, 411, 371, fill: rgb(200,200,200), outs: ())
  boxplot(p, 1085, 40, 481, 441, 421, 401, 361, fill: rgb(200,200,200), outs: ())
  boxplot(p, 1145, 40, 527, 487, 467, 447, 407, fill: rgb(200,200,200), outs: ())
  boxplot(p, 1205, 40, 519, 479, 459, 439, 399, fill: rgb(200,200,200), outs: ())
})
