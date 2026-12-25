// =====================================================================
// 图 7.6  三层网络（输入 i、池 l、输出 j）的连接关系
// 原图：fig_7_6.png（1087×867 px）。
// 连边：i1→j1,l1,l2；i2→l1,l2；i3→l1,l2,j2；l1→j1,j2；l2→j1,j2。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let u = W / 1087
#let H = 867
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let blue = rgb("#166b95")
#let green = rgb("#149b78")
#let orange = rgb("#e87a2a")

#canvas({
  draw.rect(P(0, 0), P(1087, 867), fill: white, stroke: none)
  let node(cx, cy, t, col) = {
    draw.circle(P(cx, cy), radius: 68 * u, fill: col, stroke: none)
    draw.content(P(cx, cy), text(size: 22pt, fill: white, t), anchor: "center")
  }
  let arr(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: 1.0pt + luma(50), mark: (end: ">", fill: luma(50), scale: 0.45))
  // 图例
  draw.circle(P(226, 42), radius: 30 * u, fill: blue, stroke: none)
  draw.content(P(268, 42), text(size: 20pt)[输入], anchor: "west")
  draw.circle(P(456, 42), radius: 30 * u, fill: green, stroke: none)
  draw.content(P(498, 42), text(size: 20pt)[池化], anchor: "west")
  draw.circle(P(676, 42), radius: 30 * u, fill: orange, stroke: none)
  draw.content(P(718, 42), text(size: 20pt)[输出], anchor: "west")
  // 节点位置
  let i1 = (246, 278); let i2 = (246, 500); let i3 = (246, 706)
  let l1 = (536, 382); let l2 = (536, 640)
  let j1 = (822, 238); let j2 = (822, 786)
  node(i1.at(0), i1.at(1), [$i_1$], blue)
  node(i2.at(0), i2.at(1), [$i_2$], blue)
  node(i3.at(0), i3.at(1), [$i_3$], blue)
  node(l1.at(0), l1.at(1), [$l_1$], green)
  node(l2.at(0), l2.at(1), [$l_2$], green)
  node(j1.at(0), j1.at(1), [$j_1$], orange)
  node(j2.at(0), j2.at(1), [$j_2$], orange)
  // 边（从圆边缘起止）
  arr(296, 258, 762, 218)
  arr(306, 296, 476, 358)
  arr(296, 320, 484, 598)
  arr(304, 500, 486, 404)
  arr(304, 520, 484, 630)
  arr(300, 680, 478, 408)
  arr(304, 668, 486, 648)
  arr(302, 728, 760, 776)
  arr(594, 348, 766, 258)
  arr(596, 428, 770, 758)
  arr(594, 606, 766, 264)
  arr(596, 670, 768, 760)
})
