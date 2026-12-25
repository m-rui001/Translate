// 图 11.24 风险度量估计：VaR/CTE（99.5%、99%）及 Ha–Bauer 下界
// 手写 CeTZ 矢量图。
#import "/fig_kit.typ": *

#fig(675, 642, (u, p) => {
  let f = n => fpt(n, u)
  frame(p, 80, 60, 600, 540, lw: 0.6pt)
  txt(p, 38, 300.0, [价值], size: f(12), rot: -90deg)
  for (xx, lab) in ((160, [VaR99.5%]), (330, [CTE99.5%]), (500, [CTE99%])) {
    seg(p, (xx, 540), (xx, 545), lw: 0.45pt)
    txt(p, xx, 556, lab, size: f(10), anchor: "center")
  }
  for (yy, lab) in ((480, [120]), (400, [140]), (320, [160]), (240, [180]), (160, [200])) {
    seg(p, (75, yy), (80, yy), lw: 0.45pt)
    txt(p, 71, yy, lab, size: f(10), anchor: "east")
  }
  boxplot(p, 160, 110, 470, 430, 420, 400, 360, fill: rgb(220,60,40))
  boxplot(p, 330, 110, 310, 280, 250, 240, 150, fill: rgb(60,180,60))
  boxplot(p, 500, 110, 350, 345, 342, 340, 338, fill: rgb(60,70,170))
  seg(p, (75, 340), (600, 340), lw: 1.3pt, color: rgb(240,180,40))
  txt(p, 610, 340, [139.47], size: f(12), anchor: "west")
  txt(p, 200, 100, [146], size: f(12))
  txt(p, 200, 200, [140], size: f(12))
  txt(p, 200, 420, [144], size: f(12))
})
