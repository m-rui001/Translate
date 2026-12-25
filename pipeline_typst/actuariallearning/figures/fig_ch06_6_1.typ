// 图 6.1 岭回归（L2）与 LASSO（L1）正则化的几何解释
// 手写 CeTZ 矢量图；数据坐标由原图像素量取。画布 1379×650。
#import "/fig_kit.typ": *

#fig(1379, 650, (u, p) => {
  let f = n => fpt(n, u)
  boxr(p, 87, 45, 669, 567, stroke: 0.7pt + blk)
  txt(p, 378, 21, [岭正则化（L2）], size: f(29), anchor: "center", fill: blk, weight: "bold")
  txt(p, 378, 615, [特征分量 x_1], size: f(26), anchor: "center")
  txt(p, 43, 306, [特征分量 x_2], size: f(26), rot: -90deg)
  seg(p, (141, 567), (141, 575), lw: 0.7pt)
  txt(p, 141, 587, [-15], size: f(18))
  seg(p, (220, 567), (220, 575), lw: 0.7pt)
  txt(p, 220, 587, [-10], size: f(18))
  seg(p, (299, 567), (299, 575), lw: 0.7pt)
  txt(p, 299, 587, [-5], size: f(18))
  seg(p, (378.5, 567), (378.5, 575), lw: 0.7pt)
  txt(p, 378.5, 587, [0], size: f(18))
  seg(p, (457.5, 567), (457.5, 575), lw: 0.7pt)
  txt(p, 457.5, 587, [5], size: f(18))
  seg(p, (537, 567), (537, 575), lw: 0.7pt)
  txt(p, 537, 587, [10], size: f(18))
  seg(p, (616, 567), (616, 575), lw: 0.7pt)
  txt(p, 616, 587, [15], size: f(18))
  seg(p, (79, 93.5), (87, 93.5), lw: 0.7pt)
  txt(p, 63, 93.5, [15], size: f(18), rot: -90deg)
  seg(p, (79, 164.5), (87, 164.5), lw: 0.7pt)
  txt(p, 63, 164.5, [10], size: f(18), rot: -90deg)
  seg(p, (79, 235), (87, 235), lw: 0.7pt)
  txt(p, 63, 235, [5], size: f(18), rot: -90deg)
  seg(p, (79, 306), (87, 306), lw: 0.7pt)
  txt(p, 63, 306, [0], size: f(18), rot: -90deg)
  seg(p, (79, 377), (87, 377), lw: 0.7pt)
  txt(p, 63, 377, [-5], size: f(18), rot: -90deg)
  seg(p, (79, 448), (87, 448), lw: 0.7pt)
  txt(p, 63, 448, [-10], size: f(18), rot: -90deg)
  seg(p, (79, 519), (87, 519), lw: 0.7pt)
  txt(p, 63, 519, [-15], size: f(18), rot: -90deg)
  // 坐标轴（x=0, y=0）
  seg(p, (87, 306), (669, 306), lw: 0.9pt)
  seg(p, (378.5, 45), (378.5, 567), lw: 0.9pt)
  // 损失等高线（两条旋转椭圆）
  for (cx, cy, rx, ry) in ((278, 410, 160, 55), (280, 407, 55, 22)) {
    let q = ()
    for k in range(0, 90) {
      let a = k * 4deg
      let ex = rx * calc.cos(a)
      let ey = ry * calc.sin(a)
      let th = -13deg
      q.push((cx + ex * calc.cos(th) + ey * calc.sin(th), cy - ex * calc.sin(th) + ey * calc.cos(th)))
    }
    poly(p, q, lw: 1.2pt, color: blk, close: true)
  }
  // 约束球（蓝色圆盘）
  oval(u, p, 378, 306, 46, 46, fill: rgb(60, 85, 170), stroke: 0.9pt + blk)
  // MLE 与岭回归解
  circ(u, p, 280, 410, 7, fill: rgb(228, 38, 20))
  circ(u, p, 360, 356, 7, fill: rgb(240, 160, 30))
  // 图例
  boxr(p, 94, 52, 322, 110, stroke: 0.7pt + blk)
  circ(u, p, 112, 72, 5, fill: rgb(228, 38, 20))
  txt(p, 128, 72, [MLE], size: f(20), anchor: "west")
  circ(u, p, 112, 92, 5, fill: rgb(240, 160, 30))
  txt(p, 128, 92, [岭正则化], size: f(20), anchor: "west")
  boxr(p, 793, 45, 1375, 567, stroke: 0.7pt + blk)
  txt(p, 1084, 21, [LASSO 正则化（L1）], size: f(29), anchor: "center", fill: blk, weight: "bold")
  txt(p, 1084, 615, [特征分量 x_1], size: f(26), anchor: "center")
  txt(p, 749, 306, [特征分量 x_2], size: f(26), rot: -90deg)
  seg(p, (846, 567), (846, 575), lw: 0.7pt)
  txt(p, 846, 587, [-15], size: f(18))
  seg(p, (925.5, 567), (925.5, 575), lw: 0.7pt)
  txt(p, 925.5, 587, [-10], size: f(18))
  seg(p, (1004.5, 567), (1004.5, 575), lw: 0.7pt)
  txt(p, 1004.5, 587, [-5], size: f(18))
  seg(p, (1084, 567), (1084, 575), lw: 0.7pt)
  txt(p, 1084, 587, [0], size: f(18))
  seg(p, (1163, 567), (1163, 575), lw: 0.7pt)
  txt(p, 1163, 587, [5], size: f(18))
  seg(p, (1242, 567), (1242, 575), lw: 0.7pt)
  txt(p, 1242, 587, [10], size: f(18))
  seg(p, (1321.5, 567), (1321.5, 575), lw: 0.7pt)
  txt(p, 1321.5, 587, [15], size: f(18))
  seg(p, (785, 93.5), (793, 93.5), lw: 0.7pt)
  txt(p, 769, 93.5, [15], size: f(18), rot: -90deg)
  seg(p, (785, 164.5), (793, 164.5), lw: 0.7pt)
  txt(p, 769, 164.5, [10], size: f(18), rot: -90deg)
  seg(p, (785, 235), (793, 235), lw: 0.7pt)
  txt(p, 769, 235, [5], size: f(18), rot: -90deg)
  seg(p, (785, 306), (793, 306), lw: 0.7pt)
  txt(p, 769, 306, [0], size: f(18), rot: -90deg)
  seg(p, (785, 377), (793, 377), lw: 0.7pt)
  txt(p, 769, 377, [-5], size: f(18), rot: -90deg)
  seg(p, (785, 448), (793, 448), lw: 0.7pt)
  txt(p, 769, 448, [-10], size: f(18), rot: -90deg)
  seg(p, (785, 519), (793, 519), lw: 0.7pt)
  txt(p, 769, 519, [-15], size: f(18), rot: -90deg)
  seg(p, (793, 306), (1375, 306), lw: 0.9pt)
  seg(p, (1084, 45), (1084, 567), lw: 0.9pt)
  for (cx, cy, rx, ry) in ((984, 410, 160, 55), (986, 407, 55, 22)) {
    let q = ()
    for k in range(0, 90) {
      let a = k * 4deg
      let ex = rx * calc.cos(a)
      let ey = ry * calc.sin(a)
      let th = -13deg
      q.push((cx + ex * calc.cos(th) + ey * calc.sin(th), cy - ex * calc.sin(th) + ey * calc.cos(th)))
    }
    poly(p, q, lw: 1.2pt, color: blk, close: true)
  }
  // L1 约束菱形（蓝色）
  poly(p, ((1084, 246), (1128, 306), (1084, 366), (1040, 306)), lw: 0.9pt, color: blk, fill: rgb(60, 85, 170), close: true)
  circ(u, p, 986, 410, 7, fill: rgb(228, 38, 20))
  circ(u, p, 1066, 356, 7, fill: rgb(240, 160, 30))
  boxr(p, 800, 52, 1048, 110, stroke: 0.7pt + blk)
  circ(u, p, 818, 72, 5, fill: rgb(228, 38, 20))
  txt(p, 834, 72, [MLE], size: f(20), anchor: "west")
  circ(u, p, 818, 92, 5, fill: rgb(240, 160, 30))
  txt(p, 834, 92, [LASSO 正则化], size: f(20), anchor: "west")

})
