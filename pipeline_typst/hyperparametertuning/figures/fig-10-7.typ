// 图 10.7：dl 及其它模型的验证损失随函数评估次数（双对数坐标）的散点图
// 灰色散点位置按原图像素量取（密度较高处为重叠点簇的近似）。
#set page(width: 14cm, height: 14cm * 629 / 1118, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *
#import "fig-10-7-data.typ": pts

#let W = 1118
#let H = 629
#let u = 14cm / W

// 对数坐标换算：x 每十倍 263px（1→169.5）；y 每十倍 699px（1.0→231）
#let X(v) = 169.5 + 263 * calc.log(v, base: 10)
#let Y(v) = 231 - 699 * calc.log(v, base: 10)

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)

  // 网格（主/次对数刻度）
  for k in (1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100, 200, 300, 400, 500, 600, 700, 800, 900, 1000) {
    let x = X(k)
    if x >= 131.5 and x <= 986.5 { seg(u, x, 27, x, 594.5, color: rgb("#EBEBEB"), thick: 0.55pt) }
  }
  for k in (0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0, 1.2, 1.5) {
    let y = Y(k)
    if y >= 27 and y <= 594.5 { seg(u, 131.5, y, 986.5, y, color: rgb("#EBEBEB"), thick: 0.55pt) }
  }

  // 灰色散点（半透明）
  for (x, y) in pts { circ(u, x, y, 4.6, fill: rgb(90, 90, 90, 62%), color: none) }

  // 红色 dl 曲线与点
  let rpts = ((1, 0.327), (2, 0.318), (3, 0.313), (4, 0.309), (8, 0.305), (20, 0.300), (60, 0.296), (150, 0.292), (400, 0.289), (1000, 0.286))
  poly(u, rpts.map(p => (X(p.at(0)), Y(p.at(1)))), color: rgb("#F8766D"), thick: 1.3pt)
  for p in rpts { circ(u, X(p.at(0)), Y(p.at(1)), 5.2, fill: rgb("#F8766D"), color: none) }

  rect(u, 131.5, 27, 986.5, 594.5, fill: none, color: ink, thick: 1.2pt)

  // 坐标轴
  for (v, s) in ((1, "1"), (10, "10"), (100, "100"), (1000, "1000")) {
    seg(u, X(v), 594.5, X(v), 606, color: ink, thick: 1.1pt)
    lbl(u, X(v), 622, s, size: 9.5pt)
  }
  for (v, s) in ((1.0, "1.0"), (0.7, "0.7"), (0.5, "0.5")) {
    seg(u, 120, Y(v), 131.5, Y(v), color: ink, thick: 1.1pt)
    lbl(u, 113, Y(v) + 1, s, size: 9.5pt, anchor: "east")
  }
  lbl(u, 42, 310, [验证损失], size: 10.5pt, rot: -90deg)

  // 图例
  lbl(u, 1012, 252, [名称], size: 10.5pt, anchor: "west")
  seg(u, 1005, 296, 1043, 296, color: rgb("#F8766D"), thick: 1.4pt)
  lbl(u, 1052, 296, [dl], size: 10pt, anchor: "west")
})
