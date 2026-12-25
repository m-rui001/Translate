// 图 13.18 对数尺度风险暴露箱线图与各特征索赔次数直方图
// 手写 CeTZ 矢量图。
#import "/fig_kit.typ": *

#fig(1367, 671, (u, p) => {
  let f = n => fpt(n, u)
  frame(p, 80, 70, 420, 560, lw: 0.55pt)
  txt(p, 250.0, 54, [Exposure 箱线图（62 036 份保单）], size: f(14), weight: "bold", anchor: "center")
  txt(p, 42, 315.0, [对数尺度风险暴露], size: f(11), rot: -90deg)
  for (xx, lab) in ((200, [风险暴露]),) {
    seg(p, (xx, 560), (xx, 565), lw: 0.45pt)
    txt(p, xx, 574, lab, size: f(10), anchor: "center")
  }
  for (yy, lab) in ((100, [-2]), (200, [-1]), (300, [0]), (400, [1]), (500, [2])) {
    seg(p, (75, yy), (80, yy), lw: 0.45pt)
    txt(p, 72, yy, lab, size: f(10), anchor: "east")
  }
  boxplot(p, 210, 90, 420, 360, 300, 260, 180, fill: rgb(200,200,200), outs: ())
  frame(p, 520, 70, 900, 560, lw: 0.55pt)
  txt(p, 710.0, 54, [各特征的索赔次数直方图], size: f(13), weight: "bold", anchor: "center")
  txt(p, 710.0, 592, [索赔次数], size: f(10), anchor: "center")
  for (xx, lab) in ((560, [0]), (640, [1]), (720, [2])) {
    seg(p, (xx, 560), (xx, 565), lw: 0.45pt)
    txt(p, xx, 574, lab, size: f(8), anchor: "center")
  }
  for (yy, lab) in ((100, [10000]), (180, [8000]), (260, [6000]), (340, [4000]), (420, [2000]), (500, [0])) {
    seg(p, (515, yy), (520, yy), lw: 0.45pt)
    txt(p, 512, yy, lab, size: f(8), anchor: "east")
  }
  bar(p, 550, 620, 560, 173, fill: rgb(190,190,190), stroke: rgb(90,90,90))
  bar(p, 640, 710, 560, 388, fill: rgb(190,190,190), stroke: rgb(90,90,90))
  bar(p, 730, 800, 560, 517, fill: rgb(190,190,190), stroke: rgb(90,90,90))
})
