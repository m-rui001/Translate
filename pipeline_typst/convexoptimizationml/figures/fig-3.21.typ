// 图 3.21 图 3.20 中简单两层 DNN 的目标函数形状（3D 示意近似）
#set page(width: 11.6cm, height: 12.06cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 718
#let Hpx = 746
#let u = 11.6cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  // 三维坐标轴
  arr(42, 685, 42, 30, color: ink, thick: 1.0pt, scale: 0.28)
  arr(42, 685, 675, 592, color: ink, thick: 1.0pt, scale: 0.28)
  arr(42, 685, 255, 728, color: ink, thick: 1.0pt, scale: 0.28)
  lbl(665, 610, [$w_1$], size: 17pt)
  lbl(85, 728, [$w_2$], size: 17pt)
  lbl(470, 58, [$J(w_1, w_2)$], size: 18pt)
  // 竖轴刻度 0.55..0.9
  for (i, val) in ((0, "0.55"), (1, "0.60"), (2, "0.65"), (3, "0.70"), (4, "0.75"), (5, "0.80"), (6, "0.85"), (7, "0.90")) {
    let yy = 660 - i * 78
    seg(37, yy, 47, yy, color: ink, thick: 0.8pt)
    lbl(34, yy, [#val], size: 8pt, anchor: "east")
  }

  // 曲面：左侧平坦、右侧隆起的非凸曲面
  poly(((60, 520), (250, 390), (460, 330), (620, 400), (650, 560), (520, 585), (340, 505), (150, 565)), fill: rgb("#2a3f8f"), stroke-color: rgb("#22316e"), thick: 0.8pt)
  // 右侧山丘
  poly(((430, 360), (540, 210), (620, 355), (650, 560), (520, 585)), fill: rgb("#4a6f8f"), stroke-color: none)
  poly(((500, 300), (555, 190), (600, 315), (600, 470), (520, 505)), fill: rgb("#8a9a6a"), stroke-color: none)
  poly(((535, 240), (555, 190), (585, 255), (570, 360), (525, 390)), fill: rgb("#c4b35a"), stroke-color: none)
  // 曲面网格线
  for k in range(0, 11) {
    let t = k / 10
    seg(75 + t * 470, 500 - t * 120, 160 + t * 440, 545 - t * 130, color: rgb(255, 255, 255, 60), thick: 0.4pt)
  }

  // 交替梯度下降轨迹（红色）——穿过平坦区与山丘
  let traj = ((165, 505), (235, 468), (300, 450), (360, 470), (425, 492), (490, 445), (555, 355), (600, 280))
  let tp = ()
  for p in traj { tp.push(P(p.at(0), p.at(1))) }
  draw.line(..tp, stroke: (paint: red, thickness: 2.0pt))
  for p in traj {
    draw.circle(P(p.at(0), p.at(1)), radius: 6, fill: red, stroke: none)
  }

  // “非凸”标注
  lbl(100, 535, [非凸], size: 20pt, fill: red, anchor: "west")
})
