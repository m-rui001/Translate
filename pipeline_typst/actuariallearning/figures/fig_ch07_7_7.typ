// 图 7.7 数据集划分（学习集 L、验证集 V、测试集 T 与无标签集 U）
// 手写 CeTZ 矢量图；数据坐标由原图像素量取。画布 1146×717。
#import "/fig_kit.typ": *

#fig(1146, 717, (u, p) => {
  let f = n => fpt(n, u)
  // 三个分割块（D；T+L；T+V+U）
  boxr(p, 3, 3, 284, 703, fill: rgb(218, 218, 255), stroke: 1.3pt + rgb(30, 30, 120))
  txt(p, 143, 353, [$cal(D)$], size: f(50))
  boxr(p, 427, 3, 712, 203, fill: rgb(255, 210, 210), stroke: 1.3pt + rgb(120, 30, 30))
  boxr(p, 427, 203, 712, 706, fill: rgb(218, 218, 255), stroke: 1.3pt + rgb(30, 30, 120))
  txt(p, 570, 105, [$cal(T)$], size: f(50))
  txt(p, 570, 455, [$cal(L)$], size: f(50))
  boxr(p, 851, 3, 1138, 203, fill: rgb(255, 210, 210), stroke: 1.3pt + rgb(120, 30, 30))
  boxr(p, 851, 203, 1138, 305, fill: rgb(210, 255, 210), stroke: 1.3pt + rgb(30, 120, 30))
  boxr(p, 851, 305, 1138, 703, fill: rgb(218, 218, 255), stroke: 1.3pt + rgb(30, 30, 120))
  txt(p, 995, 105, [$cal(T)$], size: f(50))
  txt(p, 995, 254, [$cal(V)$], size: f(50))
  txt(p, 995, 505, [$cal(U)$], size: f(50))

})
