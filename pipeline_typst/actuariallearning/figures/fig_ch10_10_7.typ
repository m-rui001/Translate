// 图 10.7 基于词相似度（b=7）的火灾原因预测混淆矩阵
// 手写 CeTZ 矢量图；画布 679×671，9×9 单元格，对角线及 Wat.W→WaterNW 高亮。
#import "/fig_kit.typ": *

#fig(679, 671, (u, p) => {
  let f = n => fpt(n, u)
  let data = (
    (105, 2, 0, 4, 0, 1, 16, 21, 9),
    (9, 906, 5, 9, 7, 0, 0, 2, 8),
    (0, 1, 72, 2, 1, 0, 1, 1, 2),
    (2, 4, 10, 314, 21, 1, 3, 7, 18),
    (2, 5, 1, 14, 345, 183, 14, 15, 32),
    (1, 0, 0, 1, 25, 39, 5, 4, 8),
    (34, 6, 2, 15, 5, 7, 871, 75, 84),
    (45, 13, 2, 17, 26, 17, 95, 1919, 118),
    (20, 18, 2, 27, 34, 21, 74, 40, 186),
  )
  let rowlab = ([Fire], [Light.], [Hail], [Wind], [Wat.W], [Wat.NW], [Vehicle], [Vand.], [Misc])
  let collab = ([Fire], [Lightning], [Hail], [Wind], [WaterW], [WaterNW], [Vehicle], [Vandalism], [Misc])
  let hl = ((0, 0), (1, 1), (2, 2), (3, 3), (4, 4), (5, 5), (6, 6), (7, 7), (8, 8), (4, 5))
  txt(p, 372, 15, [混淆矩阵：词相似度 b=7], size: f(22),
      anchor: "center", fill: black, weight: "bold")
  confusion(p, 88, 42, 65.2, 58.3, data, rowlab, collab, hl, 22, f: f)
})
