// 图 4.1 模型空间与学习样本的划分
// 手写 CeTZ 矢量图；画布 254×629。
#import "/fig_kit.typ": *

#fig(254, 629, (u, p) => {
  let f = n => fpt(n, u)
  // 模型空间 T（粉）与学习样本 L（淡紫）的划分示意
  boxr(p, 1, 2, 251, 128, fill: rgb(255, 224, 224), stroke: 2.2pt + rgb(150, 40, 40))
  boxr(p, 1, 129, 251, 627, fill: rgb(224, 224, 245), stroke: 2.2pt + rgb(60, 50, 140))
  txt(p, 126, 62, [$cal(T)$], size: f(110), fill: rgb(20, 20, 20))
  txt(p, 126, 380, [$cal(L)$], size: f(110), fill: rgb(20, 20, 20))

})
