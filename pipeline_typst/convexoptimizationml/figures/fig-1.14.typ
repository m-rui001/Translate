// 图 1.14 电子邮件分类不可分情形：线性超平面两侧均有错分样本
#set page(width: 14cm, height: 8.22cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 999
#let Hpx = 587
#let u = 14cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)
  let c-blue = rgb("#3b4fa0")
  let c-red = rgb("#e23b2e")

  // 虚线坐标轴
  arr(350, 315, 725, 315, color: lgray, thick: 0.9pt, dash: "dashed")
  arr(350, 315, 350, 10, color: lgray, thick: 0.9pt, dash: "dashed")
  lbl(712, 292, [关键词 1 的频率], size: 12pt, anchor: "east")
  lbl(360, 22, [关键词 2 的频率], size: 12pt, anchor: "west")

  // 分类超平面
  seg(145, 525, 565, 85, color: ink, thick: 1.7pt)
  lbl(555, 88, [$a^T x - b = 0$], size: 14pt, anchor: "west")

  // 蓝色样本点
  let blue-pts = (
    (271, 49), (266, 83), (89, 84), (149, 88), (341, 93), (198, 112), (226, 119),
    (252, 135), (140, 138), (311, 141), (376, 146), (184, 156), (78, 164), (252, 178),
    (330, 194), (194, 203), (134, 207), (278, 212), (67, 235), (225, 240), (554, 243),
    (136, 271), (270, 270), (152, 331), (502, 349), (419, 374), (143, 405),
  )
  for p in blue-pts {
    draw.circle(P(p.at(0), p.at(1)), radius: 7, fill: c-blue, stroke: none)
  }
  lbl(78, 52, [$y^((i)) = 1$], size: 14pt, fill: c-blue)

  // 红色样本点
  let red-pts = (
    (199, 274), (549, 277), (432, 283), (624, 287), (481, 306), (535, 330), (423, 333),
    (594, 335), (659, 340), (361, 358), (535, 373), (224, 379), (613, 388), (476, 397),
    (417, 401), (561, 406), (350, 429), (507, 434), (552, 464), (419, 465), (482, 468),
    (526, 518), (362, 524), (435, 525), (507, 573),
  )
  for p in red-pts {
    draw.circle(P(p.at(0), p.at(1)), radius: 7, fill: c-red, stroke: none)
  }
  lbl(808, 568, [$y^((j)) = -1$], size: 14pt, fill: c-red)

  // 四个圈出的错分/难分样本
  for (cx, cy) in ((200, 274), (224, 380), (423, 370), (554, 243)) {
    draw.circle(P(cx, cy), radius: 26, fill: none, stroke: (paint: ink, thickness: 2.0pt))
  }
})
