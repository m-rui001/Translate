// 图 12.13：数值型特征（feature 1）与类别型特征（feature 2）之间的重叠范围示意
#set page(width: 12cm, height: 12cm * 589 / 943, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 10pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 943
#let H = 589
#let u = 12cm / W
#let c-red = rgb("#E4351D")
#let c-blue = rgb("#1F6FB5")

// 红色加号（中心 cx, cy，半臂长 s）
#let plus(cx, cy, s: 16) = {
  seg(u, cx - s, cy, cx + s, cy, color: c-red, thick: 4.2pt)
  seg(u, cx, cy - s, cx, cy + s, color: c-red, thick: 4.2pt)
}
// 蓝色叉号
#let cross(cx, cy, s: 15) = {
  seg(u, cx - s, cy - s, cx + s, cy + s, color: c-blue, thick: 4.2pt)
  seg(u, cx - s, cy + s, cx + s, cy - s, color: c-blue, thick: 4.2pt)
}

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)

  // ================= 上：feature 1（numeric） =================
  lbl(u, 387, 48, [特征 1（数值型）], size: 19pt)
  // 数轴（带右箭头）
  seg(u, 160, 107, 796, 107, color: ink, thick: 1.8pt)
  poly(u, ((779, 98), (799, 107), (779, 116)), color: ink, thick: 1.8pt, close: true, fill: ink)
  // 数据点
  for x in (173, 247, 393, 461, 522) { plus(x, 107) }
  for x in (354, 463, 625, 691, 757) { cross(x, 107) }
  // 重叠范围：两条虚线 + 双向箭头 + 文字
  seg(u, 354, 118, 354, 194, color: ink, thick: 1.3pt, dash: (4pt, 3pt))
  seg(u, 522, 118, 522, 194, color: ink, thick: 1.3pt, dash: (4pt, 3pt))
  seg(u, 356, 189, 520, 189, color: ink, thick: 1.3pt)
  poly(u, ((369, 182), (355, 189), (369, 196)), color: ink, thick: 1.3pt, close: true, fill: ink)
  poly(u, ((507, 182), (521, 189), (507, 196)), color: ink, thick: 1.3pt, close: true, fill: ink)
  lbl(u, 440, 224, [重叠范围], size: 16pt)

  // ================= 下：feature 2（categoric） =================
  lbl(u, 411, 330, [特征 2（类别型）], size: 19pt)
  let boxes = ((28, 231, [category 1]), (258, 457, [category 2]), (478, 684, [category 3]), (712, 914, [category 4]))
  for (x0, x1, name) in boxes {
    rect(u, x0, 357, x1, 471, fill: white, color: ink, thick: 1.4pt, radius: 0.35cm)
    lbl(u, (x0 + x1) / 2 - 5, 396, name, size: 16pt)
  }
  // 类别内符号
  cross(100, 434)
  cross(158, 434)
  plus(357, 434)
  plus(538, 434)
  cross(576, 434)
  cross(637, 434)
  plus(738, 434)
  plus(786, 434)
  plus(833, 434)
  cross(878, 434)
  // 重叠类别标注
  seg(u, 590, 474, 655, 528, color: ink, thick: 1.3pt, dash: (4pt, 3pt))
  seg(u, 810, 474, 780, 528, color: ink, thick: 1.3pt, dash: (4pt, 3pt))
  lbl(u, 725, 553, [重叠类别], size: 16pt)
})
