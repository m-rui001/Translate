// 图 3.45 —— 广告库数量与应用数量（半对数散点与拟合线）
// 原图：figures/3.45.png（756×766）
#import "hug13_kit.typ": *

#fig(756, 766, wcm: 11.0, (u, P) => {
  let X(v) = 145 + v * 78
  let Y(v) = 640 - calc.log(v, base: 10) * 240
  // 红色散点
  let pts = ((0.0,4300),(0.7,3200),(2.0,1050),(2.8,500),(4.0,180),(5.0,72),(6.0,20),(7.0,9),(8.0,5))
  for p in pts {
    mark(u, "plus", X(p.at(0)), Y(p.at(1)), s: 9, color: rgb("#e03030"), w: 2.4pt)
  }
  // 青色拟合直线（对数纵轴上为指数衰减直线）
  let fit = ((0.0,5000),(8.0,1.3))
  line(u, fit.map(p => (X(p.at(0)), Y(p.at(1)))), color: cyan, w: 2.2pt)
  line(u, ((135, 25), (135, 640)), color: ink, w: 1.8pt)
  line(u, ((135, 640), (730, 640)), color: ink, w: 1.8pt)
  for v in (0, 2, 4, 6, 8) {
    line(u, ((X(v), 640), (X(v), 650)), color: ink, w: 1.3pt)
    txt(u, X(v), 678, str(v), size: 9.75pt)
  }
  for v in (1, 5, 10, 50, 100, 500, 1000, 5000) {
    line(u, ((135, Y(v)), (147, Y(v))), color: ink, w: 1.3pt)
    txt(u, 122, Y(v), str(v), size: 8.5pt, anchor: "east")
  }
  txt(u, 420, 720, [广告库], size: 11pt)
  txt(u, 50, 330, [应用], size: 11pt, rot: -90deg)
})
