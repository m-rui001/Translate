// 图 4.2 分块划分的模型空间与学习样本结构
// 手写 CeTZ 矢量图；画布 1150×554。
#import "/fig_kit.typ": *

#fig(1150, 554, (u, p) => {
  let f = n => fpt(n, u)
  let xs = (0, 232, 464, 696, 928)
  for (i, x0) in xs.enumerate() {
    boxr(p, x0, 0, x0 + 221, 111, fill: rgb(250, 219, 219), stroke: 2pt + rgb(150, 40, 40))
    txt(p, x0 + 110, 55, [$cal(T)_#(i+1)$], size: f(46))
  }
  // 第 1 列：L_[−1] 一整块
  boxr(p, 0, 111, 221, 554, fill: rgb(224, 224, 245), stroke: 1.6pt + rgb(60, 50, 140))
  txt(p, 110, 320, [$cal(L)_[-1]$], size: f(34))
  // 第 2 列：L_[−2] 整块
  boxr(p, 232, 111, 453, 554, fill: rgb(224, 224, 245), stroke: 1.6pt + rgb(60, 50, 140))
  txt(p, 342, 320, [$cal(L)_[-2]$], size: f(34))
  // 第 3 列：L_[−3] + L_[−3] 两块
  boxr(p, 464, 111, 685, 332, fill: rgb(224, 224, 245), stroke: 1.6pt + rgb(60, 50, 140))
  txt(p, 574, 210, [$cal(L)_[-3]$], size: f(34))
  boxr(p, 464, 332, 685, 554, fill: rgb(224, 224, 245), stroke: 1.6pt + rgb(60, 50, 140))
  txt(p, 574, 440, [$cal(L)_[-3]$], size: f(34))
  // 第 4 列：L_[−4] 两段
  boxr(p, 696, 111, 917, 332, fill: rgb(224, 224, 245), stroke: 1.6pt + rgb(60, 50, 140))
  txt(p, 806, 210, [$cal(L)_[-4]$], size: f(34))
  boxr(p, 696, 332, 917, 554, fill: rgb(224, 224, 245), stroke: 1.6pt + rgb(60, 50, 140))
  txt(p, 806, 440, [$cal(L)_[-4]$], size: f(34))
  // 第 5 列：L_[−5] + 空白块
  boxr(p, 928, 111, 1149, 400, fill: rgb(224, 224, 245), stroke: 1.6pt + rgb(60, 50, 140))
  txt(p, 1038, 250, [$cal(L)_[-5]$], size: f(34))

})
